extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/mantel/check.gd
const Estate = preload("res://manor/estate.gd")
const Mantel = preload("res://cinema/episodes/mantel.gd")
const ScreenClock = preload("res://cinema/episodes/screen_clock.gd")
const Clockwork = preload("res://manor/clockwork.gd")
var failed := false


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String) -> void:
	if not ok:
		failed = true
		push_error(label)


# 从实际绘制的三角面读取指向，避免把网格中未引用的顶点算进去。
static func _read(hand: MeshInstance3D) -> float:
	var tip := Vector2.ZERO
	var arrays := hand.mesh.surface_get_arrays(0)
	var corners := {}
	for index in arrays[Mesh.ARRAY_INDEX]:
		corners[arrays[Mesh.ARRAY_VERTEX][index]] = true
	for point in corners:
		var offset: Vector3 = hand.transform * point - Mantel.HUB
		tip += Vector2(offset.x, offset.y)
	return fposmod(atan2(tip.x, tip.y) / TAU, 1.)


static func _indices(mesh: Mesh) -> PackedInt32Array:
	for i in mesh.get_surface_count():
		if mesh.surface_get_material(i).resource_name == "Mantel · agate":
			return mesh.surface_get_arrays(i)[Mesh.ARRAY_INDEX]
	return PackedInt32Array()


func _run() -> void:
	var story: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var stage := Estate.new()
	var mantel := Mantel.new()
	var screen := ScreenClock.new(mantel)
	root.add_child(stage)
	root.add_child(mantel)
	root.add_child(screen)
	stage.begin()
	for info in stage.record.assets:
		if info.id == "hall":
			stage.install(info)
	var originals := {}
	for item: MeshInstance3D in stage.find_children("*chimneypiece", "MeshInstance3D", true, false):
		originals[item] = item.mesh
	_check(originals.size() == 2, "大厅与会客室应各有一座壁炉钟")
	# 落地钟先设成与剧情无关的读数，确保退出时两座都能还原各自的起点。
	var floor_clocks := [stage.sections.hall._hall._clock, stage.salon._furniture._clock]
	var saved := []
	for clock: Clockwork in floor_clocks:
		clock.set_elapsed(1234. + saved.size() * 321.)
		saved.append([clock._last, clock._hour.transform, clock._minute.transform])
	# 第 245 镜地上的停钟是 00:36，发现现场时大厅的走钟已经到了 01:36。
	const SAMPLES := [
		[0, 7, 4], [5, 7, 5], [10, 7, 7], [15, 7, 30], [20, 7, 36],
		[27, 7, 36], [39, 7, 48], [40, 7, 5], [41, 7, 7], [42, 7, 48],
		[151, 7, 36], [173, 8, 6], [174, 8, 9], [212, 11, 36], [213, 11, 46],
		[232, 3, 46], [239, 1, 36], [245, 1, 36], [254, 9, 46], [342, 1, 36],
		[372, 7, 0], [381, 7, 4], [382, 7, 5], [383, 7, 7], [386, 7, 15],
		[391, 0, 36], [174, 8, 9], [20, 7, 36]
	]
	for sample in SAMPLES:
		var cut: Dictionary = story.cuts[sample[0]]
		screen.settle(stage, story.scenes[cut.scene], cut, sample[0], cut.start / 30.)
		var hour: float = sample[1] + sample[2] / 60.
		for clock: Clockwork in floor_clocks:
			var h := -clock._hour.rotation.z - Clockwork.HOUR_REST
			var m := -clock._minute.rotation.z - Clockwork.MINUTE_REST
			_check(absf(angle_difference(h, hour * TAU / 12.)) < .00001, "落地钟时针 %d" % sample[0])
			_check(absf(angle_difference(m, sample[2] * TAU / 60.)) < .00001, "落地钟分针 %d" % sample[0])
		_check(mantel._clocks.size() == 2, "未绑定两座壁炉钟")
		for clock in mantel._clocks:
			var label := "%s 镜头 %d" % [clock.model.get_path(), sample[0]]
			# GLTFDocument 量化了整块玛瑙的顶点，按表盘角度容许 0.1 度的误差。
			_check(absf(rad_to_deg(angle_difference(_read(clock.hour) * TAU, hour * TAU / 12.))) < .1, label + " 时针方向")
			_check(absf(rad_to_deg(angle_difference(_read(clock.minute) * TAU, sample[2] * TAU / 60.))) < .1, label + " 分针方向")
			var before := _indices(originals[clock.model])
			var after := _indices(clock.model.mesh)
			_check(before.size() - after.size() == 72, label + " 原指针仍在")
			after.append_array(_indices(clock.hour.mesh))
			after.append_array(_indices(clock.minute.mesh))
			before.sort()
			after.sort()
			_check(before == after, label + " 表面重复或遗漏")
		if sample[0] in [20, 342]:
			screen.restore()
			for i in floor_clocks.size():
				var clock: Clockwork = floor_clocks[i]
				_check(saved[i] == [clock._last, clock._hour.transform, clock._minute.transform], "退出未恢复落地钟")
			for item in originals:
				_check(item.mesh == originals[item] and item.get_child_count() == 0, "退出未归还原物")
	if not failed:
		print("MANTEL_OK 大厅与会客室四座钟，正放、插叙和回退共 %d 次，退出复原" % SAMPLES.size())
	quit(1 if failed else 0)
