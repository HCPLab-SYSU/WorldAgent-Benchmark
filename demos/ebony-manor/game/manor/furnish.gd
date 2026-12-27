extends RefCounted

const Props = preload("res://manor/props.gd")
var parent: Node3D
const PATH = "res://art/salon/"
var book := {}
var north: Array = []
var west: Array = []
const Clockwork = preload("res://manor/clockwork.gd")
var _clock: Clockwork


func install(node: Node3D) -> void:
	parent = node
	var hall = Props.open(PATH + "salon.glb")
	parent.add_child(hall)
	var furniture := Props.open(PATH + "furniture.glb")
	parent.add_child(furniture)
	for m in furniture.find_children("*", "MeshInstance3D", true, false):
		for j in m.mesh.get_surface_count():
			var finish := m.get_active_material(j) as StandardMaterial3D
			if finish and "Shade" in finish.resource_name:
				finish.emission_energy_multiplier = 1.08
				finish.albedo_color = Color("#dbb56e")
	# The back of the mantel is the origin of this freestanding asset.
	var fire = Props.open(PATH + "hearth.glb")
	parent.add_child(fire)
	north.append(fire)
	for group in [hall, furniture]:
		for obj in group.find_children("*", "MeshInstance3D", true, false):
			if String(obj.name).begins_with("NORTH_"):
				north.append(obj)
			if String(obj.name).begins_with("WEST_"):
				west.append(obj)
	fire.position = Vector3(0., 0., -3.82)
	north.append(mount("fancy_picture_frame_01", 0, 1.863, -3.78, 1.64, 0.))
	mount("sofa", -1.923, .021, -2.095, .825, 22.)
	mount("armchair", -3.505, .021, .126, .816, 82.)
	mount("gothic_coffee_table", -1.866, .021, -.476, .405, -6.)
	mount("chess_set", -1.772, .426, -.538, .084, 1.)
	var clock = mount("vintage_grandfather_clock_01", 4.838, 0., -2.421, 2.53, -24.)
	_clock = Clockwork.new(clock)
	# The source uses glTF transmission. Replace it with a faint reflection in Forward+.
	for part in clock.find_children("*", "MeshInstance3D", true, false):
		for i in part.mesh.get_surface_count():
			var original = part.get_active_material(i)
			if "glass" not in original.resource_name.to_lower():
				continue
			var glaze = StandardMaterial3D.new()
			glaze.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			glaze.albedo_color = Color(.48, .67, .82, .098)
			glaze.roughness = .17
			glaze.metallic = .28
			glaze.cull_mode = BaseMaterial3D.CULL_DISABLED
			part.set_surface_override_material(i, glaze)
	mount("ClassicConsole_01", -4.737, 0., -1.709, .877, 90)
	mount("antique_ceramic_vase_01", -4.701, .878, -1.275, .445, 42)
	mount("marble_bust_01", -4.723, .878, -2.005, .56, 88.)
	mount("potted_plant_02", 1.969, 0., -3.019, 1.176, -21.)
	mount("potted_plant_02", -4.623, 0., -3.04, 1.05, 78.)
	mount("vintage_suitcase", 3.487, 0., -2.723, .457, 21.)


func tick(elapsed: float):
	_clock.set_elapsed(elapsed)


func mount(asset: String, x: float, y: float, z: float, height: float, yaw: float) -> Node3D:
	var model: Node3D
	if not asset in book:
		model = Props.open(PATH + asset + ".glb")
		book[asset] = model
	else:
		model = book[asset].duplicate()
	var base := Node3D.new()
	base.position = Vector3(x, y, z)
	base.rotation.y = deg_to_rad(yaw)
	parent.add_child(base)
	base.add_child(model)
	var box := Props.bounds(model)
	if box.size.y > 0:
		var center := box.get_center()
		if asset == "butler":
			center += Vector3(.134, 0, -.197)
		var scale := height / box.size.y
		model.scale = Vector3.ONE * scale
		model.position = Vector3(-center.x, -box.position.y, -center.z) * scale

	return base
