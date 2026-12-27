extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/dynamo/check.gd
const Estate = preload("res://manor/estate.gd")
const Timeline = preload("res://world/timeline.gd")
const Rig = preload("res://camera/lens.gd")
const Dynamo = preload("res://cinema/episodes/dynamo.gd")
const Belt = Dynamo.Belt
var stage := Estate.new()
var timeline := Timeline.new()
var film := Dynamo.new()
var rig: Rig
var story: Dictionary
var issues := {}
var wheel: Dictionary
var native: Transform3D
var block := TriangleMesh.new()
var spokes := TriangleMesh.new()


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String, value) -> void:
	if not ok and not issues.has(label):
		issues[label] = value


func _frame(index: int, f: int) -> Array:
	var cut: Dictionary = story.cuts[index]
	var scene: Dictionary = story.scenes[cut.scene]
	var t: float = (cut.start + f) / 30.
	var frame := timeline.at(cut.get("world_time", scene.time))
	frame.poses = {}
	film.conceal()
	_check(wheel.view.transform == native, "飞轮未还原", [index, f])
	_check(film.compose(rig, stage, scene, cut, index, t), "选镜", index)
	var view := rig.apply()
	view.inside = true
	view.ambience = t
	stage.reveal(rig.lens, frame, view)
	native = wheel.view.transform
	film.settle(stage)
	_check(stage.active == "generator" and frame.powered == (index < 151), "房间或供电", index)
	_check(film._shade != null and film._shade.is_visible_in_tree(), "检修灯", index)
	_check((wheel.view.transform * wheel.pivot).distance_to(wheel.pivot) < .00001, "轮心偏移", f)
	if index >= 154 or (index == 151 and f > 64):
		_check(native == wheel.view.transform and not film._bounce.visible, "静止角或残光", [index, f])
	if index == 151 or (index == 150 and f > 83):
		var bulb := _uv(Dynamo.BULB)
		_check(Rect2(.04, .04, .92, .92).has_point(bulb), "灯离开画幅", [index, f, bulb])
		_check(_clear(Dynamo.BULB), "检修灯被遮挡", [index, f])
		_check(Rect2(.3, .3, .42, .42).has_point(_uv(wheel.pivot)), "轮心出画", [index, f])
	if index == 154:
		var clasp := _uv(Belt.path(Belt.SEAM).origin)
		_check(Rect2(.12, .12, .76, .76).has_point(clasp), "皮带扣出画", [f, clasp])
		_check(_clear(Belt.path(Belt.SEAM) * Vector3(0., -.018, .054)), "皮带扣被遮挡", f)
	return [rig.lens.transform, wheel.view.transform, film._angle, film._shade.transform, film._bounce.light_energy]


func _clear(p: Vector3) -> bool:
	var eye := rig.lens.global_position
	var inv: Transform3D = wheel.view.transform.affine_inverse()
	return not block.intersect_segment(eye, p) and not spokes.intersect_segment(inv * eye, inv * p)


func _uv(point: Vector3) -> Vector2:
	var uv := rig.lens.unproject_position(point) / Vector2(1600., 900.)
	uv.y = (uv.y - .5) * 2.18 * 9. / 16. + .5
	return uv


func _run() -> void:
	story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1600, 900)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(film)
	stage.begin(timeline.event_time("lights_off"))
	for info in stage.record.assets:
		if info.id == "generator":
			stage.install(info)
	rig = Rig.new(viewport, stage)
	await process_frame
	wheel = stage.sections.generator._wheel
	native = wheel.view.transform
	spokes.create_from_faces(wheel.view.mesh.get_faces())
	for part in stage.sections.generator.parts:
		if part.kind == "objects" and part.lights.is_empty():
			block.create_from_faces(part.view.mesh.get_faces())
	for i in 1000:
		var s := Belt.LENGTH * i * .001
		var delta := Belt.path(s).origin.distance_to(Belt.path(s + .01).origin)
		_check(absf(delta - .01) < .00001, "带速不连续", s)
	var samples := {}
	var prior := []
	var speed := Dynamo.SPEED
	for index in [94, 95, 143, 150, 151, 154, 155]:
		for f in int(story.cuts[index].duration):
			var at := _frame(index, f)
			samples[Vector2i(index, f)] = at
			if index == 151:
				var rate: float = 30. * (at[2] - prior[2])
				_check(rate <= speed + .0001 and rate >= 0., "转速", [f, rate])
				_check(at[0].origin.distance_to(prior[0].origin) < .02, "机位断开", f)
				if f == 30:
					_check(rate > 1.8 and not film._bounce.visible, "余转不足", rate)
				speed = rate
			prior = at
	var keys := samples.keys()
	_check(samples[Vector2i(150, 100)][4] < .45 and samples[Vector2i(150, 107)][4] > 1.5 and
		samples[Vector2i(151, 6)][4] == 0., "灯丝明灭", null)
	keys.reverse()
	for key in keys:
		_check(_frame(key.x, key.y) == samples[key], "倒放不一致", key)
	film.conceal()
	_check(not film.visible and film._shade.material_override == null and
		film._shade.transform == Transform3D.IDENTITY and wheel.view.transform == native, "残留", null)
	_check(not film.compose(rig, stage, {}, story.cuts[223], 223, 0.), "侵入回忆", 223)
	print("机房双向各 ", samples.size(), " 帧，停稳角速 ", speed, "，异常 ", issues)
	quit(int(not issues.is_empty()))
