extends RefCounted
## 艾琳的双手与礼服共用胸骨。望门、挡琴时临时把右袖、手套和袖箍交回肩肘。
const Sleeve = preload("sleeve.gd")
const Crystal = preload("res://cinema/episodes/spill/crystal.gd")
const Workshop = preload("res://cinema/evidence/workshop.gd")
const GLOVE_UV := Vector2(.94757, .22415)
const SLEEVE := &"opening_sleeve"
const PURSE := &"opening_purse"
const GLASS := &"opening_glass"


static func _bind(part: MeshInstance3D, sk: Skeleton3D, trim: bool) -> ArrayMesh:
	var source := part.mesh
	var data := source.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var uv: PackedVector2Array = PackedVector2Array() if trim else data[Mesh.ARRAY_TEX_UV]
	var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
	var shoulder := -1
	var elbow := -1
	var chest := -1
	for j in part.skin.get_bind_count():
		var index := part.skin.get_bind_bone(j)
		var label: StringName = sk.get_bone_name(index) if index >= 0 else part.skin.get_bind_name(j)
		if label == &"ArmR":
			shoulder = j
		if label == &"ElbowR":
			elbow = j
		if label == &"Chest":
			chest = j
	assert(elbow >= 0 and chest >= 0 and shoulder >= 0)
	for i in points.size():
		var p := points[i]
		if not trim:
			if p.x > 0. or p.y > 1.506:
				continue
			if uv[i].distance_to(GLOVE_UV) > .00001:
				points[i] = Sleeve.gather(p)
				continue
		for j in 4:
			bones[4 * i + j] = elbow
			weights[4 * i + j] = 1. if j == 0 else 0.
	if not trim:
		var arm := Sleeve.new()
		sk.add_child(arm)
		arm.fit(part, shoulder, elbow)
		part.set_meta(&"opening_arm", arm)
	data[Mesh.ARRAY_VERTEX] = points
	data[Mesh.ARRAY_BONES] = bones
	data[Mesh.ARRAY_WEIGHTS] = weights
	var skin := ArrayMesh.new()
	skin.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
	skin.surface_set_material(0, source.surface_get_material(0))
	return skin


static func _sleeve(actor: Node3D, sk: Skeleton3D, amount: float, piano := false) -> void:
	if not actor.has_meta(SLEEVE):
		var changes := {}
		var parts := sk.find_children("cuffs_r*", "MeshInstance3D", true, false)
		parts.append(sk.find_child("Tailoring", true, false))
		for part: MeshInstance3D in parts:
			changes[part] = [part.mesh, _bind(part, sk, part.name != &"Tailoring"), part.get_surface_override_material(0)]
		actor.set_meta(SLEEVE, changes)
	_swap(actor, 1)
	var upper := Vector3(-.67, .19, .064)
	var lower := Vector3(-.481, -.32, .058)
	if piano:
		upper = Vector3(-.755, .104, .079)
		lower = Vector3(.894, -1.008, -.287)
	sk.set_bone_pose_rotation(sk.find_bone("ArmR"), Quaternion.from_euler(upper * amount))
	sk.set_bone_pose_rotation(sk.find_bone("ElbowR"), Quaternion.from_euler(lower * amount))


static func _swap(actor: Node3D, use: int) -> void:
	var changes: Dictionary = actor.get_meta(SLEEVE)
	for part: MeshInstance3D in changes:
		var meshes: Array = changes[part]
		if part.has_meta(&"opening_arm"):
			part.get_meta(&"opening_arm").visible = use == 1
		# 片尾交稿也会更换整件礼服。退场只收回片头自己的右袖，不覆盖正在用的左袖。
		if part.mesh == meshes[1 - use]:
			part.mesh = meshes[use]
			part.set_surface_override_material(0, meshes[2])


static func _restore_bag(actor: Node3D) -> void:
	if actor.has_meta(PURSE):
		var bag: Dictionary = actor.get_meta(PURSE)
		for part in bag:
			part.visible = bag[part]


static func reset(nodes: Array) -> void:
	for actor: Node3D in nodes:
		_restore_bag(actor)
		if actor.has_meta(SLEEVE):
			_swap(actor, 0)
		if actor.has_meta(GLASS):
			actor.get_meta(GLASS).hide()


static func _toast(actor: Node3D, sk: Skeleton3D, index: int, t: float, duration: float) -> void:
	if not actor.has_meta(GLASS):
		var glass := Node3D.new()
		glass.name = "Toast"
		var crystal := Crystal.new()
		crystal.build(Workshop.new(), glass)
		crystal.sample(0., .002, 0.)
		actor.add_child(glass)
		actor.set_meta(GLASS, glass)
	var glass: Node3D = actor.get_meta(GLASS)
	var raise := .0
	if index == 28:
		raise = smoothstep(.32, 1.28, t) * (1. - smoothstep(duration - 1.38, duration - .1, t))
	var lower := smoothstep(duration - 1.23, duration - .01, t) if index == 35 else .0
	var tremor := sin(35.1 * (t - duration)) * lower
	var elbow := sk.find_bone("ElbowL")
	var upper := Vector3(-.158 - .155 * raise, -.31, .081)
	var bend := Vector3(-1.19 - .46 * raise + .64 * lower + tremor * .012, -.08, .05)
	sk.set_bone_pose_rotation(sk.find_bone("ArmL"), Quaternion.from_euler(upper))
	sk.set_bone_pose_rotation(elbow, Quaternion.from_euler(bend))
	var hand := sk.global_transform * sk.get_bone_global_pose(elbow) * sk.get_bone_global_rest(elbow).affine_inverse()
	var stem: Vector3 = hand * Vector3(.223, .817, .143)
	var basis := Basis(Vector3.FORWARD, .031 + .026 * tremor)
	glass.global_transform = Transform3D(basis.scaled(Vector3.ONE * .10), stem - basis.y * .0616)
	glass.show()


static func play(cast, id: String, index: int, t: float, duration: float) -> void:
	if id == "detective":
		if index == 6:
			# 科尔停步后才抬左臂，接下一镜的火柴盒；右臂始终提箱。
			var rig: Skeleton3D = cast.gait._sk
			var offer := smoothstep(duration - .94, duration - .12, t)
			for pair in [["LSleeve", Vector3(-.31, -.23, .11)], ["LCuff", Vector3(-1.15, .08, .0)]]:
				var bone := rig.find_bone(pair[0])
				rig.set_bone_pose_rotation(bone, rig.get_bone_pose_rotation(bone).slerp(Quaternion.from_euler(pair[1]), offer))
		return
	var actor: Node3D = cast.nodes[id]
	var sk: Skeleton3D = cast.drivers[id]._sk
	if id == "host":
		_toast(actor, sk, index, t, duration)
	elif id == "pianist" and index == 0:
		if not actor.has_meta(PURSE):
			var bag := {}
			for part in sk.find_children("Bag_*", "MeshInstance3D", true, false):
				bag[part] = part.visible
			actor.set_meta(PURSE, bag)
		for part in actor.get_meta(PURSE):
			part.hide()
		var pause := smoothstep(3.06, 3.77, t) * (1. - smoothstep(4.12, 4.66, t))
		var chest := sk.find_bone("Chest")
		var incline := Quaternion(Vector3.RIGHT, .527 - .085 * pause)
		sk.set_bone_pose_rotation(chest, sk.get_bone_pose_rotation(chest) * incline)
		var neck := sk.find_bone("Neck")
		sk.set_bone_pose_rotation(neck, incline.inverse() * sk.get_bone_pose_rotation(neck))
		_sleeve(actor, sk, 1. - .052 * pause, true)
	elif id == "pianist" and index == 21:
		# 迟疑后闭眼一拍。只碰眼睑和视线，保留本帧两种配音各自的口型。
		var face = cast.faces.pianist
		var blink := smoothstep(2.694, 2.835, t) * (1. - smoothstep(3.035, 3.308, t))
		var lower := smoothstep(2.46, 2.747, t) * (1. - smoothstep(3.384, 3.782, t))
		face._mix[0] = maxf(face._mix[0], blink)
		face._mix[1] *= 1. - blink
		face._mix[2] = lerpf(face._mix[2], -.344, lower) * (1. - blink)
		face._commit()
	elif id == "pianist" and index in [8, 9]:
		_restore_bag(actor)
		var reach := smoothstep(.05, .55, t) if index == 8 else 1. - smoothstep(.13, 1.07, t)
		_sleeve(actor, sk, reach)
	elif id == "writer" and index in [8, 9, 38, 39]:
		# 听完劝才垂手。回忆先摊开原来拿火柴的那只手，停一拍才问时间。
		var lift := 1.
		if index == 9:
			lift = 1. - smoothstep(.11, .98, t)
		elif index == 38:
			lift = smoothstep(.23, 1.23, t)
		elif index == 39:
			lift = 1. - smoothstep(1.09, 2.16, t)
		var roll := .82 if index >= 38 else .07
		# 从当前呼吸、话音和手臂的基础姿态抬手，完全放下时交还该帧的原动作。
		for pair in [["ArmR", Vector3(-.31, .23, -.12)], ["ElbowR", Vector3(-1.23, roll, -.09)]]:
			var joint := sk.find_bone(pair[0])
			var base := sk.get_bone_pose_rotation(joint)
			sk.set_bone_pose_rotation(joint, base.slerp(Quaternion.from_euler(pair[1]), lift))
	elif id == "butler":
		# 延续门口的双手托盘姿势。
		sk.set_bone_pose_rotation(sk.find_bone("ArmL"), Quaternion.from_euler(Vector3(-.9672, .0238, -.4449)))
		sk.set_bone_pose_rotation(sk.find_bone("ElbowL"), Quaternion.from_euler(Vector3(-.535, -.835, -.658)))
