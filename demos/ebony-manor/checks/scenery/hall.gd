# Invoke with --headless --path game --script ../checks/scenery/hall.gd
extends SceneTree

const Timeline := preload("res://world/timeline.gd")
const RESOLUTION := 16.0
const Hall := preload("res://scenery/hall.gd")


func _initialize() -> void:
	call_deferred("_inspect")


func _check_clock(hall) -> bool:
	# 固定灯火时间，仅改案件秒数，覆盖午夜、倒放和整半日后两针复位。
	var start := []
	for t in [0., 8100., 15840., 43200., 138234., 0.]:
		hall.update_view([0], t != 8100., 1.25, false, t)
		var short: Basis = hall._clock._hour.basis
		var long: Basis = hall._clock._minute.basis
		if not start:
			start = [short, long]
		var hour_angle := -TAU * fposmod(t / 3600., 12.) / 12.
		var minute_angle := -TAU * fposmod(t / 60., 60.) / 60.
		if not short.is_equal_approx(Basis(Vector3.BACK, hour_angle) * start[0]):
			return false
		if not long.is_equal_approx(Basis(Vector3.BACK, minute_angle) * start[1]):
			return false
	print("Clock advances and rewinds independently of power and ambient animation")
	return true


func _inspect() -> void:
	var hall := Hall.new()
	root.add_child(hall)
	hall.setup()
	hall.setup()
	var occupied := {}
	var triangles := 0
	for model: MeshInstance3D in hall.find_children("*", "MeshInstance3D", true, false):
		for i in model.mesh.get_surface_count():
			var geom := model.mesh.surface_get_arrays(i)
			var count: int = geom[Mesh.ARRAY_INDEX].size()
			_occupancy(occupied, model.global_transform, geom[Mesh.ARRAY_VERTEX], geom[Mesh.ARRAY_INDEX])
			triangles += int(count / 3.0)
	print("Hall furnishings: ", triangles, " triangles")
	var ok := _check_walkways(occupied) and triangles <= 500000 and triangles > 0
	ok = ok and hall._shade != null and hall._lamps.size() == 2
	hall.update_view([0, 1], false)
	ok = ok and not hall._west.visible and hall._north.visible and hall._east.visible
	ok = ok and not hall._lamps[0].visible and not hall._firelight.is_visible_in_tree()
	hall.update_view([2, 3], true)
	ok = ok and not hall._north.visible and hall._west.visible and not hall._east.visible
	ok = ok and hall._lamps[1].visible and hall._firelight.is_visible_in_tree()
	hall.update_view([3], false)
	ok = ok and hall._firelight.is_visible_in_tree() and not hall._lamps[1].visible
	ok = ok and _check_replay(hall) and _check_clock(hall)
	if not ok:
		push_error("Check Hall cutaways, fire, lamp shades or geometry")
	hall.free()
	quit(0 if ok else 1)



# Mark the projected extent of every triangle in the standing volume. The rug
# and tassels below 5 cm are walkable. Rounding outwards is conservative.
func _occupancy(occupied: Dictionary, xf: Transform3D, vertices: PackedVector3Array, indices: PackedInt32Array) -> void:
	var world := xf * vertices
	for i in range(0, indices.size(), 3):
		var a := world[indices[i]]
		var b := world[indices[i + 1]]
		var c := world[indices[i + 2]]
		var lo := a.min(b).min(c)
		var hi := a.max(b).max(c)
		if hi.y <= 0.05 or lo.y > 2.1:
			continue
		for x in range(floori(lo.x * RESOLUTION), floori(hi.x * RESOLUTION) + 1):
			for z in range(floori(lo.z * RESOLUTION), floori(hi.z * RESOLUTION) + 1):
				occupied[Vector2i(x, z)] = true


func _check_walkways(occupied: Dictionary) -> bool:
	var timeline := Timeline.new()
	var samples := {}
	for who in timeline.order:
		var home: Dictionary = timeline.at(0).poses[who]
		samples[Vector2(home.x, home.z)] = who
		for track in timeline.tracks[who]:
			if track[2] != "c3_1" and track[3] != "c3_1":
				continue
			for i in 129:
				var pos: Dictionary = timeline.at(lerpf(track[0], track[1], i / 128.0)).poses[who]
				samples[Vector2(pos.x, pos.z)] = who
	for point: Vector2 in samples:
		if absf(point.x) > 6.5 or absf(point.y) > 6:
			continue
		var center := Vector2i((point * RESOLUTION).floor())
		# +/- 7 cells leaves at least 43 cm either side of the centre line.
		for x in range(-7, 8):
			for z in range(-7, 8):
				if occupied.has(center + Vector2i(x, z)):
					push_error("Check %s at %s" % [samples[point], point])
					return false
	print("Hall route clearance passed")
	return true


func _sample(hall: Hall, seconds: float) -> Array:
	hall.update_view([0, 3], true, seconds)
	var state := [hall._firelight.light_energy, hall._shade.get_shader_parameter("powered")]
	for layer in hall._flames:
		state.append(layer.get_shader_parameter("moment"))
	return state


func _check_replay(hall: Hall) -> bool:
	if hall._flames.size() != 3 or "TIME" in hall.FIRE.code or "TIME" in hall.SILK.code:
		return false
	var t := 43.125
	var snapshot := _sample(hall, t)
	if snapshot.slice(1) != [true, t, t, t]:
		return false
	for i in 12:
		if _sample(hall, t) != snapshot:
			return false
	var later := _sample(hall, 80.0)
	if later[0] == snapshot[0] or _sample(hall, t) != snapshot:
		return false
	hall.update_view([1], false, 0.0, false)
	hall.update_view([0, 3], true, t, false)
	if hall._firelight.visible or hall._lamps[0].visible or hall._lamps[1].visible:
		return false
	if not hall._shade.get_shader_parameter("powered") or _sample(hall, t) != snapshot:
		return false
	if not hall._firelight.visible or not hall._lamps[0].visible:
		return false
	hall.update_view([0, 3], false, t)
	if hall._firelight.light_energy != snapshot[0] or hall._shade.get_shader_parameter("powered"):
		return false
	if _sample(hall, 80.0) != later:
		return false
	print("Pause, seek, reverse and overview lighting passed")
	return true
