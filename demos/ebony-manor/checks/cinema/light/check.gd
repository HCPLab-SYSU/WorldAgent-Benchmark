extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/light/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const StageLight = preload("res://cinema/stage_light.gd")
const Timeline = preload("res://world/timeline.gd")
var errors := {}
var film: Dictionary
var cast := Cast.new()
var light := StageLight.new()
var photo := Photography.new()
var tray: MeshInstance3D
var plated: Material
var original: Material
var lapel: MeshInstance3D
var trim: Material
var jacket: MeshInstance3D
var cloth: Material
var face: MeshInstance3D
var count := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, message: String) -> void:
	if not ok:
		errors[message] = true


func _sample(n: int, u: float, power: bool) -> Array:
	var cut: Dictionary = film.cuts[n]
	var scene: Dictionary = film.scenes[cut.scene]
	var people: bool = not (cut.shot.begins_with("prop:") or cut.shot.begins_with("view:"))
	var inside: bool = people and scene.place not in ["court", "gate"]
	cast.visible = people
	if people:
		var d: float = cut.duration / 30.
		photo._people(cast, scene, cut, n, cut.start / 30. + d * u, d * u, d, u)
		photo.rig.apply()
		light.update(photo.rig.lens, scene, cast, {"powered":power})
	else:
		light.conceal()
	count += 1
	var snapshot := []
	for lamp in light.get_children():
		if lamp.visible:
			_check(lamp.light_cull_mask == 128 and lamp.light_volumetric_fog_energy == 0.
				and lamp.light_indirect_energy == 0. and not lamp.shadow_enabled, "光照范围")
			_check(lamp.global_transform.is_finite() and lamp.light_energy > 0., "灯位与亮度")
			snapshot.append([lamp.global_transform, lamp.light_energy, lamp.light_color])
	_check(inside == (not snapshot.is_empty()), "内外景与插入镜头切换 " + cut.id)
	var covered: bool = inside and cast.nodes.butler.visible
	_check(tray.get_layer_mask_value(8) != covered and tray.get_layer_mask_value(1), "银盘图层")
	_check(tray.get_active_material(0) != original if covered else tray.get_surface_override_material(0) == plated,
		"银盘临时表面")
	var dressed: bool = inside and cast.nodes.writer.visible
	_check(lapel.get_layer_mask_value(8) != dressed, "室内驳头反光")
	_check(lapel.get_layer_mask_value(1) and jacket.get_layer_mask_value(1) and face.get_layer_mask_value(8),
		"作家衣饰可见且面部仍有补光")
	_check(lapel.mesh.surface_get_material(0) == trim and jacket.get_active_material(0) == cloth,
		"共享贴边和原有夹克面料")
	_check(lapel.get_active_material(0) == (light._lapel if dressed else trim), "贴边随镜头还原")
	return snapshot


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(cast)
	viewport.add_child(light)
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var timeline := Timeline.new()
	cast.cues(timeline.events)
	for id in timeline.order:
		cast.add_actor(id)
	tray = cast.nodes.butler.find_child("Tray_Nickel", true, false)
	lapel = cast.nodes.writer.find_child("Adornments", true, false)
	trim = lapel.get_active_material(0)
	jacket = cast.nodes.writer.find_child("Tailoring", true, false)
	cloth = jacket.get_active_material(0)
	face = cast.nodes.writer.find_child("Portrait", true, false)
	plated = tray.get_surface_override_material(0)
	original = tray.get_active_material(0)
	var rough: float = original.roughness
	photo.rig = Photography.Operator.new(viewport, null)
	photo.acting = Photography.Acting.new(cast)
	var test := -1
	var confession := -1
	for n in film.cuts.size():
		var cut: Dictionary = film.cuts[n]
		var scene: Dictionary = film.scenes[cut.scene]
		_sample(n, .5, timeline.at(scene.time).powered)
		if cut.id == "01_047":
			test = n
		if cut.id == "08_009":
			confession = n
		if cut.action in ["shove", "strike"]:
			_sample(n, .87, false)
	if test < 0 or confession < 0:
		push_error("未找到马丁报信或科尔失言镜头")
		quit(1)
		return
	var warm := _sample(test, .5, true)
	var blackout := _sample(test, .5, false)
	# 01_047 报信时科尔也在壁炉旁，四盏灯应只改变光色和能量，不改变机位下的灯位。
	_check(cast.nodes.writer.visible and warm.size() == 4 and blackout.size() == 4, "报信四人补光")
	for i in mini(warm.size(), blackout.size()):
		_check(blackout[i][0] == warm[i][0] and blackout[i][1] > warm[i][1]
			and blackout[i][2] != warm[i][2], "停电人脸补光 %d" % i)
	_check(original.roughness == rough and tray.get_active_material(0).roughness > rough, "原件不变")
	light.conceal()
	light.conceal()
	_check(tray.get_layer_mask_value(8) and tray.get_surface_override_material(0) == plated, "重复退场")
	_check(_sample(test, .5, true) == warm, "返回同一镜头")
	_check(light.get_child_count() == 4, "复用灯具")
	_sample(confession, .74, false)
	_check(lapel.get_active_material(0) != trim and light._lapel.shader == StageLight.LAPEL,
		"大厅科尔失言时作家滚边")
	light.free()
	_check(lapel.get_layer_mask_value(8) and lapel.get_active_material(0) == trim, "作家服装退场")
	_check(tray.get_layer_mask_value(8) and tray.get_surface_override_material(0) == plated, "放映机退出")
	photo.acting.reset()
	viewport.free()
	print("放映补光检查 %d 帧，异常 %s" % [count, errors.keys()])
	quit(int(not errors.is_empty()))
