extends SceneTree
## Native stage smoke test. All frames are synthetic viewer projections:
## no network settings, engine mutations, character histories or saves.
const Estate = preload("res://manor/estate.gd")
const Cast = preload("res://actors/cast.gd")
const Director = preload("res://detective/stage/director.gd")
const Venues = preload("res://detective/stage/venues.gd")
const CAST := {
	"H":["pianist", "doctor", "butler", "writer"], "S":["host","doctor"], "B":["butler"],
	"R":["gardener","butler"], "M":["merchant","doctor","butler"], "G":["hunter"],
	"K":["cook","maid"], "D":["pianist","cook","maid","old_lady"], "Y":["gardener","hunter"],
	"W":["old_lady","hunter"], "C":["writer","doctor","maid"], "I":["doctor","nurse"],
	"A":["maid","nurse"], "T":["writer","doctor"]
}
const EDGES := ["HS","HB","HR","HM","HG","HD","HC","BK","KD","RY","YW","WG","CI","CA","CT","CM"]
var cast: Cast
var stage: Estate
var rig := {}
var unfocused := false
var handler: Director
var mode := DisplayServer.get_name() == "headless"
var output := OS.get_environment("EBONY_WORK")
var viewport: SubViewport
var errors := 0
var sounds := 0


func _initialize() -> void:
	call_deferred("_run")


func check(value: bool, issue: String) -> void:
	if not value:
		printerr("CHECK FAILED ", issue)
		errors += 1


func frame_for(room: String, rid: int) -> Dictionary:
	var actions := []
	if room == "H":
		actions.append({"id":"visit:clock", "label":"走在前面的钟", "target":"lamp"})
	elif room == "S":
		actions.append({"id":"visit:desk", "label":"没喝完的一口", "target":"desk"})
	else:
		actions.append({"id":"inspect:" + room, "label":"查看", "target":"clue"})
	for id in CAST[room]:
		if id != "host":
			actions.append({"id":"ask:" + id, "label":"询问", "target":id})
	for pair in EDGES:
		if room in pair:
			var dest: String = pair.replace(room, "")
			actions.append({"id":"move:" + dest, "label":"前往", "target":dest})
	return {
		"room":room,"time":0,"run_id":"stage-qa","revision":rid,"actors":CAST[room],"actions":actions,
		"history":[{"action":"move:" + room}],"chapter":1,"lights":true,"campaign":true,"busy":{},
		"chronicle":{"leads":[]}
	}


func _run() -> void:
	if not mode and (output.is_empty() or DirAccess.make_dir_recursive_absolute(output) != OK):
		quit(2)
		return
	if not mode and not await preload("../../cinema/window.gd").prepare(self):
		quit(2)
		return
	viewport = SubViewport.new()
	viewport.own_world_3d = true
	viewport.size = Vector2i(1600, 900)
	viewport.msaa_3d = Viewport.MSAA_2X
	viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED
	root.add_child(viewport)
	var parent := Node3D.new()
	viewport.add_child(parent)
	stage = Estate.new()
	parent.add_child(stage)
	stage.begin(2. * 86400.)
	for info in stage.record.assets:
		stage.install(info)
	cast = Cast.new()
	parent.add_child(cast)
	for id in Cast.LABELS:
		cast.add_actor(id)
	rig.lens = Camera3D.new()
	parent.add_child(rig.lens)
	rig.lens.current = true
	cast.position = Estate.WALK_PLANE
	cast.stand_in_salon()
	cast.hide()
	handler = Director.new()
	parent.add_child(handler)
	handler.setup(self)
	handler.footstep.connect(func(_role, _point): sounds += 1)
	var projection_file := OS.get_environment("EBONY_STAGE_PUBLIC")
	if projection_file != "":
		await _projected(projection_file)
		handler.leave()
		viewport.free()
		print("DONE ", errors, " public stage failures")
		quit(1 if errors else 0)
		return
	for room in Venues.ROOMS:
		handler.enter(frame_for(room, 0))
		handler.set_ui_mode("field")
		for i in 6:
			handler.tick(.05)
		check(handler.camera.current, "inactive camera " + room)
		check(stage.active == Venues.ROOMS[room], "wrong stage " + room)
		check(cast.visible and cast.nodes.detective.visible, "missing detective " + room)
		var marks := handler.hotspots()
		check(marks.size() == handler.frame.actions.size(), "missing marks " + room)
		for mark in marks:
			check(handler.pick(mark.position) == mark.id, "unpickable marker " + room + "/" + mark.id)
		for role in cast.nodes:
			var visible: bool = role == "detective" or role in CAST[room]
			check(visible == cast.nodes[role].visible, "wrong actor " + room + "/" + role)
		print("FIELD ", room, " marks ", marks.size(), "/", handler.frame.actions.size())
		await still("field_" + room)
		if not CAST[room].is_empty():
			handler.set_ui_mode("film")
			var role: String = CAST[room][-1]
			await say("pair_" + room, role, "two", "soft", "nod")
			await say("close_" + room, role, "close", "urgent", "point")
		handler.leave()
		check(rig.lens.current and cast.position == Estate.WALK_PLANE, "restore " + room)
	var start := frame_for("H", 0)
	var stable := start.duplicate(true)
	handler.enter(start)
	handler.set_ui_mode("confirm")
	var mark: Vector3 = cast.nodes.detective.position
	handler.anticipate("visit:clock")
	for i in 19:
		handler.tick(.05)
	check(cast.nodes.detective.position.distance_to(mark) > .34, "no approach")
	check(start == stable, "approach changed public projection")
	await still("approach")
	handler.cancel_anticipation()
	check(cast.nodes.detective.position.is_equal_approx(mark), "cancel moved hero")
	handler.set_ui_mode("film")
	await say("exterior", "narrator", "wide", "neutral", "none", {"exterior":true})
	await say("threshold", "narrator", "wide", "neutral", "none", {"exterior":"approach"})
	await say("watch", "detective", "close", "soft", "inspect", {"text":"我看了看怀表。"})
	await say("paper", "detective", "close", "guarded", "read")
	await say("write", "detective", "two", "guarded", "write")
	await say("offer_note", "detective", "over", "soft", "offer", {"text":"请看这张纸。"})
	await say("short_note", "detective", "two", "neutral", "write", {"duration":2.3})
	check(not handler.lens.hand_insert, "short sentence interrupted")
	await say("guest_note", "doctor", "two", "guarded", "write")
	check(not handler.lens.hand_insert, "borrowed the doctor's gesture")
	await say("piano", "narrator", "detail", "neutral", "none", {"piano":"double"})
	await say("witness", "pianist", "two", "sad", "nod")
	await say("gesture", "detective", "over", "urgent", "offer")
	await say("front", "pianist", "close", "guarded", "think")
	await say("clock", "narrator", "detail", "urgent", "none", {"text":"看看钟"})
	handler.pause_beat(true)
	var t: float = handler.block.seconds
	handler.tick(.07)
	check(handler.block.seconds == t, "pause advanced")
	handler.pause_beat(false)
	handler.play_beat({})
	handler.set_ui_mode("field")
	var origin: Vector3 = cast.nodes.detective.position
	var goal := Vector3(2.7, .02, 1.48)
	check(handler.walk_to(handler.camera.unproject_position(goal)), "floor pick")
	for i in 88:
		handler.tick(.05)
		if i == 12:
			await still("walking")
	var now: Vector3 = cast.nodes.detective.position
	check(now.distance_to(origin) > 1. and now.distance_to(goal) < .26, "walk arrival %s" % now)
	check(sounds > 0, "missing steps")
	handler.update_frame(frame_for("S", 1))
	for i in 60:
		handler.tick(.05)
	await still("arrival")
	handler.set_ui_mode("film")
	await say("inspect", "detective", "two", "guarded", "inspect", {"target":"desk"})
	await say("desk", "narrator", "detail", "neutral", "none", {"target":"desk", "text":"杯沿的褐痕。"})
	await say("owner", "narrator", "detail", "neutral", "none", {"target":"host", "text":"主人把头靠在手臂上。"})
	handler.play_beat({})
	handler.set_ui_mode("field")
	var next := frame_for("M", 3)
	next.lights = false
	next.merchant_dead = true
	next.campaign = false
	next.lamp = "held"
	handler.update_frame(next)
	handler.tick(.05)
	await still("dark")
	handler.set_ui_mode("film")
	await say("holding_lamp", "detective", "close", "neutral", "read")
	check(not handler.lens.hand_insert and handler.ensemble.hand._visible == handler.ensemble.hand._lantern, "lamp priority")
	handler.play_beat({})
	handler.set_ui_mode("field")
	var short_case := frame_for("S", 4)
	short_case.campaign = false
	short_case.actors = ["host"]
	handler.update_frame(short_case)
	for i in 12:
		handler.tick(.05)
	await still("short_study")
	check(cast.silhouettes.host.prone, "short case requires lying pose")
	var check_review := frame_for("H", 5)
	check_review.history = [{
		"action":"visit:clock",
		"procedures":[{"review":{"applied":true,"then":"compare_scope","actual":{"verified":false}}}]
	}]
	handler.update_frame(check_review)
	handler.set_ui_mode("film")
	await say("verified", "narrator", "wide", "neutral", "none", {"target":"lamp","participants":["detective","pianist"]})
	check(handler.ensemble._review_beat, "committed review was not staged")
	handler.leave()
	viewport.free()
	print("DONE ", errors, " stage check failures, ", sounds, " steps.")
	quit(1 if errors else 0)


func say(slug: String, role: String, shot: String, mood: String, gesture: String, extra := {}):
	var line := {
		"speaker":role, "text":"这一遍，再请你说清楚一些。", "shot":shot,"mood":mood,
		"gesture":gesture, "duration":3.4,"participants":["detective", role]
	}
	line.merge(extra, true)
	handler.play_beat(line)
	var showing := slug in ["watch","paper","write","offer_note"]
	for i in 19:
		handler.tick(.05)
		if showing and i == 10:
			check(not handler.lens.hand_insert, "early insert " + slug)
			await still(slug + "_raise")
	await still(slug)
	if showing:
		_check_hand(slug)
		for i in 32:
			handler.tick(.05)
			if i == 16:
				_check_hand(slug + "_hold")
				await still(slug + "_hold")
		check(not handler.lens.hand_insert, "late insert " + slug)
		await still(slug + "_return")


func _check_hand(tag: String) -> void:
	var hands := handler.ensemble.hand
	var view := hands.inspection()
	check(handler.lens.hand_insert and not view.is_empty(), "no hand insert " + tag)
	if view.is_empty():
		return
	var camera := handler.camera
	var aim: Vector3 = view.aim
	var normal: Vector3 = view.normal
	var facing := normal.dot(aim.direction_to(camera.global_position))
	var head := handler.block.eyes("detective")
	var closest := Geometry3D.get_closest_point_to_segment(head, camera.global_position, aim)
	check(head.distance_to(closest) > .18, "head in sightline " + tag)
	check(facing > .63, "edge-on palm " + tag)
	var item := hands._visible
	var dial := item == hands._watch
	var size := Vector2(.041, .041) if dial else (Vector2(.217, .1395) if item == hands._logbook else Vector2(.0895, .112))
	var u := item.global_basis.x * size.x
	var v := item.global_basis.z * size.y
	var width := camera.unproject_position(aim + u).distance_to(camera.unproject_position(aim - u))
	var depth := camera.unproject_position(aim + v).distance_to(camera.unproject_position(aim - v))
	check(minf(width, depth) > 160., "surface too small " + tag)
	for delta in [u+v, u-v, -u+v, -u-v]:
		var corner: Vector3 = aim + delta
		var pos := camera.unproject_position(corner) / Vector2(viewport.size)
		check(not camera.is_position_behind(corner) and pos.x > .21 and pos.x < .79 and pos.y > .045 and pos.y < .716, "caption/portrait overlap %s %s" % [tag, pos])
	if handler._beat.get("gesture") != "offer":
		var sk: Skeleton3D = cast.gait._sk
		var pose := sk.global_transform * sk.get_bone_global_pose(cast.gait._head)
		var look := pose.basis.z.normalized().dot(pose.origin.direction_to(aim))
		check(look > .72, "head turned away from page " + tag)
	print("PALM ", tag, " face cosine ", facing, " spans ", width, " x ", depth)


func still(slug: String):
	if mode:
		return
	var only := OS.get_environment("EBONY_SAMPLE")
	if only != "" and not slug in only.split(","):
		return
	for i in 4:
		viewport.render_target_update_mode = SubViewport.UPDATE_ONCE
		await RenderingServer.frame_post_draw
		OS.delay_msec(27)
	var image := viewport.get_texture().get_image()
	check(image.save_jpg(output.path_join(slug + ".jpg"), .94) == OK, "save " + slug)
	print("PHOTO ", slug)


func _projected(file: String) -> void:
	var all: Array = JSON.parse_string(FileAccess.get_file_as_string(file))
	var n := 0
	var tally := {}
	var sample := OS.get_environment("EBONY_SAMPLE").split(",", false)
	for index in all.size():
		var f: Dictionary = all[index]
		if not handler.active:
			handler.enter(f)
		else:
			handler.update_frame(f)
		handler.set_ui_mode("film")
		var lines: Array = f.chronicle.beats
		var actors := ["detective"]
		for beat in lines:
			if beat.speaker in f.actors and beat.speaker != "host" and beat.speaker not in actors:
				actors.append(beat.speaker)
		for line in lines.size():
			var tag := "%03d-%02d" % [index,line]
			var b: Dictionary = lines[line].duplicate()
			b.duration = maxf(3., 1. + float(b.text.length()) / 4.6)
			b.participants = actors
			handler.play_beat(b)
			var selected := tag in sample
			for i in (16 if selected else 3):
				handler.tick(.075)
			var kind: String = handler.lens._shot
			tally[kind] = tally.get(kind, 0) + 1
			var camera := handler.camera
			check(camera.global_transform.is_finite(), "invalid lens " + tag)
			check(camera.fov >= 1. and camera.fov < 145., "bad lens angle " + tag)
			for id in handler.block.tracks:
				var actor: Node3D = cast.nodes[id]
				check(actor.global_transform.is_finite(), "invalid actor " + id + " " + tag)
				check(id in f.actors or id == "detective" or id == "merchant" and f.merchant_dead, "extra actor " + tag)
				if actor.visible == false:
					check(id in handler.lens._trim, "missing actor " + tag)
					check(id != b.speaker or kind == "owner", "missing speaker " + tag)
			if handler.lens.hand_insert:
				_check_hand(tag)
			elif b.speaker in actors and not kind in ["insert","detail","exterior","approach","owner","depart"]:
				var eye := handler.block.eyes(b.speaker)
				var pos := camera.unproject_position(eye) / Vector2(viewport.size)
				if camera.is_position_behind(eye) or pos.x < .085 or pos.x > .915 or pos.y < .125 or pos.y > .694:
					print("FRAMING ", tag, " ", f.room, " ", b.speaker, " ", kind, " ", pos)
			if selected:
				await still(tag)
			n += 1
		handler.play_beat({})
	print("SAMPLED ", n, " beats in ", all.size(), " public frames ", tally)
