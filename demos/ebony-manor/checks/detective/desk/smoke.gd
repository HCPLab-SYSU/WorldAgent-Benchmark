extends SceneTree
## Real Controls + native JSONL process, no credentials, no model traffic.
## Use a fresh --detective-data=... directory. Optional --desk-output=... writes UI stills.
const Kit = preload("res://detective/kit.gd")
const Desk = preload("res://detective/desk/desk.gd")
const Bridge = preload("res://detective/bridge.gd")
const Timing = preload("res://detective/desk/timing_export.gd")
class TestVoice:
	var available = true
	var narration_enabled = false
	func narration_available():
		return available
	func set_narration(enabled):
		narration_enabled = available and enabled

class PlaybackStub:
	var seen := {}
	func update_frame(data, _review = false):
		seen = data
	func set_paused(_value, _source = ""):
		pass

var soundscape = TestVoice.new()
var ui = Kit.new()
var desk = Desk.new()
var bridge = Bridge.new()
var panel: Control
var page := ""
var arg := {}
var saves: Array = []
var frame := {}
var stack := []
var review := false
var busy := false
var messages := []
var failed := false
var exported := ""
var sandbox := ""
var serial := 0
var finished := false
var awaiting_redraw := false

func _initialize():
	call_deferred("test")

func _finalize():
	if not finished:
		bridge.close()

func _process(_dt):
	bridge.poll()
	return false

func _die(msg: String):
	if not failed:
		failed = true
		printerr("DESK FAIL ", page, " ", msg)
		quit(1)

func _expect(value, message: String):
	if not value:
		_die(message)

func _safe_root() -> bool:
	var data_dir := ""
	for opt in OS.get_cmdline_user_args():
		if opt.begins_with("--detective-data="):
			data_dir = opt.trim_prefix("--detective-data=")
		if opt.begins_with("--desk-output="):
			exported = opt.trim_prefix("--desk-output=")
	if not data_dir.is_absolute_path() or DirAccess.dir_exists_absolute(data_dir):
		return false
	if not exported.is_empty():
		if not exported.is_absolute_path() or DirAccess.dir_exists_absolute(exported):
			return false
		if DirAccess.make_dir_recursive_absolute(exported) != OK:
			return false
	sandbox = data_dir
	return AudioServer.get_driver_name() == "Dummy"

func id() -> String:
	serial += 1
	return "test-%d" % serial

func room_name(code: String) -> String:
	return "中央大厅" if code == "H" else code

func format_time(_minute: int) -> String:
	return "18:00"

func toast(msg: String):
	messages.append(msg)

func request(command: String, body: Dictionary, callback: Callable):
	_expect(not busy, "Competing commands")
	busy = true
	bridge.send(command, body, func(reply):
		busy = false
		if reply.ok:
			callback.call(reply.data)
		else:
			_die(command + " rejected")
	)

func refresh_saves(callback):
	request("saves", {}, func(result):
		saves = result.saves
		callback.call()
	)

func adopt(data: Dictionary):
	frame = data
	stack.clear()
	go("pause")

func to_menu():
	go("home")

func open_settings():
	pass

func exit_review():
	review = false
	go("pause")

func redraw():
	if not awaiting_redraw:
		awaiting_redraw = true
		call_deferred("_build")

func _build():
	awaiting_redraw = false
	if is_instance_valid(panel):
		root.remove_child(panel)
		panel.queue_free()
	panel = Control.new()
	root.add_child(panel)
	ui.full(panel)
	desk.build(self, panel)

func go(target: String, args: Dictionary = {}):
	page = target
	arg = args
	if target == "saves":
		refresh_saves(redraw)
	else:
		redraw()

func push(target: String, args: Dictionary = {}):
	stack.append([page, arg])
	go(target, args)

func back():
	if stack.is_empty():
		return
	var prior = stack.pop_back()
	go(prior[0], prior[1])

func _wait():
	var until = Time.get_ticks_msec() + 15000
	for i in 6:
		await process_frame
	while busy or awaiting_redraw:
		if Time.get_ticks_msec() > until:
			_die("timed out")
			return
		await process_frame
	for i in 4:
		await process_frame

func _find(tag: String) -> Control:
	for item in panel.find_children("*", "Control", true, false):
		if item.get_meta("qa", "") == tag:
			return item
	_die("Missing " + tag)
	return null

func _click(tag: String) -> void:
	var btn = _find(tag) as Button
	if btn == null:
		return
	var point = btn.get_global_rect().get_center()
	_expect(btn.is_visible_in_tree() and not btn.disabled, "Unavailable " + tag)
	_expect(root.get_visible_rect().has_point(point), "Outside viewport " + tag)
	var move = InputEventMouseMotion.new()
	move.position = point
	move.relative = Vector2.ONE
	root.push_input(move, true)
	for pressed in [true, false]:
		var event = InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.position = point
		event.pressed = pressed
		root.push_input(event, true)
	await _wait()

func _photo(name: String):
	for n in panel.find_children("*", "Control", true, false):
		if n is Button or n is LineEdit:
			var r = n.get_global_rect()
			if not root.get_visible_rect().encloses(r):
				_die("Clipped button " + str(n.get_meta("qa", "?")) + " " + str(r))
	if not exported.is_empty() and DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var frame_image = root.get_texture().get_image()
		_expect(frame_image.save_png(exported.path_join(name + ".png")) == OK, "Screenshot")

func _connection():
	await _click("home:config")
	await _photo("04-connection")
	_expect(_find("config:key").secret, "Key not obscured")
	_find("config:key").insert_text_at_caret("temporary-test-only")
	await _click("config:preset")
	_expect(_find("config:model").text == "deepseek-flash", "Missing preset")
	_expect(_find("config:base_url").text == "https://newapi.x-era.com/v1", "Wrong endpoint")
	_expect(_find("config:timeout").text == "20", "Wrong timeout")
	_find("config:key").menu_option(LineEdit.MENU_UNDO)
	_expect(_find("config:key").text.is_empty(), "Key retained across preset changes")
	_find("config:key").insert_text_at_caret("temporary-test-only")
	var input = _find("config:base_url")
	input.grab_focus()
	input.edit()
	var press = InputEventKey.new()
	press.keycode = KEY_X
	press.unicode = 120
	press.pressed = true
	root.push_input(press, true)
	press.pressed = false
	root.push_input(press, true)
	_expect(input.text != "https://newapi.x-era.com/v1", "Address edit failed")
	await _wait()
	_expect(_find("config:key").text.is_empty(), "Key retained across host changes")
	_find("config:base_url").text = "http://127.0.0.1:1/v1"
	_find("config:model").text = "offline-test-only"
	_find("config:max_calls").text = "0"
	await _click("config:save")
	_expect(page == "config" and not frame.api_ready, "Invalid budget accepted")
	_find("config:max_calls").text = "2"
	await _click("config:save")
	_expect(page == "home" and frame.api_ready and frame.api_remaining == 2, "Session configuration")
	await _click("home:config")
	_expect(_find("config:key").text == "", "Config repopulated secret")
	_expect(_find("config:base_url").text == "", "Config repopulated address")
	# Exercise a long receipt with an invented local value. It is never sent to the kernel.
	frame.api_last = {"reason": "请求额度已尽，已回退", "elapsed_ms": 22000, "tokens": 99999}
	redraw()
	await _wait()
	await _photo("05-current")
	await _click("config:back")

func _historical_mode():
	# Exercise the real historical-view dispatcher without loading the 3D estate.
	var session = load("res://detective/session.gd").new()
	session.director = PlaybackStub.new()
	session.soundscape = PlaybackStub.new()
	session.frame = frame
	var live = frame.duplicate(true)
	request("review", {"run_id": frame.run_id, "revision": 0}, func(history):
		session.show_past(history)
		_expect(session.review and session.frame.mode == "offline", "Expected the original offline snapshot")
		_expect(not session.frame.has("api_last"), "Session receipt leaked into the past")
		session.exit_review()
		_expect(not session.review and session.frame == live and session.director.seen == live and session.soundscape.seen == live, "Lost mode on historical return")
	)
	await _wait()
	# This stub skips setup(), so the backdrop was never attached to the layer.
	session._backdrop.free()
	session.layer.free()
	session.free()

func _campaign():
	await _click("home:new")
	await _photo("02-setup")
	await _click("setup:timing")
	await _click("setup:sample")
	var picker = desk.draft
	var sample = picker._sample_path()
	var copied = sandbox.path_join("测试故事.json")
	var bad = sandbox.path_join("非故事.json")
	var data_file = FileAccess.open(copied, FileAccess.WRITE)
	data_file.store_string("\ufeff" + FileAccess.get_file_as_string(sample))
	data_file.close()
	_expect(picker.load_story(copied).is_empty() and picker.pack.id == "borrowed-light", "Load UTF-8 BOM story")
	data_file = FileAccess.open(bad, FileAccess.WRITE)
	data_file.store_string("{}".repeat(14000))
	data_file.close()
	_expect(not picker.load_story(bad).is_empty(), "Oversized story")
	data_file = FileAccess.open(bad, FileAccess.WRITE)
	data_file.store_string('{"format":"manor.story/1","title":"短篇"}')
	data_file.close()
	_expect(not picker.load_story(bad).is_empty() and picker.pack.id == "borrowed-light", "Mixed-edition story replaced current draft")
	await _click("setup:api")
	await _click("setup:config")
	await _click("config:back")
	await _photo("03-online")
	await _click("setup:offline")
	await _click("setup:begin")
	_expect(frame.get("campaign") and frame.timing_enabled, "Campaign")
	_expect(frame.get("pack", {}).get("id") == "borrowed-light", "Campaign extension")
	request("timing", {
		"run_id": frame.run_id, "revision": 0, "client": "1234567890abcdef", "seq": 1,
		"durations": {"reading": 2250, "scene": 3000}
	}, func(data): frame.merge(data, true))
	await _wait()
	var stats = frame.timing_summary.duplicate(true)
	stats["title"] = "Do not export"
	stats.chapters[0]["private"] = "Do not export"
	var out = Timing.encode(stats)
	_expect(not out.contains("Do not export") and JSON.parse_string(out).total_ms == 5250, "Timing privacy")
	var destination = sandbox.path_join("时间统计.json")
	Timing._write(self, destination, out)
	_expect(FileAccess.get_file_as_string(destination) == out, "Export JSON")
	await _click("pause:mode")
	_expect(frame.mode == "api" and frame.api_remaining == 2, "Mode must not spend budget")
	await _historical_mode()
	await _click("pause:mode")
	_expect(frame.mode == "offline", "Offline switch")
	frame.api_last = {"reason": "已采用联网规则", "elapsed_ms": 4300, "tokens": 1050}
	redraw()
	await _wait()
	await _click("pause:narration")
	_expect(soundscape.narration_enabled, "Narration preference")
	await _photo("06-pause")
	await _click("pause:narration")
	soundscape.available = false
	redraw()
	await _wait()
	_expect(_find("pause:narration").disabled, "Unavailable narration")
	await _click("pause:guide")
	await _click("guide:back")
	_expect(page == "pause" and not arg.has("guide"), "Pause guide exit")
	await _click("pause:forget")
	await _click("pause:cancel")
	_expect(frame.timing_enabled, "Cancel forget lost records")
	await _click("pause:forget")
	await _click("pause:forget:confirm")
	_expect(not frame.timing_enabled and frame.timing_summary == null, "Forget")
	await _click("pause:config")
	await _click("config:clear")
	_expect(not frame.api_ready and not frame.has("api_remaining") and not frame.has("api_last"), "Clear")
	await _click("pause:home")
	await _photo("07-continue")
	await _click("home:continue")
	_expect(frame.campaign and frame.pack.id == "borrowed-light", "Resume")

func _quick():
	var first: String = frame.run_id
	await _click("pause:home")
	await _click("home:new")
	await _click("setup:full")
	await _click("setup:community")
	await _click("setup:sample")
	await _photo("08-quick")
	await _click("setup:begin")
	_expect(frame.full and frame.community and frame.pack_title == "雪夜来信", "Full quick case")
	await _click("pause:home")
	await _click("home:new")
	await _click("setup:six")
	await _click("setup:begin")
	_expect(not frame.full and not frame.community and not frame.pack_title, "Classic quick case")
	await _click("pause:saves")
	_expect(saves.size() == 3, "Three independent local saves")
	await _photo("09-saves")
	await _click("saves:filter:closed")
	await _click("saves:filter:all")
	await _click("saves:" + first)
	_expect(frame.run_id == first and frame.campaign, "Cross-case load")
	review = true
	redraw()
	await _wait()
	await _click("pause:live")
	_expect(not review, "Return to present")

func test():
	if not _safe_root():
		_die("Specify a fresh absolute --detective-data path and --audio-driver Dummy")
		return
	root.content_scale_size = Vector2i(1600, 900)
	if not bridge.open():
		_die("Cannot start isolated native kernel")
		return
	request("state", {}, func(data):
		frame = data
		go("home")
	)
	await _wait()
	_expect(not frame.get("run_id") and not frame.get("api_ready"), "Unclean state")
	await _photo("01-home")
	await _click("home:guide")
	await _photo("10-guide")
	await _click("guide:back")
	_expect(page == "home", "Guide exit")
	await _connection()
	await _campaign()
	await _quick()
	bridge.close()
	finished = true
	if not failed:
		print("PASS: native desk, local JSONL, three cases, community, timing, session credentials and saves.")
	quit(1 if failed else 0)
