extends SceneTree
## 从菜单进入全知放映。分别验证完整正放、终幕停留和倒放回到起点。
var a
var errors: Array[String] = []
var seen: Array[int] = []
var moments: Array[float] = []
var logic_only := DisplayServer.get_name() == "headless"


func _initialize():
	call_deferred("start")


func fail(message: String):
	if message not in errors:
		errors.append(message)


func start():
	if not logic_only and not await preload("cinema/window.gd").prepare(self):
		quit(2)
		return
	a = load("res://main/game.tscn").instantiate()
	root.add_child(a)
	a.set_process_input(false)
	while a.screen == "loading":
		await process_frame
	# 无窗口验证只观察模拟状态。帧起点读取上一次更新后完整的角色、镜头与供电信息。
	var step: Signal = process_frame if logic_only else RenderingServer.frame_post_draw
	a.act("cinema")
	var full_speed = OS.get_environment("EBONY_REAL_TIME") == "1"
	if not full_speed:
		a.reel.speed = 5
	var last: float = -1.
	var page = -1
	var count = 0
	var director = a.reel.director
	var chapters: Array[String] = []
	# 按游戏实际采用的步长计时，另留出切换模式和首帧定位的余量。
	var remaining: float = director.duration() / a.reel.SPEEDS[a.reel.speed] + 5.
	while a.reel.running and remaining > 0.:
		await step
		remaining -= minf(.12, a.get_process_delta_time())
		var t = a.state.time
		if a.rig.room == "" or not a.stage.present:
			fail("missing location")
		if director.index not in seen:
			seen.append(director.index)
			if chapters.is_empty() or chapters[-1] != director.chapter():
				chapters.append(director.chapter())
			print("EDIT ", director.index + 1, " ", a.rig.room, " ", snappedf(t / 3600., .001))
		if t < last:
			fail("non-monotone playback")
		if t != a.reel.position:
			fail("transport/sampler drift")
		var current = a.book.current(t)
		if current != page:
			if current != page + 1:
				fail("skipped chronicle page " + str(page))
			moments.append(a.book.pages[current].time)
			page = current
		if a.state.powered != (t < a.recording.event_time("lights_off")):
			fail("lighting time")
		if a.state.storm != (t < a.recording.event_time("storm_off")):
			fail("storm time")
		last = t
		count += 1
	if chapters.size() != 7 or moments.size() != a.book.pages.size():
		fail("incomplete chapters or chronicle")
	if seen.size() != director.REELS.size():
		fail("incomplete cut")
	if last != a.recording.duration or a.reel.running or not is_equal_approx(director.screen_time(), director.duration()):
		fail("transport did not stop")
	if a.state.outcome != "killer_escaped" or a.cast.nodes.writer.visible:
		fail("outcome not rendered")
	if page != a.book.pages.size() - 1:
		fail("incomplete event index")
	for i in 15:
		await step
	if last != a.reel.position:
		fail("end failed to hold")
	a.act("reverse")
	a.reel.speed = 7
	remaining = director.duration() / a.reel.SPEEDS[a.reel.speed] + 5.
	while a.reel.running and remaining > 0.:
		await step
		remaining -= minf(.12, a.get_process_delta_time())
		if a.reel.position > last:
			fail("reversed motion moved forward")
		last = a.reel.position
	if last != 0. or a.reel.running or not is_zero_approx(director.screen_time()):
		fail("reverse did not stop at start")
	if not a.state.storm or not a.state.powered or a.state.outcome != null:
		fail("state after reverse")
	print(
		"EBONY_FILM ",
		{
			"mode": "simulation" if logic_only else "window",
			"shots": seen.size(),
			"seconds": director.duration(),
			"chapters": chapters.size(),
			"chronicle_pages": moments.size(),
			"frames": count,
			"end": a.recording.duration,
			"return": last,
			"failures": errors
		}
	)
	a.finish()
	if logic_only:
		for i in 12:
			OS.delay_msec(22)
			await process_frame
