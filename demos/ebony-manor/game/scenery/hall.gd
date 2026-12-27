extends Node3D

const Props := preload("res://manor/props.gd")
const Clockwork = preload("res://manor/clockwork.gd")
const FIRE := preload("res://scenery/embers.gdshader")
const SILK := preload("res://scenery/pleats.gdshader")
const SALON := "res://art/salon/"
const FURNISHINGS := "res://scenery/"

var _north := Node3D.new()
var _west := Node3D.new()
var _east := Node3D.new()
var _firelight: OmniLight3D
var _lamps: Array[OmniLight3D] = []
var _shade: ShaderMaterial
var _clock: Clockwork
var _flames: Array[ShaderMaterial] = []
var _last_seconds := -INF
var _is_powered := false


func setup() -> void:
	if _north.get_parent() != null:
		return
	_north.name = "NorthWindow"
	_west.name = "MusicLibrary"
	_east.name = "ReadingCorner"
	add_child(_north)
	add_child(_west)
	add_child(_east)

	# The keyboard faces the south aisle. Keep the path behind the pianist clear.
	var piano := Props.open(FURNISHINGS + "concert.glb")
	add_child(piano)
	piano.position = Vector3(-3.76, 0.012, 3.59)
	piano.rotation_degrees.y = 28
	_finish_piano(piano)
	var furniture := Props.open(FURNISHINGS + "salotto.glb")
	add_child(furniture)
	_install_lamps(furniture)
	Props.place(self, SALON + "antique_ceramic_vase_01.glb", Vector3(-5.206, 0.715, 1.652), 0.413, 26)
	Props.place(self, SALON + "sofa.glb", Vector3(-3.788, 0.014, -4.55), 0.851, 11)
	Props.place(self, SALON + "armchair.glb", Vector3(5.388, 0, 3.541), 0.878, -59)

	_north.add_child(Props.open(FURNISHINGS + "drapes.glb"))
	var clock := Props.place(_north, SALON + "vintage_grandfather_clock_01.glb", Vector3(-1.925, 0, -5.41), 2.135, 6)
	_tone_clock(clock)
	_clock = Clockwork.new(clock)
	var library := Props.open(FURNISHINGS + "folios.glb")
	_west.add_child(library)
	library.position = Vector3(-6.038, 0, 3.615)
	library.rotation_degrees.y = 90
	Props.place(_west, SALON + "marble_bust_01.glb", Vector3(-6.006, 0.891, 3.615), 0.655, 73)
	var mirror := Props.open(FURNISHINGS + "pier_glass.glb")
	_east.add_child(mirror)
	mirror.position = Vector3(6.344, 2.496, 3.642)
	mirror.rotation_degrees.y = -90
	_install_hearth()
	update_view([0, 1, 2, 3], true)


func _light(parent: Node3D, at: Vector3, color: Color, radius: float, power: float) -> OmniLight3D:
	var light := OmniLight3D.new()
	parent.add_child(light)
	light.position = at
	light.light_color = color
	light.omni_range = radius
	light.light_energy = power
	light.light_size = 0.18
	light.light_specular = 0.048
	light.light_volumetric_fog_energy = 0.068
	return light


func _finish_piano(piano: Node3D) -> void:
	# 琴身的虫胶漆和黑键分开处理，保留原木纹、谱纸及铜弦的反光。
	for node: MeshInstance3D in piano.find_children("*", "MeshInstance3D", true, false):
		for index in node.mesh.get_surface_count():
			var mat := node.get_active_material(index) as StandardMaterial3D
			if mat == null:
				continue
			match mat.resource_name:
				"Ebonised":
					mat.albedo_color = Color("322730")
					mat.roughness = 0.27
					mat.clearcoat_enabled = true
					mat.clearcoat = 0.82
					mat.clearcoat_roughness = 0.17
				"Parcel gilt":
					mat.metallic = 0.58
					mat.roughness = 0.32
				"Cordovan":
					mat.albedo_color = Color("762834")
					mat.roughness = 0.43


func _tone_clock(clock: Node3D) -> void:
	# The ornamental glass sits under the north sconce. Keep the dial legible
	# through its reflected pool of light at the opening camera angle.
	for node: MeshInstance3D in clock.find_children("*", "MeshInstance3D", true, false):
		for index in node.mesh.get_surface_count():
			var mat := node.get_active_material(index) as StandardMaterial3D
			if mat == null:
				continue
			if mat.resource_name.ends_with("_glass"):
				mat.metallic = 0.0
				mat.metallic_specular = 0.07
				mat.roughness_texture = null
				mat.roughness = 0.36
				mat.albedo_color = Color(0.91, 0.95, 1.0, 0.24)
			else:
				mat.metallic = 0.38
				mat.metallic_specular = 0.16


func _install_lamps(furniture: Node3D) -> void:
	for node: MeshInstance3D in furniture.find_children("*", "MeshInstance3D", true, false):
		for index in node.mesh.get_surface_count():
			var mat := node.get_active_material(index) as StandardMaterial3D
			if mat != null and mat.resource_name == "Silk":
				_shade = ShaderMaterial.new()
				_shade.shader = SILK
				node.set_surface_override_material(index, _shade)
	for p in [Vector3(-2.103, 1.19, -4.127), Vector3(5.49, 1.176, 2.168)]:
		_lamps.append(_light(self, p, Color("ffce91"), 2.48, 0.175))


func _install_hearth() -> void:
	var hearth := Props.open(SALON + "hearth.glb")
	_west.add_child(hearth)
	hearth.position = Vector3(-6.241, 0, -2.93)
	hearth.rotation_degrees.y = 90
	for node: MeshInstance3D in hearth.find_children("*", "MeshInstance3D", true, false):
		for index in node.mesh.get_surface_count():
			var mat := node.get_active_material(index) as StandardMaterial3D
			if mat == null:
				continue
			match mat.resource_name.get_slice(" · ", 1):
				"flame": mat.emission_energy_multiplier = 1.62
				"crack": mat.emission_energy_multiplier = 0.86
				"metal", "gold", "bronze": mat.roughness = maxf(0.38, mat.roughness)
	Props.place(_west, SALON + "fancy_picture_frame_01.glb", Vector3(-6.279, 1.976, -2.93), 1.468, 90)
	for i in 3:
		var flame := MeshInstance3D.new()
		var quad := QuadMesh.new()
		var mat := ShaderMaterial.new()
		mat.shader = FIRE
		mat.set_shader_parameter("phase", i * 3.83)
		mat.set_shader_parameter("intensity", 0.55 - 0.108 * i)
		_flames.append(mat)
		quad.size = Vector2(1.083 - i * 0.062, 0.772 - i * 0.097)
		quad.material = mat
		flame.mesh = quad
		hearth.add_child(flame)
		flame.position = Vector3(0, 0.223 + quad.size.y * 0.5, 0.132 + i * 0.106)
		flame.rotation_degrees.y = (i - 1) * 5
		flame.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_firelight = _light(hearth, Vector3(0, 0.548, 0.666), Color("ff9049"), 3.59, 0.41)


func update_view(
	sides: Array, powered: bool, seconds: float = 0., local_lights: bool = true, elapsed: float = 0.
) -> void:
	_clock.set_elapsed(elapsed)
	_north.visible = 0 in sides
	_east.visible = 1 in sides
	_west.visible = 3 in sides
	# Overview keeps the visible practicals but does not add local lights to
	# the estate lighting pool. The fire is independent of electrical power.
	_firelight.visible = local_lights and _west.visible
	for lamp in _lamps:
		lamp.visible = powered and local_lights
	if _is_powered != powered:
		_is_powered = powered
		if _shade != null:
			_shade.set_shader_parameter("powered", powered)
	if _last_seconds == seconds:
		return
	_last_seconds = seconds
	for flame in _flames:
		flame.set_shader_parameter("moment", seconds)
	var pulse := 0.058 * sin(seconds * 7.17) + 0.032 * sin(seconds * 11.23 + 1.1)
	_firelight.light_energy = 0.41 + pulse
