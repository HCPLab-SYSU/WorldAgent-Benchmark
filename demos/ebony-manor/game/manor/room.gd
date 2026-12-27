extends Node3D
## A room is replaceable independently. Rendered in world metres from the manifest.
const Props = preload("res://manor/props.gd")
const Stream = preload("res://manor/stream.gd")
const MusicHall = preload("res://scenery/hall.gd")
var id: String
var parts: Array
var lamps: Array
var props: Dictionary
var _lamps_to_dim = []
var _hall: Node3D
var _wheel: Dictionary
var _power := -1
var _cutaway := -1


func install(block: Dictionary, materials: RefCounted, trees: Array, exterior_only := false, compact := false):
	id = block.id
	name = id
	var bundle = Stream.build(block, materials, trees)
	add_child(bundle.root)
	parts = bundle.parts
	lamps = bundle.lamps
	for p in parts:
		if p.kind == "prop":
			_commission(p)
		if p.kind == "fan":
			_wheel = p
	if not exterior_only:
		furnish_hall(compact)


func furnish_hall(compact := false):
	if id == "hall" and not _hall:
		_hall = MusicHall.new()
		add_child(_hall)
		_hall.setup()
		if compact:
			Props.trim_atlases(_hall)
		_power = -1


func _commission(p: Dictionary):
	var file := "res://art/commissions/" + String(p.slug) + ".glb"
	if not FileAccess.file_exists(file):
		return
	var model := Props.open(file)
	if model.find_children("*", "MeshInstance3D", true, false).is_empty():
		model.free()
		return
	model.position = p.pivot
	model.rotation.y = p.angle
	add_child(model)
	props[p.slug] = model
	p.view.queue_free()
	p.view = model
	if p.slug == "01-bureau":
		for lamp in lamps:
			if lamp.view == model or not is_instance_valid(lamp.view):
				continue
			if lamp.view.is_queued_for_deletion():
				lamp.view = model
				lamp.point = model.to_global(Vector3(-.735, 1.43, -.137))
				lamp.radius = 3.38
				lamp.kind = "banker"
		for node: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
			for i in node.mesh.get_surface_count():
				var m = node.get_active_material(i)
				if m is StandardMaterial3D and "electric_shade" in m.resource_name:
					_lamps_to_dim.append(m)
	for l in lamps:
		if l.view.is_queued_for_deletion():
			l.view = model


func expose(
	sides: Array, roof: bool, high: bool, above: bool, powered: bool,
	t: float, local_lights := true, elapsed: float = 0.
):
	# The room mask changes only when the camera crosses a cut plane. Clocks,
	# fire and the generator still sample their own time on every call.
	var mask := (int(roof) << 4) | (int(high) << 5) | (int(above) << 6)
	for side in sides:
		mask |= 1 << int(side)
	if mask != _cutaway:
		_show_parts(sides, roof, high, above)
		_cutaway = mask
	if _hall:
		_hall.update_view(sides, powered, t, local_lights, elapsed)
	if _wheel:
		var rot = Basis(Vector3.BACK, fmod(t * 4.2, TAU))
		_wheel.view.transform = Transform3D(rot, _wheel.pivot - rot * _wheel.pivot)
	if int(powered) != _power:
		_power = int(powered)
		for m in _lamps_to_dim:
			m.emission_enabled = powered
			if powered:
				m.emission = Color(.026, .36, .144)
				m.emission_energy_multiplier = .89


func _show_parts(sides: Array, roof: bool, high: bool, above: bool):
	for p in parts:
		var active := true
		match p.kind:
			"shell", "roof":
				active = roof
			"wall", "door":
				active = int(p.side) in sides
			"high":
				active = above if id == "salon" and p.side == 3 else high or (p.side == 1 and roof)
		if id == "shed" and roof and not high:
			active = p.kind in ["roof", "shell", "floor", "door"]
		if p.view.visible != active:
			p.view.visible = active
