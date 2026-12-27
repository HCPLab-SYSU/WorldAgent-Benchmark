extends SceneTree
## 仅通过 run.ps1 在临时用户目录运行。三个独立进程依次保存、读取并删除、再读与破坏测试。
const Reading = preload("res://main/reading.gd")
const Operator = preload("res://camera/lens.gd")
var recording = preload("res://world/timeline.gd").new()
var rig
var book = Reading.new()
var checks := 0
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, note: String):
	checks += 1
	if not ok:
		failures += 1
		push_error(note)


func _run():
	var work := OS.get_environment("APPDATA").replace("\\", "/")
	if not work.get_file().begins_with("EbonyReading-") or not OS.get_user_data_dir().begins_with(work + "/"):
		push_error("请用 checks/reading/run.ps1 隔离存档目录")
		quit(1)
		return
	# 只需真实名录、时间线和镜头，不加载建筑网格和演员。
	var stage = Operator.Level.new()
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	rig = Operator.new(root, stage)
	book.load_user(rig, recording)
	var hall := {
		"time": 251.125, "speed": 7, "direction": -1,
		"rig": rig.remember(), "running": true, "roaming": false
	}
	rig.begin_flight()
	var fly := hall.duplicate(true)
	fly.rig = rig.remember()
	fly.roaming = true
	var phase := OS.get_cmdline_user_args()[0]
	match phase:
		"save":
			_check(book.latest.is_empty() and book.marks.is_empty(), "首次启动")
			_check(book.save_latest(fly), "保存续看")
			_check(book.add(hall) and book.add(fly), "同一时刻的两种取景")
			fly.rig._before_flight.room = "study"
			_check(book.latest.rig._before_flight == hall.rig and book.marks[0] == book.latest, "深拷贝")
		"load":
			_check(book.latest == fly and book.marks == [fly, hall], "跨进程读取和排序")
			_check(rig.restore(book.latest.rig), "恢复飞行")
			rig.begin_flight()
			_check(rig.remember() == hall.rig, "退出飞行返回原机位")
			_check(not book.remove(-1) and not book.remove(2) and book.remove(0), "按索引删除")
		"verify":
			_check(book.latest == fly and book.marks == [hall], "删除已落盘且保留续看")
			_validate(hall, fly)
			_corrupt(hall)
		_:
			_check(false, "参数错误")
	if failures == 0:
		print("Reading OK ", phase, " checks=", checks)
	quit(int(failures != 0))


func _validate(hall: Dictionary, fly: Dictionary):
	for patch in [
		{"time": -1.}, {"time": NAN}, {"time": recording.duration + 1.}, {"speed": 8},
		{"direction": 0}, {"direction": 1.}, {"running": 1}, {"roaming": true},
		{"roaming": null}, {"rig": {}}, {"unknown": true}
	]:
		var invalid := hall.merged(patch, true)
		_check(not book.add(invalid) and not book.save_latest(invalid), "拒绝 " + str(patch))
	var invalid := fly.duplicate(true)
	invalid.rig._before_flight.mode = "walk"
	_check(not book.add(invalid), "拒绝嵌套试走")
	_check(DirAccess.make_dir_absolute(Reading.TEMP) == OK, "模拟临时文件不可写")
	_check(not book.add(fly) and not book.save_latest(hall) and not book.remove(0), "报告写失败")
	_check(book.latest == fly and book.marks == [hall], "失败后保持内存")
	DirAccess.remove_absolute(Reading.TEMP)
	_check(DirAccess.rename_absolute(Reading.FILE, Reading.BACKUP) == OK, "模拟替换中断")
	book.load_user(rig, recording)
	_check(book.latest == fly and book.marks == [hall], "保留上次存档")
	for i in range(1, Reading.LIMIT):
		_check(book.add(hall.merged({"time": float(i)}, true)), "增加书签")
	_check(not book.add(fly) and book.save_latest(hall), "满额拒绝新增，仍可续看")
	book.load_user(rig, recording)
	_check(book.marks.size() == 12 and book.marks.back() == hall and book.latest == hall, "满额保留首枚")


func _reject(bytes: PackedByteArray, note: String):
	var file := FileAccess.open(Reading.FILE, FileAccess.WRITE)
	file.store_buffer(bytes)
	file.close()
	book.load_user(rig, recording)
	_check(book.latest.is_empty() and book.marks.is_empty(), note)


func _corrupt(hall: Dictionary):
	var bytes := FileAccess.get_file_as_bytes(Reading.FILE)
	var original = bytes_to_var(bytes.slice(Reading.DIGEST_BYTES))
	for patch in [{"version": -1}, {"source": "other"}, {"latest": {}, "marks": [null, {}, 0]}]:
		var body := var_to_bytes(original.merged(patch, true))
		_reject(Reading._digest(body) + body, "校验 " + str(patch))
	bytes[-1] ^= 1
	_reject(bytes, "校验和不符")
	_reject(bytes.slice(0, 4), "文件截断")
	bytes.resize(Reading.MAX_BYTES + 1)
	_reject(bytes, "文件过大")
	_check(book.add(hall), "损坏后可重新写入")
	book.load_user(rig, recording)
	_check(book.marks == [hall] and book.latest.is_empty(), "重新读取")
