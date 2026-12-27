extends Node3D
## The same upper floor is used in observation and in the private rehearsal.
const Furnish = preload("res://manor/furnish.gd")
const Practicals = preload("res://manor/practicals.gd")
const Illumination = preload("res://manor/illumination.gd")
const Cabinetry = preload("res://scenery/salon_cabinetry.gd")
const OFFSET = Vector3(-13.999, 3.88, -1.72)
var light = Illumination.new()
var atmosphere = Practicals.new()
var sky: Sky
var _panorama: Texture2D
var _furniture = Furnish.new()
var _lamps = []
var _glass: ShaderMaterial
var _last_power := -1
var _window: Node3D
var _mask := -1
var _furnished := false
var compact_textures := false


func load_stage(env: Environment):
	prepare_light(env)
	furnish()


func prepare_light(env: Environment):
	position = OFFSET
	light.design(env, self)
	sky = env.sky
	# Save the interior reflection source. By the first visit the shared
	# environment may be showing a procedural exterior sky with no panorama.
	if sky and sky.sky_material is PanoramaSkyMaterial:
		_panorama = sky.sky_material.panorama
	if FileAccess.file_exists("res://snowglass/windows.gd"):
		_window = load("res://snowglass/windows.gd").new()
		add_child(_window)
		_window.setup(_panorama)


func furnish():
	if _furnished:
		return
	_furnished = true
	_furniture.install(self)
	if compact_textures:
		preload("res://manor/props.gd").trim_atlases(self)
	Cabinetry.new().fit(self, _furniture)
	var begin = get_child_count()
	atmosphere.dress(self, _panorama)
	for i in range(begin, get_child_count()):
		var piece = get_child(i)
		if piece.position.z < -3.11:
			_furniture.north.append(piece)
	if _window:
		get_node("WinterPane").hide()
	for item: MeshInstance3D in find_children("*", "MeshInstance3D", true, false):
		if not item.mesh:
			continue
		for i in item.mesh.get_surface_count():
			var material = item.get_active_material(i)
			if not material is StandardMaterial3D:
				continue
			if material.resource_name.contains("Lamp emerald"):
				_glass = Cabinetry.leaded_glass()
				item.set_surface_override_material(i, _glass)
			elif material.resource_name.contains("Shade"):
				_lamps.append([material, material.emission_energy_multiplier])


func tick(elapsed: float):
	_furniture.tick(elapsed)


func display(camera: Camera3D, seconds: float, powered: bool, day: float, storm: bool, sides: Array = [0, 3]):
	var enabled := int(0 in sides) + 2 * int(3 in sides)
	if _mask != enabled:
		_mask = enabled
		for item in _furniture.north:
			item.visible = 0 in sides
		for item in _furniture.west:
			item.visible = 3 in sides
		if _window:
			_window.visible = 3 in sides
	if _window:
		_window.update(camera, seconds, day, storm)
	for f in atmosphere.fires:
		f.set_shader_parameter("moment", seconds)
	for l in light.sources:
		var pos: Vector3 = l[2]
		var amount := 1.
		if pos.x < -4.4:
			amount = .22 + .89 * day
		elif pos.z < -3.1:
			amount = .97 + .036 * sin(seconds * 7.) + .03 * cos(seconds * 10.4)
		elif not powered:
			amount = 0.
		l[0].light_energy = l[1] * amount
	if _last_power == int(powered):
		return
	_last_power = int(powered)
	if _glass:
		_glass.set_shader_parameter("lit", float(powered))
	for item in _lamps:
		item[0].emission_energy_multiplier = item[1] if powered else 0.
	for lamp in atmosphere.lamps:
		lamp.visible = powered
