extends "capture.gd"
## 发行程序的实机巡览和完整放映。由 Movie Maker 同步采集画面和游戏混音。
class Pilot extends "res://main/controls.gd":
	var stick := Vector2.ZERO

	func travel() -> Vector2:
		return stick

	func height() -> float:
		return 0.


var a
var index := 0
var mode: String = OS.get_environment("EBONY_MOVIE_SAMPLE")


func hold(n: int):
	for tick in n:
		await RenderingServer.frame_post_draw
		index += 1


func cue(title: String, offset := 0):
	print("CUE ", index + offset, " ", title)


func swing(n: int, angle: float):
	for j in n:
		var f := smoothstep(0., n, float(j + 1)) - smoothstep(0., n, float(j))
		a.rig.rotate(Vector2(-deg_to_rad(angle) / .0053 * f, 0.))
		await hold(1)


func stroll():
	# 仅提供行走方向，移动、楼梯高度、开门、避让和脚步都走实际的游戏循环。
	var keys = a.keys
	var pilot := Pilot.new()
	a.keys = pilot
	a.act("wander")
	a.seek(0.)
	cue("entry")
	await hold(42)
	for v in [
		[0., 12.05, 0., 1.], [0., 8.48, 0., 2.], [0., 4.8, -4., -5.],
		[2.48, 2.49, -26., -6.], [2.48, 1.35, -20., -7.], [3.49, -.72, 0., -19.],
		[3.49, -4.95, 9., -7.], [.52, -4.95, 90., 2.], [-7.26, -4.95, 97., 4.],
		[-7.26, -2.6, 163., 3.], [-11.35, -2.6, 99., 5.]
	]:
		var point := Vector2(v[0], v[1])
		var origin := Vector2(a.rig.anchor.x, a.rig.anchor.z)
		var yaw: float = a.rig.yaw
		var tilt: float = a.rig.tilt
		var frames := ceili(origin.distance_to(point) * 30. / 2.25)
		for k in frames + 12:
			var diff := point - Vector2(a.rig.anchor.x, a.rig.anchor.z)
			if diff.length() < .012:
				break
			var f := smoothstep(0., frames * .88, k + 1.)
			a.rig.yaw = lerp_angle(yaw, deg_to_rad(v[2]), f)
			a.rig.tilt = lerpf(tilt, deg_to_rad(v[3]), f)
			pilot.stick = (diff * (30. / 2.25)).limit_length().rotated(a.rig.yaw)
			await hold(1)
		pilot.stick = Vector2.ZERO
		if point.distance_to(Vector2(a.rig.anchor.x, a.rig.anchor.z)) > .04:
			push_error("步行遇阻 " + str(a.rig.anchor))
			break
		if point == Vector2(0., 4.8):
			cue("foyer")
			a.act("hud")
			await hold(27)
		elif point == Vector2(3.49, -.72):
			cue("stairs")
		elif point == Vector2(.52, -4.95):
			cue("balcony")
	a.keys = keys
	if a.rig.room != "salon" or absf(a.rig.anchor.y - 5.48) > .01:
		push_error("未走到会客室")
	await hold(54)


func feature():
	cue("feature")
	a.act("cinema")
	var director = a.reel.director
	# Movie Maker 固定 30 fps，首帧用于定位，另留一帧浮点舍入余量。
	var limit := index + ceili(director.duration() * 30.) + 2
	var shot := -1
	var chapter := ""
	while a.reel.running and index < limit:
		await hold(1)
		if director.index != shot:
			# hold 返回时当前镜头的第一帧已经画完。
			shot = director.index
			cue("shot_%02d" % [shot + 1], -1)
			if chapter != director.chapter():
				chapter = director.chapter()
				cue("chapter_" + chapter, -1)
	if a.reel.running or a.reel.position != a.recording.duration or shot != director.REELS.size() - 1:
		push_error("放映未完成")
	cue("outcome")
	await hold(108)
	cue("end")
	a.finish()


func settle(name: String, chapter: String = ""):
	var timer = 0
	while a.practice.current != name and timer < 340:
		await hold(1)
		timer += 1
	if timer >= 340:
		push_error("Failed to approach " + name)
		a.finish()
	cue(chapter if chapter else name)


# 只驱动实机已有的试走、环绕与跟随镜头。时钟始终由游戏推进。
func performer(role: String, t: float, speed: int, angle: float, tilt: float, span: float, n: int, arc: float):
	cue(role)
	a.seek(t)
	a.reel.speed = speed
	a.reel.direction = 1
	a.reel.running = true
	a.rig.follow(role, a.state, span < 1.86)
	a.rig.rotate(Vector2(
		angle_difference(deg_to_rad(angle), a.rig.yaw) / .0053,
		(a.rig.tilt - deg_to_rad(tilt)) / .0045
	))
	a.rig.zoom(log(span / a.rig.span) / .105)
	await swing(n, arc)


func performances():
	a.act("quality/2")
	a.act("salon")
	a.act("walk_view")
	a.act("hud")
	cue("case")
	await swing(72, 38.)
	a.practice.go(Vector2(-.016, 3.09))
	await swing(63, 24.)
	a.practice.go(Vector2(2.72, 2.614))
	await swing(78, -49.)
	cue("salon_turn")
	a.act("visit/pianist")
	await settle("pianist", "piano_line")
	await hold(120)
	a.act("reply/0")
	cue("inspector_line")
	await hold(78)
	a.act("leave")
	a.act("visit/butler")
	await settle("butler", "tea_line")
	await hold(122)
	a.act("leave")
	a.act("exit_walk")
	a.act("observe")
	a.show_hud = false
	# 原轨迹从门边经过，调整机位让人物在选定时段内完整入镜。
	await performer("butler", 36420., 3, -24., 11., 1.53, 101, 23.)
	await performer("pianist", 58132., 2, 42., 11., 2.68, 143, -30.)
	await performer("hunter", 54020., 3, 40., 10., 1.27, 106, -22.)
	await performer("gardener", 80305., 4, 57., 14., 2.64, 98, 29.)
	await performer("maid", 76041., 3, -48., 18., 2.75, 97, 18.)
	await performer("cook", 74240., 3, 36., 11., 1.45, 84, 29.)
	await performer("old_lady", 9063., 3, 172., 9., 1.15, 84, -33.)
	await performer("merchant", 40240., 2, 48., 14., 1.42, 95, -32.)
	await performer("nurse", 58214., 2, -59., 12., 1.21, 97, -16.)
	await performer("doctor", 79692., 3, -49., 10., 1.41, 92, -29.)
	await performer("host", 1378., 3, 88., 35., 3.21, 87, -18.)
	await performer("writer", 43755., 3, -125., 12.5, 2.63, 108, 19.)
	await performer("detective", 287337., 2, 97., 7., 1.15, 85, -34.)
	cue("encounter")
	a.act("cinema")
	a.show_hud = false
	a.seek(79.983 * 3600., false)
	await hold(185)
	if a.reel.director.REELS[a.reel.director.index][3] != "attack":
		push_error("双人表演超出镜头时段")
	a.act("observe")
	a.show_hud = false
	cue("last_light")
	a.reel.running = false
	a.act("room/estates")
	a.seek(16.3 * 3600.)
	await swing(114, 10.)
	cue("end")
	a.finish()


func run():
	a = load("res://main/game.tscn").instantiate()
	root.add_child(a)
	# 巡览只执行下方编排的操作，窗口收到的键鼠事件不能改变录制内容。
	a.set_process_input(false)
	while a.screen == "loading":
		await hold(1)
	a.act("quality/1")
	a.panel.cursor = Vector2(-100., -100.)
	if mode == "cast":
		await performances()
		return
	if mode == "film":
		await feature()
		return
	cue("menu")
	await hold(103)
	await stroll()
	if mode == "sample":
		cue("end")
		a.finish()
		return
	a.act("hud")
	a.act("atlas")
	cue("floorplan")
	await hold(84)
	a.act("close")
	cue("play")
	a.act("cinema")
	await hold(192)
	a.act("hud")
	await hold(192)
	cue("people")
	a.act("hud")
	a.act("people")
	await hold(87)
	cue("character")
	a.act("person/detective")
	a.act("framing")
	await swing(107, 24.)
	cue("hall")
	a.act("room/hall")
	a.act("hud")
	await swing(87, 8.)
	cue("follow")
	a.act("director")
	a.seek(10.125 * 3600., false)
	await hold(262)
	cue("trails")
	a.act("hud")
	a.act("person/butler")
	a.seek(37.5 * 3600.)
	a.act("trails")
	await hold(87)
	a.act("close")
	a.act("bookmark")
	await hold(39)
	cue("bookmark")
	a.act("moments")
	await hold(72)
	a.act("close")
	cue("power")
	a.act("director")
	a.seek(47.71 * 3600., false)
	await hold(314)
	cue("journal")
	a.act("entries")
	await hold(87)
	a.act("close")
	cue("mezzanine")
	a.act("room/landing")
	a.seek(4.15 * 3600.)
	await swing(95, -14.)
	cue("catalog")
	a.act("objects")
	await hold(78)
	cue("gramophone")
	a.act("object/02-gramophone")
	a.act("hud")
	await swing(87, 23.)
	cue("typewriter")
	a.act("object/04-typewriter")
	await swing(78, -27.)
	cue("rehearsal")
	a.act("salon")
	await hold(60)
	a.practice.go(Vector2(-.016, 3.09))
	await hold(64)
	a.act("visit/pianist")
	await settle("pianist")
	await hold(128)
	a.act("reply/0")
	await hold(76)
	a.act("take")
	await hold(124)
	a.act("leave")
	a.act("visit/butler")
	await settle("butler")
	await hold(147)
	a.act("reply/1")
	await hold(93)
	a.act("take")
	await hold(127)
	a.act("leave")
	a.act("visit/chess")
	await settle("chess")
	await hold(113)
	a.act("leave")
	a.act("hud")
	await swing(91, 15.)
	a.act("exit_walk")
	a.show_hud = false
	a.reel.running = false
	a.seek(16.74 * 3600.)
	a.act("room/estates")
	cue("evening")
	await swing(150, 13.)
	cue("end")
	a.finish()
