extends "capture.gd"
## 直接运行主场景，所有输入只发到测试进程的 Godot 视口。
const STORY_MARK := 37.25
var app
var failures: Array[String] = []
var visited := 0
var walked := 0
var output = OS.get_environment("EBONY_WORK")


func verify(test: bool, msg: String):
	if not test:
		print("FAIL ", msg)
		failures.append(msg)


func tap(k, alt := false):
	var e = InputEventKey.new()
	e.physical_keycode = k
	e.keycode = k
	e.alt_pressed = alt
	e.pressed = true
	root.push_input(e, true)
	e.pressed = false
	root.push_input(e, true)


func key(k, alt := false):
	tap(k, alt)
	await advance()


func hover(point: Vector2):
	var e = InputEventMouseMotion.new()
	e.position = point
	root.push_input(e, true)
	await advance()


func click_at(point: Vector2, button := MOUSE_BUTTON_LEFT):
	var e = InputEventMouseButton.new()
	e.button_index = button
	e.position = point
	e.pressed = true
	root.push_input(e, true)
	e.pressed = false
	root.push_input(e, true)
	await advance()


func click(code: String):
	for item in app.panel.hits:
		if item[1] == code:
			await click_at(item[0].get_center())
			return
	verify(false, "could not click " + code + " in " + app.screen + "/" + app.sheet)


func shot(name: String):
	if not output or logic_only:
		return
	await advance(4)
	verify(
		photo().save_png(output.path_join("journey-" + name + ".png")) == OK,
		"capture " + name
	)


func arrive(id: String):
	var frames := 0
	while not app.practice.current and frames < 540:
		await advance(1)
		frames += 1
	verify(app.practice.current == id, "destination " + id + " got " + app.practice.current)


func thresholds():
	var stage = app.stage
	var doors = stage.materials._doors
	verify(doors.size() == 30, "all doorways represented")
	var eye := Vector3.UP * 1.6
	for p: Vector3 in doors:
		var door: Dictionary = doors[p]
		var saved: float = door.state[1]
		var across := Vector3(door.axis.y, 0., door.axis.x) * .58
		var along: Vector3 = Vector3(door.axis.x, 0., door.axis.y) * door.half
		var a: Vector3 = p + eye + across
		var b: Vector3 = p + eye - across
		door.state[1] = 0.
		verify(not stage.can_pick(a, b) and not stage.can_pick(b, a), "closed " + str(p))
		door.state[1] = .4
		verify(stage.can_pick(a, b) and stage.can_pick(b, a), "partly open " + str(p))
		verify(not stage.can_pick(a + along * .65, b + along * .65), "leaf " + str(p))
		door.state[1] = 1.
		verify(stage.can_pick(a + along * .65, b + along * .65), "open " + str(p))
		verify(not stage.can_pick(a + along * 1.18, b + along * 1.18), "jamb " + str(p))
		door.state[1] = saved
	verify(not stage.can_pick(Vector3(0., 10., 0.), Vector3(0., 1.4, 0.)), "ceiling")
	# 让同一个人物在屏幕中央，走到门前再退开，鼠标保持不动。
	var actor: Vector3 = app.cast.nodes.detective.global_position + Vector3.UP * 1.1
	var center: Vector2 = app.rig.lens.get_viewport().get_visible_rect().get_center()
	for z in [8.55, 6.73, 8.55]:
		var eye_pos = Vector3(actor.x * (z - 6.) / (actor.z - 6.), 1.6, z)
		var face: Vector3 = actor - eye_pos
		app.rig.walk_eye(eye_pos, "vestibule")
		app.rig.yaw = atan2(-face.x, -face.z)
		app.rig.tilt = atan2(-face.y, Vector2(face.x, face.z).length())
		await advance()
		if app.panel.cursor != center:
			await hover(center)
		if z > 8.:
			verify(not app.pointed, "occluded hover " + app.pointed)
			await click_at(center)
			verify(app.roaming, "occluded click")
		else:
			verify(app.pointed == "detective", "open hover " + app.pointed)
	app.visitor.place(app.stage, app.rig, "gate")
	await advance()


func machinery():
	app.act("room/generator")
	var cut: float = app.recording.event_time("lights_off")
	var wheel: Node3D = app.stage.sections.generator._wheel.view
	app.seek(cut - .2)
	await advance()
	var last := wheel.transform
	app.seek(cut)
	await advance()
	var stop := wheel.transform
	verify(last.basis.get_rotation_quaternion().angle_to(stop.basis.get_rotation_quaternion()) < .003, "wheel stop")
	app.seek(cut + 3900.)
	await advance()
	verify(wheel.transform.is_equal_approx(stop), "wheel held")
	app.seek(cut - 300.)
	await advance()
	verify(not wheel.transform.is_equal_approx(stop) and app.state.powered, "wheel rewind")
	app.seek(0.)
	app.act("room/gate")
	await advance()


func explore():
	await click("wander")
	verify(app.roaming and app.rig.room == "gate" and not app.reel.running, "walk from gate")
	await thresholds()
	await machinery()
	var e = InputEventKey.new()
	e.physical_keycode = KEY_W
	e.keycode = KEY_W
	e.pressed = true
	Input.parse_input_event(e)
	var vestibule := false
	for i in 470:
		await advance(1)
		if app.rig.room == "vestibule":
			vestibule = true
		if app.rig.room == "hall":
			break
	e.pressed = false
	Input.parse_input_event(e)
	await advance()
	verify(vestibule and app.rig.room == "hall", "walk through both doors")
	verify(app.reel.position == 0. and app.rig.anchor.y < 1.7, "no story advancement")
	var frozen: Dictionary = app.state
	var detective: Vector3 = app.cast.nodes.detective.position
	await advance(5)
	verify(is_same(app.state, frozen), "paused sampler")
	verify(app.cast.nodes.detective.position == detective, "paused pose")
	await key(KEY_TAB)
	await shot("atlas")
	await click("room/salon")
	verify(app.roaming and app.rig.room == "salon" and app.rig.anchor.y > 5.4, "walk in gallery")
	for id in app.visitor.SPOTS:
		app.act("room/" + id)
		await advance(1)
		var visible = app.stage.second and app.stage.present.has("hall") if id == "landing" else app.stage.present.has(id)
		verify(app.rig.room == id and visible, "walk to " + id)
		verify(app.rig.valid_snapshot(app.rig.remember()), "remember walk in " + id)
		walked += 1
	var pos = app.rig.anchor
	await key(KEY_F)
	verify(not app.roaming and app.rig.mode == "fly" and app.rig.anchor == pos, "take off in place")
	await key(KEY_V)
	verify(app.roaming and app.rig.anchor == pos, "land in place")
	await key(KEY_B)
	verify(app.reading.marks.size() == 1, "capture bookmark")
	await key(KEY_T)
	await click("moment/day/2")
	await click("moment/field/0")
	for digit in [0, 7, 2, 1, 4, 6]:
		await key(KEY_0 + digit)
	verify(app.reel.position == 0., "editing time must not seek")
	await key(KEY_ENTER)
	var target := 55. * 3600. + 21. * 60. + 46.
	verify(app.reel.position == target and app.roaming and not app.reel.running, "second precision")
	await key(KEY_T)
	await click("moment/add")
	verify(app.reading.marks.size() == 2, "add second marker")
	await shot("clock")
	await click("moment/read/1")
	verify(app.roaming and app.rig.anchor == pos and app.reel.position == 0., "bookmark view")
	await click("return_view")
	verify(app.reel.position == target, "restore from bookmark")
	await key(KEY_T)
	await click("moment/remove/0")
	verify(app.reading.marks.size() == 2, "remove confirmation")
	await click("moment/remove/0")
	verify(app.reading.marks.size() == 1, "remove only selected")
	await click("moment/read/0")
	await key(KEY_ESCAPE)
	verify(app.reading.latest.get("roaming", false), "remember walking position")
	await click("resume")
	verify(app.roaming and app.rig.anchor == pos, "continue walking")
	await key(KEY_V)
	verify(not app.roaming and app.rig.mode == "explore" and app.rig.room == "gate", "restore camera")
	await key(KEY_ESCAPE)


func reopen():
	if not logic_only:
		verify(app.sync_mode == DisplayServer.VSYNC_ENABLED, "standard sync saved on restart")
		verify(DisplayServer.window_get_vsync_mode() == app.sync_mode, "sync applied on restart")
	verify(app.feature.resume_time == STORY_MARK, "剧情重演覆盖了跨进程续看位置")
	verify(not app.marked and not app.reading.latest.is_empty(), "reading loaded on restart")
	verify(app.reading.marks.size() == 1, "bookmark persisted")
	await click("story_continue")
	verify(app.screen == "story" and app.feature.excerpt == Vector2.ZERO
		and app.feature.seconds >= STORY_MARK and app.feature.seconds < STORY_MARK + .5, "继续剧情")
	await key(KEY_ESCAPE)
	await click("resume")
	verify(app.screen == "watch" and app.reel.position == 554400., "cold resume at ending")
	verify(not app.reel.running and app.state.outcome == "killer_escaped", "resumed outcome")
	await key(KEY_T)
	await click("moment/read/0")
	verify(app.roaming and app.rig.room == "salon" and app.reel.position == 0., "cold bookmark")
	await click("return_view")
	verify(app.reel.position == 554400. and not app.roaming, "return to resumed scene")
	print("EBONY_REOPEN ", {"failures": failures})
	app.finish()
	await drain_audio()


func story_mark():
	# 用真实菜单留下非零剧情进度，以便检查重演时正片存档是否独立。
	await click("story")
	verify(app.screen == "story" and app.feature.excerpt == Vector2.ZERO, "进入剧情放映")
	await key(KEY_SPACE)
	app.feature.seek(STORY_MARK)
	await key(KEY_ESCAPE)
	verify(app.screen == "menu" and app.feature.resume_time == STORY_MARK, "保存剧情进度")
	await click("observe")
	verify(app.screen == "watch" and not app.reel.film and not app.reel.running, "进入自由观察")
	await key(KEY_TAB)
	await key(KEY_K)
	verify(app.sheet == "atlas" and not app.links_open, "地图打开时拦截 K")
	await key(KEY_ESCAPE)
	await reenact(0)
	app.seek(app.recording.event_time("writer_attack"))
	app.act("person/detective")
	await advance()
	await reenact(1)
	app.seek(0.)
	await key(KEY_ESCAPE)


func reenact(slot: int):
	var before: Dictionary = app.viewpoint()
	var interval: Vector2 = app.ReplayLinks.interval(app.feature.data, slot)
	await key(KEY_K)
	verify(app.links_open, "打开剧情重演")
	await key(KEY_1 + slot)
	verify(app.screen == "story" and app.feature.excerpt == interval and interval.y > interval.x,
		"重演选段 " + str(slot))
	verify(app.reel.position == before.time, "重演改变案件时间")
	if slot == 3:
		# 从最后一个画面自然播完，另三个片段用 Esc 退出。
		app.feature.seek(interval.y)
		await advance(4)
	else:
		await key(KEY_ESCAPE)
	verify(app.screen == "watch" and not app.links_open and app.feature.excerpt == Vector2.ZERO,
		"退出剧情重演 " + str(slot))
	verify(app.viewpoint() == before, "重演后恢复时间和构图 " + str(slot))
	verify(app.feature.resume_time == STORY_MARK, "重演后保持剧情续看位置")


func chapter_return():
	# 快捷键与时间轴上的前后按钮共用上一跳，和纪事页的地点跳转保持一致。
	var opening: Dictionary = app.viewpoint()
	await key(KEY_BRACKETRIGHT)
	verify(app.reel.position == 86400. and app.rig.room == "generator", "first chapter")
	await key(KEY_LEFT, true)
	verify(app.reel.position == opening.time and app.reel.film and not app.reel.running, "return to paused film")
	await key(KEY_BRACKETRIGHT)
	await key(KEY_BRACKETRIGHT)
	verify(app.reel.position == 172800. and not app.state.powered, "second chapter")
	await key(KEY_LEFT, true)
	verify(app.reel.position == 86400. and app.rig.room == "generator" and app.state.powered, "return one chapter")
	await key(KEY_BRACKETLEFT)
	await key(KEY_BRACKETLEFT)
	verify(app.reel.position == 0. and app.rig.room == "study", "prologue boundary")
	await key(KEY_LEFT, true)
	verify(app.reel.position == 86400., "prologue keeps last jump")
	app.return_to(opening)
	await advance()


func instant_bookmarks():
	# 两次按键之间不等绘制，确保收藏的镜头与新时刻相符。
	var opening: Dictionary = app.viewpoint()
	var count: int = app.reading.marks.size()
	app.act("observe")
	app.position_at(288013.24)
	app.act("room/merchant")
	tap(KEY_C)
	tap(KEY_B)
	verify(app.reading.marks.size() == count + 1, "bookmark during cut")
	if app.reading.marks.size() > count:
		var shot: Dictionary = app.reading.marks[0]
		verify(shot.rig.mode == "film" and shot.rig.room == "hall", "instant film bookmark")
		await advance()
		app.return_to(shot)
		verify(app.reel.film and app.rig.anchor == shot.rig.anchor, "replay saved composition")
		verify(app.reading.remove(0), "remove film bookmark")
	app.act("observe")
	app.position_at(app.recording.duration)
	app.act("person/writer")
	tap(KEY_BRACKETRIGHT)
	verify(app.rig.mode == "follow" and app.rig.room == "estates", "keep following at end")
	tap(KEY_SPACE)
	tap(KEY_B)
	verify(app.reading.marks.size() == count + 1, "bookmark during restart")
	if app.reading.marks.size() > count:
		var start: Dictionary = app.reading.marks[0]
		verify(start.time == 0. and start.rig._follow.inactive == "" and start.rig.room != "estates", "restart pose")
		verify(app.reading.remove(0), "remove restart bookmark")
	tap(KEY_BRACKETLEFT)
	verify(app.rig.mode == "follow" and app.rig.subject == "writer", "keep following at start")
	app.return_to(opening)
	await advance()


func journal():
	# 从终幕翻阅已知事件，逐条走真实的热点，并且都可退回原时刻。
	var end: float = app.reel.position
	var count := 0
	for i in app.book.pages.size():
		var page: Dictionary = app.book.pages[i]
		for j in page.facts.size():
			await click("journal/read/" + str(i))
			verify(app.reel.position == end, "browsing changed time")
			await click("journal/place/" + str(j))
			verify(app.rig.room == page.facts[j].room and app.reel.position == page.time, "fact " + str(count))
			await click("return_view")
			verify(app.reel.position == end, "return from fact " + str(count))
			await key(KEY_J)
			count += 1
	verify(count == app.recording.events.size() + 1, "facts including prologue")
	await click("journal/role/writer")
	verify(app.rig.subject == "writer" and app.state.poses.writer.status != "out", "before farewell")
	await click("return_view")
	var attack: int = app.book.current(app.recording.event_time("writer_attack"))
	for side in ["before", "at", "after"]:
		await key(KEY_J)
		await click("journal/read/" + str(attack))
		await click("journal/" + side)
		var t: Vector2 = app.book.around(attack)
		var target: float = {"before": t.x, "at": app.book.pages[attack].time, "after": t.y}[side]
		verify(absf(app.reel.position - target) < .001, "attack " + side)
		await click("return_view")
		verify(app.reel.position == end, "return from attack " + side)


func run():
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen == "loading":
		await process_frame
	await advance(19)
	verify(app.screen == "menu", "menu")
	if "--reopen" in OS.get_cmdline_user_args():
		await reopen()
		return
	verify(app.cast.nodes.size() == 13 and app.stage.props.size() == 6, "cast and furnishings")
	verify(app.panel.portraits.size() == 13 and app.panel.archive.stills.size() == 6, "albums")
	await click("settings")
	await click("quality/0")
	verify(app.quality == 0 and not app.stage.lights.environment.ssil_enabled, "light profile")
	await click("quality/3")
	verify(app.quality == 3 and app.stage.lights.environment.ssao_enabled and not app.stage.lights.environment.ssil_enabled, "balanced profile")
	await click("quality/2")
	verify(app.quality == 2 and root.scaling_3d_scale > 1.1, "gallery profile")
	await click("quality/1")
	if not logic_only:
		for mode in [DisplayServer.VSYNC_DISABLED, DisplayServer.VSYNC_MAILBOX, DisplayServer.VSYNC_ENABLED]:
			await click("sync/" + str(mode))
			var active := DisplayServer.window_get_vsync_mode()
			verify(app.sync_mode == active, "sync selection matches display")
			verify(active == mode or active == DisplayServer.VSYNC_ENABLED, "unsupported sync fallback")
	await click("options/2")
	await click("sound")
	verify(app.muted, "mute")
	await key(KEY_M)
	verify(not app.muted, "unmute")
	await click("credits")
	verify(app.sheet == "credits", "credits")
	await key(KEY_ESCAPE)
	await story_mark()
	await explore()
	await click("cinema")
	await advance(14)
	verify(app.screen == "watch" and app.reel.film and app.reel.running and app.reel.position > 0, "press play")
	var running_at: float = app.reel.position
	await key(KEY_K)
	verify(app.links_open and app.reel.position == running_at, "展开重演时暂停全知放映")
	await key(KEY_ESCAPE)
	verify(not app.links_open and app.reel.position > running_at, "收起重演后继续放映")
	await key(KEY_SPACE)
	var moment = app.reel.position
	await advance(4)
	verify(moment == app.reel.position and not app.reel.running, "hold")
	await reenact(2)
	await reenact(3)
	await chapter_return()
	await instant_bookmarks()
	await hover(Vector2(app.panel.w * .5, app.panel.h - 49.))
	await click("director")
	verify(not app.reel.film and not app.reel.running and app.reel.position == moment, "detach")
	await key(KEY_RIGHT)
	verify(absf(app.reel.position - moment - 600.) < .0001, "ten minute seek")
	await click("reverse")
	await advance(8)
	verify(app.reel.running and app.reel.direction == -1 and app.reel.position < moment + 600., "reverse")
	await key(KEY_SPACE)
	await click("reverse")
	await key(KEY_SPACE)
	await click_at(app.panel.track.get_center())
	verify(absf(app.reel.position - 277200.) < 1. and not app.reel.running, "scrub midpoint")
	var centre = app.panel.track.get_center()
	var zoom = app.rig.span
	for i in 4:
		await click_at(centre, MOUSE_BUTTON_WHEEL_UP)
	await click_at(centre + Vector2(app.panel.track.size.x * .25, 0))
	verify(absf(app.reel.position - 277350.) < .01 and app.rig.span == zoom, "zoom ruler only")
	await click_at(centre, MOUSE_BUTTON_RIGHT)
	verify(absf(app.reel.position - 277350.) < .01, "reset scale without seeking")
	await click_at(centre)
	verify(absf(app.reel.position - 277200.) < 1., "return to full duration")
	await key(KEY_TAB)
	verify(app.sheet == "atlas", "open atlas")
	await click("room/study")
	verify(app.rig.room == "study" and not app.sheet, "study")
	await key(KEY_P)
	await click("person/writer")
	verify(app.rig.subject == "writer", "select writer")
	await key(KEY_L)
	verify(app.sheet == "trails", "open trails")
	await click("trail/role/butler")
	await shot("trails")
	await click("trail/home")
	verify(app.reel.position == 0. and app.rig.subject == "butler", "return to route origin")
	await click("return_view")
	verify(app.reel.position == 277200. and app.rig.subject == "writer", "recover previous view")
	await key(KEY_1)
	verify(app.rig.eyes and not app.cast.nodes.writer.visible, "eye view")
	await key(KEY_END)
	verify(not app.rig.eyes and app.rig.room == "estates", "hold after departure")
	await hover(Vector2(app.panel.w * .5, app.panel.h - 49.))
	await click_at(app.panel.track.get_center())
	verify(app.rig.eyes and app.rig.subject == "writer", "keep following while scrubbing")
	await key(KEY_2)
	verify(not app.rig.eyes and app.rig.close and app.cast.nodes.writer.visible, "closeup")
	await key(KEY_BACKSPACE)
	await key(KEY_F)
	verify(app.rig.mode == "fly", "fly")
	var old_yaw = app.rig.yaw
	var button = InputEventMouseButton.new()
	button.button_index = MOUSE_BUTTON_LEFT
	button.position = Vector2(560., 509.)
	button.pressed = true
	root.push_input(button, true)
	var motion = InputEventMouseMotion.new()
	motion.position = Vector2(890., 509.)
	root.push_input(motion, true)
	button.pressed = false
	button.position = motion.position
	root.push_input(button, true)
	await advance()
	verify(absf(app.rig.yaw - old_yaw) > 1.6, "orbit drag")
	await key(KEY_F)
	await key(KEY_O)
	await click("object/03-range")
	verify(app.rig.prop == "03-range" and app.rig.room == "kitchen", "catalog")
	await key(KEY_G)
	verify(app.rig.room == "all", "cutaway")
	await key(KEY_G)
	verify(app.rig.room == "estates", "exterior")
	await key(KEY_J)
	await click("page/2")
	verify(app.reel.position == 172800. and not app.state.powered and app.state.fuel == 0, "loss of power")
	await key(KEY_LEFT)
	verify(app.state.powered and app.state.fuel == 1, "power restored on rewind")
	await key(KEY_RIGHT)
	await key(KEY_H)
	verify(not app.show_hud and app.panel.hits.is_empty(), "clean frame")
	await key(KEY_H)
	await key(KEY_ESCAPE)
	await click("salon")
	verify(app.screen == "walk" and app.stage.salon.visible, "rehearsal")
	await click("walk_view")
	verify(app.rig.walking_close(), "近身按钮")
	await key(KEY_2)
	verify(not app.rig.close and app.rig.radius == 0., "键盘切回全景")
	var begin = app.practice.pilot.point
	var destination = Vector2(-.85, 1.76)
	await click_at(app.rig.salon_point(destination, .02))
	await advance(24)
	verify(app.practice.pilot.point.distance_to(begin) > .055, "floor click")
	app.practice.pilot.route.clear()
	var p = app.practice.pilot.point
	Input.action_press(&"ui_right")
	Input.action_release(&"ui_right")
	var e = InputEventKey.new()
	e.physical_keycode = KEY_W
	e.keycode = KEY_W
	e.pressed = true
	Input.parse_input_event(e)
	await advance(32)
	e.pressed = false
	Input.parse_input_event(e)
	await advance(4)
	verify(p.distance_to(app.practice.pilot.point) > .1, "W key")
	await click("visit/pianist")
	await key(KEY_2)
	verify(app.rig.close, "走近钢琴师时切近景")
	await arrive("pianist")
	await advance(13)
	await shot("opening")
	await key(KEY_1)
	verify(app.practice.current == "count", "first reply")
	await key(KEY_SPACE)
	verify(app.practice.current == "rhythm", "continued dialogue")
	await key(KEY_2)
	verify(app.practice.current == "author", "second branch")
	verify(app.rig.close and not app.rig.walking_close(), "对白数字键只选回答")
	await click("take")
	verify(not app.practice.current and app.rig.walking_close(), "还原近身机位")
	await key(KEY_R)
	verify(not app.rig.close and app.rig.radius == 0., "全室复位")
	await click("visit/butler")
	await arrive("butler")
	await click("reply/1")
	await click("take")
	verify(app.practice.current == "game", "butler branch")
	await click("leave")
	verify(app.practice.waltz.endings.size() == 2, "paired conversations")
	await click("exit_walk")
	verify(app.practice.waltz.endings.is_empty(), "rehearsal state reset")
	verify(app.screen == "watch" and app.reel.position == 172800. and not app.state.powered, "restore time")
	verify(app.cast.position == Vector3.ZERO and app.rig.room == "hall", "restore stage")
	verify(app.stage.active == "hall" and not app.stage.second, "restore interior after trial")
	var pose: Dictionary = app.state.poses.detective
	var feet: Vector3 = app.cast.nodes.detective.global_position
	verify(Vector2(feet.x, feet.z).distance_to(Vector2(pose.x, pose.z)) < .001, "restore actor after trial")
	for role in app.recording.order:
		app.act("person/" + role)
		await advance(2)
		verify(app.cast.nodes[role].is_visible_in_tree(), role + " actor not visible")
	for id in app.stage.directory:
		app.act("room/" + id)
		await advance(1)
		verify(app.stage.present.has(id), "visible room " + id)
		visited += 1
	for entry in app.recording.events:
		app.seek(entry.time)
		await advance()
		verify(app.state.time == entry.time, entry.id + " timestamp")
		forward_fact(entry.id, app.state)
	await key(KEY_HOME)
	verify(
		app.reel.position == 0 and app.state.powered and app.state.storm and app.state.outcome == null,
		"return to start"
	)
	await key(KEY_END)
	verify(
		app.reel.position == 554400. and app.state.outcome == "killer_escaped" and not app.state.storm, "end"
	)
	await key(KEY_J)
	await shot("events")
	await journal()
	await key(KEY_ESCAPE)
	await click("resume")
	verify(app.screen == "watch" and app.reel.position == 554400., "menu resume")
	print(
		"EBONY_JOURNEY ",
		{
			"mode": "simulation" if logic_only else "window",
			"failures": failures,
			"visits": visited,
			"walking": walked,
			"roles": app.cast.nodes.size(),
			"events": app.recording.events.size()
		}
	)
	await key(KEY_ESCAPE)
	await click("quit")
	await drain_audio()


func forward_fact(id: String, frame: Dictionary):
	match id:
		"writer_attack":
			verify(frame.poses.detective.hp == 4, "confrontation")
		"merchant_death_unseen":
			verify(frame.poses.merchant.status == "dead", "merchant")
		"storm_off":
			verify(not frame.storm, "snow")
		"writer_flee":
			verify(frame.poses.writer.status == "out", "exit")
