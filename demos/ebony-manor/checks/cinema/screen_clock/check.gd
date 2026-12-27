extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/screen_clock/check.gd
const Estate = preload("res://manor/estate.gd")
const Timeline = preload("res://world/timeline.gd")
const Rig = preload("res://camera/lens.gd")
const ScreenClock = preload("res://cinema/episodes/screen_clock.gd")
const Mantel = ScreenClock.Mantel
var stage := Estate.new()
var timeline := Timeline.new()
var mantel := Mantel.new()
var film := ScreenClock.new(mantel)
var rig: Rig
var errors := {}
var min_height := 1.
var max_height := 0.
var tips := {}


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String, detail) -> void:
	if not ok and not errors.has(label):
		errors[label] = detail


# 读取落地钟真实网格最远点。时分针的本地零位不同。
func _tip(hand: MeshInstance3D) -> Vector3:
	if not tips.has(hand):
		var longest := Vector3.ZERO
		for point in hand.mesh.get_faces():
			if point.length_squared() > longest.length_squared():
				longest = point
		tips[hand] = longest
	return tips[hand]


func _angle(hand: MeshInstance3D) -> float:
	var delta := hand.basis * _tip(hand)
	return fposmod(rad_to_deg(atan2(delta.x, delta.y)), 360.)


func _check_time(index: int, hour: int, minute: int) -> void:
	for floor_clock in film._floor:
		var m := _angle(floor_clock._minute)
		var h := _angle(floor_clock._hour)
		_check(absf(m - minute * 6.) < .2, "分针", [index, m])
		_check(absf(h - (hour % 12) * 30. - minute * .5) < .2, "时针", [index, h])
	_check(mantel._clocks.size() == 2, "缺壁炉钟", index)
	for clock in mantel._clocks:
		var m: float = PI * .5 - Mantel.MINUTE - clock.minute.rotation.z
		var h: float = PI * .5 - Mantel.HOUR - clock.hour.rotation.z
		_check(absf(angle_difference(m, deg_to_rad(minute * 6.))) < .001, "壁炉分针", index)
		_check(absf(angle_difference(h, deg_to_rad(hour * 30. + minute * .5))) < .001, "壁炉时针", index)


# 时分针与钟面之间还有玻璃。只对不透明的布景和钟壳做视线检查。
func _sightline(hand: MeshInstance3D) -> void:
	var eye := rig.lens.global_position
	var center := hand.global_position
	var box := AABB(eye, Vector3.ZERO).expand(center).grow(.18)
	for node: MeshInstance3D in stage.sections.hall.find_children("*", "MeshInstance3D", true, false):
		if not node.is_visible_in_tree() or not node.mesh or node in [hand, film._floor[0]._hour]:
			continue
		if not box.intersects(node.global_transform * node.get_aabb()):
			continue
		for slot in node.mesh.get_surface_count():
			var material := node.get_active_material(slot)
			if material is StandardMaterial3D and material.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
				continue
			if node.mesh.surface_get_primitive_type(slot) != Mesh.PRIMITIVE_TRIANGLES:
				continue
			var geometry := TriangleMesh.new()
			var arrays := node.mesh.surface_get_arrays(slot)
			var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			if arrays[Mesh.ARRAY_INDEX] != null:
				var all_points := points
				points = PackedVector3Array()
				for index in arrays[Mesh.ARRAY_INDEX]:
					points.append(all_points[index])
			geometry.create_from_faces(points)
			var model := hand.get_parent() as Node3D
			for k in 60:
				var radial := Vector3.UP.rotated(Vector3.FORWARD, k * TAU / 60.)
				var mark := center + model.global_basis * (radial * .156)
				var hit = geometry.intersect_segment(node.to_local(eye), node.to_local(mark))
				_check(not hit, "遮挡", [node.name, slot, k])


func _frame(index: int, cut: Dictionary, f: int) -> Array:
	var t: float = (cut.start + f) / 30.
	var scene := {"time":0. if index == 5 else 720.}
	var frame := timeline.at(scene.time)
	frame.poses = {}
	_check(film.compose(rig, stage, scene, cut, index, t), "未取景", index)
	var view := rig.apply()
	view.inside = true
	view.ambience = t
	stage.reveal(rig.lens, frame, view)
	film.settle(stage, scene, cut, index, t)
	var hand := film._floor[0]._minute as MeshInstance3D
	_check(hand.is_visible_in_tree(), "落地钟隐藏", index)
	if index == 5 and f == 0 and rig.lens.get_viewport().get_visible_rect().size.x == 1600.:
		_sightline(hand)
	_check_time(index, 7, 5 if index == 5 else 7)
	var camera := rig.lens
	var hub := camera.unproject_position(hand.global_position)
	var size := camera.get_viewport().get_visible_rect().size
	var height := minf(size.y, size.x / 2.18)
	var edge := camera.unproject_position(hand.to_global(_tip(hand)))
	var dial := 2. * (edge - hub).length() / height
	min_height = minf(min_height, dial)
	max_height = maxf(max_height, dial)
	_check(hub.distance_to(size * .5) < 1., "镜心偏移", hub)
	_check(dial > .7 and dial < .85, "分针直径超出有效画幅", dial)
	var reading := rad_to_deg(atan2(edge.x - hub.x, hub.y - edge.y))
	_check(absf(reading - (30. if index == 5 else 42.)) < .2, "银幕读数", reading)
	return [camera.transform, camera.fov, hand.transform]


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1600, 900)
	root.add_child(viewport)
	viewport.add_child(stage)
	viewport.add_child(mantel)
	viewport.add_child(film)
	stage.begin(timeline.event_time("lights_off"))
	for info in stage.record.assets:
		if info.id == "hall":
			stage.install(info)
	rig = Rig.new(viewport, stage)
	await process_frame
	var native := {}
	for mesh: MeshInstance3D in stage.find_children("*chimneypiece", "MeshInstance3D", true, false):
		native[mesh] = mesh.mesh
	var hall: ScreenClock.Clockwork = stage.sections.hall._hall._clock
	var salon: ScreenClock.Clockwork = stage.salon._furniture._clock
	hall.set_elapsed(931.)
	salon.set_elapsed(3425.)
	var saved := [hall._minute.transform, hall._hour.transform, salon._minute.transform, salon._hour.transform]
	var story: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var frames := 0
	for size in [Vector2i(1600, 900), Vector2i(2560, 1440)]:
		viewport.size = size
		film.capture(stage)
		var samples := {}
		for index in [5, 41]:
			var cut: Dictionary = story.cuts[index]
			_check(cut.shot == "view:clock", "时间特写未装配", index)
			for f in int(cut.duration):
				samples[Vector2i(index, f)] = _frame(index, cut, f)
		var keys := samples.keys()
		keys.reverse()
		for key in keys:
			_check(_frame(key.x, story.cuts[key.x], key.y) == samples[key], "倒放不一致", key)
		frames += keys.size() * 2
		for sample in [
			[0, 7, 4], [4, 7, 4], [9, 7, 5], [10, 7, 7], [14, 7, 7],
			[15, 7, 30], [16, 7, 30], [17, 7, 36], [26, 7, 36], [27, 19, 36],
			[36, 19, 36], [37, 7, 48], [40, 7, 5], [42, 7, 48], [151, 7, 36],
			[174, 20, 9], [212, 11, 36], [213, 11, 46], [232, 15, 46], [234, 15, 46],
			# 厅钟仍在走。卧室倒地的小钟单独停在 00:36，由 discovery 检查。
			[239, 1, 36], [245, 1, 36], [253, 9, 36], [254, 9, 46], [263, 9, 54], [342, 13, 36],
			[372, 7, 0], [379, 7, 0], [380, 7, 4], [382, 7, 5], [383, 7, 7],
			[385, 7, 7], [386, 7, 15], [387, 15, 36], [391, 0, 36], [411, 17, 36]
		]:
			var index: int = sample[0]
			var cut: Dictionary = story.cuts[index]
			var scene: Dictionary = story.scenes[cut.scene]
			_check(not film.compose(rig, stage, scene, cut, index, 0.), "侵入其他镜头", index)
			film.settle(stage, scene, cut, index, 0.)
			_check_time(index, sample[1], sample[2])
		film.restore()
		_check(saved == [hall._minute.transform, hall._hour.transform, salon._minute.transform, salon._hour.transform], "落地钟复原", size)
		for mesh in native:
			_check(mesh.mesh == native[mesh] and mesh.get_child_count() == 0, "壁炉钟复原", mesh)
	print("SCREEN_CLOCK frames=", frames, " minute_diameter=", [min_height, max_height], " errors=", errors)
	quit(int(not errors.is_empty()))
