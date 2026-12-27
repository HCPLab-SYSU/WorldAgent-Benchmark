extends RefCounted
## Private child process. One outstanding message, one reply, ordered at the pipe.
## Neither secrets nor raw protocol data are written to the Godot logs.
var process := {}
var _io: FileAccess
var _serial := 0
var _reader: Thread
var _queue: Array = []
var _current := {}
var _started := 0
var _closed := false
var _data_dir := ""
const LIMIT = 32 * 1024 * 1024

func open() -> bool:
	_closed = false
	if _alive():
		return true
	_data_dir = ProjectSettings.globalize_path("user://investigations")
	var args = OS.get_cmdline_user_args()
	for arg in args:
		if arg.begins_with("--detective-data="):
			_data_dir = arg.trim_prefix("--detective-data=")
	var exe = OS.get_executable_path().get_base_dir().path_join("runtime/ManorKernel.exe")
	var options = PackedStringArray()
	var source = ProjectSettings.globalize_path("res://").path_join("../runtime/companion.py").simplify_path()
	if OS.has_feature("editor") and FileAccess.file_exists(source):
		exe = OS.get_environment("EBONY_PYTHON")
		if not exe:
			exe = "python.exe" if OS.get_name() == "Windows" else "python3"
		options.append_array(["-X","utf8",source])
	elif not FileAccess.file_exists(exe):
		return false
	options.append_array(["--data-dir", _data_dir])
	process = OS.execute_with_pipe(exe,options,true)
	if process.is_empty():
		return false
	_io = process.stdio
	return true

func _alive() -> bool:
	return not process.is_empty() and OS.is_process_running(process.pid)

func send(cmd: String,body: Dictionary,receiver: Callable):
	_serial += 1
	_queue.append({"id":_serial,"cmd":cmd,"body":body,"receiver":receiver})
	_start()

func _start():
	if _reader != null or _queue.is_empty() or _closed:
		return
	_current = _queue.pop_front()
	if not _alive():
		_failed()
		return
	_started = Time.get_ticks_msec()
	var text = JSON.stringify({"cmd":_current.cmd,"body":_current.body,"id":_current.id})
	_current.erase("body")
	_reader = Thread.new()
	if _reader.start(_exchange.bind(text,_io,process.pid)) != OK:
		_reader = null
		_failed()

static func _exchange(text: String,pipe: FileAccess, pid: int) -> Dictionary:
	if not pipe.store_buffer((text+"\n").to_utf8_buffer()):
		return {}
	text = ""
	var bytes = PackedByteArray()
	while bytes.size() < LIMIT:
		var length = pipe.get_length()
		if length <= 0:
			if not OS.is_process_running(pid):
				return {}
			OS.delay_msec(2)
			continue
		var part = pipe.get_buffer(mini(length,65536))
		if part.is_empty():
			return {}
		bytes.append_array(part)
		if part[-1] == 10:
			var parser = JSON.new()
			if parser.parse(bytes.get_string_from_utf8()) == OK and parser.data is Dictionary:
				return parser.data
			return {}
	return {}

func poll():
	if _reader == null:
		return
	if _reader.is_alive():
		if Time.get_ticks_msec() - _started > 135000:
			_terminate()
		return
	var reply = _reader.wait_to_finish()
	_reader = null
	if not reply is Dictionary or int(reply.get("id",-1)) != _current.id:
		_failed()
		return
	var cb = _current.receiver
	_current.clear()
	if cb.is_valid():
		cb.call(reply)
	_start()

func _failed():
	var all = [_current] + _queue
	_queue = []
	_current = {}
	_terminate()
	for req in all:
		var cb = req.get("receiver")
		if cb is Callable and cb.is_valid():
			cb.call({"ok":false,"error":"案卷服务已断开。请返回标题画面后重新进入调查，读取最近一次存档。"})

func _terminate():
	if _alive():
		OS.kill(process.pid)
	process = {}

func close():
	# Finish a pending local bookmark if possible. Never wait on a remote turn at shutdown.
	if _closed:
		return
	var until = Time.get_ticks_msec()+550
	while _reader != null and _current.get("cmd") == "timing" and Time.get_ticks_msec()<until:
		if not _reader.is_alive():
			poll()
		else:
			OS.delay_msec(5)
	_closed = true
	_queue.clear()
	_current.clear()
	if _reader == null and _alive():
		_io.store_line('{"id":0,"cmd":"quit"}')
		until = Time.get_ticks_msec()+450
		while _alive() and Time.get_ticks_msec()<until:
			OS.delay_msec(5)
	_terminate()
	if _reader != null:
		_reader.wait_to_finish()
		_reader = null
	_io = null

