extends SceneTree

const Cast = preload("res://actors/cast.gd")
const Hands = preload("res://detective/stage/handwork.gd")


func _initialize():
	call_deferred("_run")


func _run():
	var cast = Cast.new()
	root.add_child(cast)
	cast.add_actor("detective")
	var props = Hands.new()
	root.add_child(props)
	props.setup(cast)
	var rig = cast.gait
	var sk: Skeleton3D = rig._sk
	var glove := PackedVector3Array()
	for model in sk.find_children("*", "MeshInstance3D", true, false):
		for surface in model.mesh.get_surface_count():
			var mat = model.mesh.surface_get_material(surface)
			if mat and "Chestnut gloves" in mat.resource_name:
				for v in model.mesh.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX]:
					if v.x > .25:
						glove.append(v)
	print("glove ",glove.size())
	if glove.is_empty():
		quit(1)
		return
	var worst := 0.
	for gesture in ["offer","read","write","watch","lamp"]:
		for frame in 41:
			var t := frame * .1
			rig.sample(.0, .0, t)
			var beat := {"speaker":"detective","gesture":gesture,"text":"怀表" if gesture=="watch" else "信"}
			props.sample(beat, {"lamp":"held" if gesture=="lamp" else ""}, t, t)
			var hand := sk.global_transform * sk.get_bone_global_pose(rig._l_forearm) * sk.get_bone_global_rest(rig._l_forearm).affine_inverse()
			var local: Transform3D = props._visible.global_transform.affine_inverse() * hand
			var gap := INF
			for v in glove:
				var pt := local * v
				if gesture == "lamp":
					var ring := Vector2(pt.x, pt.y - .321).length() - .036
					gap = minf(gap, Vector2(ring, pt.z).length() - .036 * .067)
				elif gesture == "watch":
					if Vector2(pt.x,pt.z).length() < .041:
						gap = minf(gap, -.0065 - pt.y)
				else:
					var size := Vector2(.217, .1395) if gesture == "write" else Vector2(.0895,.112)
					if absf(pt.x) <= size.x and absf(pt.z) <= size.y:
						gap = minf(gap, -pt.y)
			worst = maxf(worst, absf(gap) * props._visible.global_basis.y.length())
		print("GRIP ", gesture, " cumulative max mm ", worst * 1000.)
	quit(1 if worst > .001 else 0)
