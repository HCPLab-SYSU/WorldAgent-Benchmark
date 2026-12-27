extends SceneTree
## 在真实演员的最终蒙皮网格上检查后领。中缝两边同点且同属 Chest，
## 则无论左右肩、颈部怎样独立转动，两侧都会应用同一变换。
const Cast = preload("res://actors/cast.gd")
const Collar = preload("res://actors/company/adorn_collar.gd")


func _initialize() -> void:
	_run.call_deferred()


func _seam(actor: Node3D, section: Array) -> bool:
	var trim := actor.find_child("Adornments", true, false) as MeshInstance3D
	if not trim or not trim.skin or not trim.mesh or trim.mesh.get_surface_count() != 1:
		return false
	var sk := trim.get_node(trim.skeleton) as Skeleton3D
	var chest := sk.find_bone("Chest")
	if chest < 0:
		return false
	var data := trim.mesh.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var joints: PackedInt32Array = data[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
	var inner := Vector3(section[0], section[1], section[2])
	var outer := Vector3(section[3], section[4], section[5])
	# 沿最终网格检查左右两侧各自的边端和中点。内插位置含三毫米的翻领起伏。
	for t in [0., .5, 1.]:
		var target := (inner.lerp(outer, t) + Vector3.UP * (3. * sin(PI * t))) * .001
		var count := 0
		for i in points.size():
			if points[i].distance_squared_to(target) > .00005 * .00005:
				continue
			var chest_weight := 0.
			for j in range(4 * i, 4 * i + 4):
				var joint := joints[j]
				if trim.skin.get_bind_bone(joint) == chest or trim.skin.get_bind_name(joint) == &"Chest":
					chest_weight += weights[j]
			if absf(chest_weight - 1.) > .0001:
				return false
			count += 1
		# 端点在每一侧的主裁片和折回的内衬各出现一次，中央仅在主裁片出现。
		if count < (2 if t == .5 else 4):
			return false
	return true


func _run() -> void:
	var cast := Cast.new()
	root.add_child(cast)
	var ok := true
	for id in Collar.SECTIONS:
		cast.add_actor(id)
		if not _seam(cast.nodes[id], Collar.SECTIONS[id].back()):
			push_error("后领中缝未合拢或未统一绑定胸骨 " + id)
			ok = false
	cast.free()
	quit(0 if ok else 1)
