extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/camera/director.gd
const Operator = preload("res://camera/lens.gd")
const Timeline = preload("res://world/timeline.gd")
const Transport = preload("res://main/transport.gd")
const Chronicle = preload("res://world/chronicle.gd")
const SAMPLES := 64
const EVENTS = {
	86400: "engine", 172800: "blackout", 252000: "@merchant",
	273600: "settled", 274200: "settled", 288000: "attack",
	320400: "death", 352800: "return", 353400: "return", 547200: "thaw", 554400: "gate"
}
const SUBJECTS = {
	"study": ["host"], "waiting": ["merchant"], "face": ["detective"],
	"approach": ["writer", "detective"], "attack": ["writer", "detective"],
	"passage": ["writer"], "doorway": ["writer"], "death": ["merchant", "writer"],
	"settled": ["merchant"], "return": ["writer"], "escape": ["writer"], "gate": ["writer"]
}
var recording = Timeline.new()
var book = Chronicle.new(recording)
var reel = Transport.new(recording.duration)
var director = reel.director
var rig
var failures: Array[String] = []


func _initialize():
	call_deferred("_run")


func check(ok: bool, label: String):
	if not ok and not failures.has(label):
		failures.append(label)
		printerr("FAIL ", label)


func _frame(t: float) -> Dictionary:
	reel.seek(t)
	var frame = recording.at(t)
	director.compose(rig, frame)
	rig.apply()
	check(rig.valid_snapshot(rig.remember()), "无效的放映快照 " + str(director.index))
	check(director.advance(0.) == frame.time, "暂停跳时")
	return frame


# 用 16:9 视锥核对实际走位，遮挡仍由 sightlines 和实机渲染验收。
func _visible(point: Vector3) -> bool:
	var p: Vector3 = rig.lens.to_local(point)
	var half: float = rig.lens.size / 2.
	if rig.lens.projection == Camera3D.PROJECTION_PERSPECTIVE:
		half = -p.z * tan(deg_to_rad(rig.lens.fov) * .5)
	return -p.z > rig.lens.near and -p.z < rig.lens.far and absf(p.x) < half * 16. / 9. and absf(p.y) < half


func _shots():
	var end := 0.
	var cast := {}
	var screen := 0.
	var chapters := {}
	for shot in director.REELS:
		var key: String = shot[3]
		check(shot[0] == end and shot[0] < shot[1] and shot[2] >= 4., "时间断层或镜头过短 " + key)
		_frame(end * 3600.)
		check(absf(director.screen_time() - screen) < .00001, "镜头切点偏移 " + key)
		check(director.chapter() != "", "章节名为空 " + key)
		chapters[director.chapter()] = true
		screen += shot[2]
		end = shot[1]
		var people: Array = [key.substr(1)] if key.begins_with("@") else SUBJECTS.get(key, [])
		var caption_frames := 0
		for i in SAMPLES:
			var time := lerpf(shot[0], shot[1], (i + .5) / SAMPLES) * 3600.
			var frame = _frame(time)
			if director.focus():
				check(director.focus() in people, "主角标签与镜头不符 " + key)
				cast[director.focus()] = true
			if director.caption:
				caption_frames += 1
				check(shot.size() < 6 or time >= shot[5] * 3600., "提前显示字幕 " + key)
			for who in people:
				var p = frame.poses[who]
				var height := 1.5 if key == "face" else 1.
				var point := Vector3(p.x, .22 if p.status == "dead" else height, p.z)
				check(p.status != "out" and _visible(point), "%s %s 超出画幅 %.3f" % [key, who, time / 3600.])
		if shot[4]:
			var duration: float = caption_frames * shot[2] / SAMPLES
			check(duration >= maxf(2.8, shot[4].length() * .18) and duration <= 6.2,
				"字幕停留 %.2f 秒 %s" % [duration, shot[4]])
	for actor in recording.order:
		check(cast.has(actor), "没有人物主镜头 " + actor)
	check(end * 3600. == recording.duration and director.duration() == screen, "全片时间覆盖")
	check(screen >= 480. and screen <= 900., "放映总时长")
	print("EBONY_WORLD cast=", cast.size(), " chapters=", chapters.size(), " hours=", end)


func _events():
	check(recording.events.size() == 17 and book.pages.size() == EVENTS.size() + 1, "事件索引")
	for event in recording.events:
		var t: float = event.time
		var before := _frame(t - 1.)
		var frame := _frame(t)
		var shot: Array = director.REELS[director.index]
		check(shot[3] == EVENTS.get(int(t)) and t <= shot[1] * 3600., "漏拍 " + event.id)
		var saved: Dictionary = rig.remember()
		var caption: String = director.caption
		var after := _frame(t + 1.)
		_frame(t)
		check(saved == rig.remember() and caption == director.caption, "倒放构图不一致 " + event.id)
		match event.id:
			"gen_burn":
				check(before.fuel == frame.fuel + 1 and after.fuel == frame.fuel, event.id)
			"lights_off":
				check(before.powered and not frame.powered and rig.room == "hall", event.id)
			"writer_attack":
				check(before.poses.detective.hp > frame.poses.detective.hp, event.id)
			"merchant_death_unseen":
				check(before.poses.merchant.status != "dead" and frame.poses.merchant.status == "dead", event.id)
				check(not caption and frame.poses.writer.cell == "c7_6", "作家抵达与商人身亡同刻")
			"storm_off":
				check(before.storm and not frame.storm and rig.room == "estates", event.id)
			"writer_flee":
				check(before.poses.writer.status != "out" and frame.poses.writer.status == "out", event.id)
			"outcome_killer_escaped":
				check(before.outcome == null and frame.outcome == "killer_escaped", event.id)
				check(director.caption.contains("逃出") and not director.focus(), "终幕离场字幕")
		print("EVENT ", event.id, " ", int(t), " ", shot[3], " ", rig.room,
			" screen=", snappedf(director.screen_time(), .01))


func _merchant_room():
	# 以同一条走位验证从门口到室内的构图。逐帧过切口，不能靠跳时避开两人同框。
	var arrival: float = recording.event_time("writer_hunt")
	var death: float = recording.event_time("merchant_death_unseen")
	check(arrival == death, "商人房事件时序")
	for hour in [88.8, 89., 89.11]:
		_frame(hour * 3600.)
		check(rig.room == "merchant", "商人房重建机位")
		for who in ["writer", "merchant"]:
			var p = recording.at(hour * 3600.).poses[who]
			for height in [.22, 1.7]:
				check(_visible(Vector3(p.x, height, p.z)), "商人房双人构图 " + who)
	director.select(death)
	var pivot: float = director.screen_time()
	check(director.advance(-3.9) > 88.8 * 3600., "进门镜头过短")
	check(director.advance(3.9 + 12.) < 89.11 * 3600., "室内镜头过短")
	for i in 16 * 30:
		director.advance(-1. / 30.)
		check(director.dissolve == 0., "跨过商人房门槛时遮住了动作")
	check(absf(director.screen_time() - pivot + 4.) < .00001, "商人房倒放漂移")


func _play(direction: int, speed: int, step: float):
	reel.seek(0. if direction > 0 else recording.duration)
	reel.direction = direction
	reel.speed = speed
	reel.running = true
	var seen := {}
	var pages := {}
	var step_size: float = step * Transport.SPEEDS[speed]
	for i in ceili(director.duration() / step_size) + 3:
		var before: float = reel.position
		var previous: float = director.screen_time()
		reel.tick(step)
		var expected: float = clampf(previous + direction * step_size, 0., director.duration())
		if i > 0:
			check(absf(director.screen_time() - expected) < .00001, "银幕时间跳变")
		check((reel.position - before) * direction >= 0., "播放方向")
		seen[director.index] = true
		pages[book.current(reel.position)] = true
		if not reel.running:
			break
	check(not reel.running and reel.position == (recording.duration if direction > 0 else 0.), "首尾停留")
	check(seen.size() == director.REELS.size(), "遗漏镜头")
	check(pages.size() == book.pages.size(), "遗漏事件时刻")


func _run():
	var stage = Operator.Level.new()
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	rig = Operator.new(root, stage)
	rig.mode = "film"
	reel.cinema(true)
	_shots()
	_events()
	_merchant_room()
	_play(1, 3, 1. / 30.)
	_play(1, 5, .12)
	_play(-1, 7, 1. / 30.)
	print("EBONY_DIRECTOR shots=", director.REELS.size(), " seconds=", snappedf(director.duration(), .01),
		" events=", recording.events.size(), " failures=", failures.size())
	quit(int(not failures.is_empty()))
