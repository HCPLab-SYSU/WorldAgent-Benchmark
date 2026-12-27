extends SceneTree
## Fit report only. Marker heights, excursions and phase alignment are read
## back from the Godot skeleton after IK, never used to steer game time.
const Gait = preload("res://gait.gd")


func _initialize():
	_run.call_deferred()


func _run():
	var state := GLTFState.new()
	var loader := GLTFDocument.new()
	if loader.append_from_file("res://detective_rig.glb", state) != OK:
		quit(1)
		return
	var actor := loader.generate_scene(state)
	root.add_child(actor)
	var gait := Gait.new(actor)
	var sk = actor.find_children("*", "Skeleton3D", true, false)[0] as Skeleton3D
	var channels: Dictionary = {}
	for n in 100:
		gait.sample(TAU * n / 100., 1., 0.)
		sk.force_update_all_bone_transforms()
		var points: Dictionary = {}
		for i in sk.get_bone_count():
			var key := sk.get_bone_name(i)
			var p := sk.get_bone_global_pose(i)
			var b := sk.get_bone_global_rest(i)
			points[key] = p.origin
			var bind := p * b.affine_inverse()
			match key:
				"RShoe":
					points["Heel"] = bind * Vector3(-.113, .016, -.049)
					points["Toe"] = bind * Vector3(-.193, .016, .242)
				"RCuff":
					points["RW"] = bind * Vector3(-.284, .907, .158)
				"LCuff":
					points["LW"] = bind * Vector3(.303, .926, -.014)
				"Case":
					points["Mass"] = bind * Vector3(-.291, .562, .183)
					points["Pitch"] = rad_to_deg(bind.basis.get_euler().x)
				"Head":
					points["Skull"] = bind * Vector3(0., 1.77, 0.)
		var hip: Vector3 = points.Pelvis
		var channels_now = {
			"pelvis travel": -hip.x,
			"pelvis lift": hip.y,
			"head travel": -points.Skull.x,
			"head lift": points.Skull.y,
			"heel lift": points.Heel.y,
			"toe lift": points.Toe.y,
			"R wrist": points.RW.z - hip.z,
			"L wrist": points.LW.z - hip.z,
			"case travel": points.Mass.z - hip.z,
			"case pitch": points.Pitch,
		}
		for key in channels_now:
			if not channels.has(key):
				channels[key] = []
			channels[key].append(channels_now[key])
	for name in channels:
		var row: Array = channels[name]
		var low: float = row.min()
		var high: float = row.max()
		var size: float = (high - low) * (1. if name == "case pitch" else Gait.MODEL_SCALE)
		print(name, ": excursion %.4f phase %d / %d" % [size, row.find(low), row.find(high)])
	quit()
