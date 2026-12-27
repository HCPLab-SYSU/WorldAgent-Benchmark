extends RefCounted
## 艾琳的原左臂、手包和手套都缝在胸片上。只在交稿时把象牙手套、珍珠袖箍
## 重新绑到原有的 ElbowL，让右手继续拿包。所有替换件保留纹理查表用的顶点序号。
const Wardrobe = preload("res://actors/wardrobe.gd")
const Glove = preload("../keys/pianist.gd")
const GRIP := Vector3(.04, 1.107, .211)
const CUFF := Vector3(.0881, 1.1597, .1621)
const REACH := .338
var body: MeshInstance3D
var grip: Vector3
var _pieces := []
var _bind := Transform3D.IDENTITY


func _init(actor: Node3D):
	body = actor.find_child("Tailoring", true, false)
	var sk := body.get_node(body.skeleton) as Skeleton3D
	var elbow := sk.get_bone_global_rest(sk.find_bone("ElbowL")).origin
	grip = elbow + Vector3.DOWN * REACH
	# 将袖箍下缘置于掌根。举稿时四指在下、拇指在上，虎口夹住页眉。
	var rotation := Basis(Quaternion(CUFF.direction_to(GRIP), Vector3.DOWN))
	_bind = Transform3D(rotation, grip - rotation * GRIP)
	for part in actor.find_children("cuffs_l*", "MeshInstance3D", true, false) + [body]:
		_fit(part, sk)


func change(on: bool):
	for piece in _pieces:
		if is_instance_valid(piece[0]):
			piece[0].mesh = piece[2] if on else piece[1]


func _fit(part: MeshInstance3D, sk: Skeleton3D):
	var binds := {}
	for i in part.skin.get_bind_count():
		var bone := part.skin.get_bind_bone(i)
		var label: StringName = sk.get_bone_name(bone) if bone >= 0 else part.skin.get_bind_name(i)
		binds[label] = i
	var a := part.mesh.surface_get_arrays(0)
	var points: PackedVector3Array = a[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = a[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = a[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = a[Mesh.ARRAY_WEIGHTS]
	var uv: PackedVector2Array = a[Mesh.ARRAY_TEX_UV] if part == body else PackedVector2Array()
	for i in points.size():
		var p := points[i]
		if part == body:
			if p.x <= 0.:
				continue
			if uv[i].distance_to(Glove.GLOVE_UV) > .00001:
				# 旧袖下半段与腰线连成一体，收回侧缝。上部留在披肩之下。
				var seam := 1. - smoothstep(1.348, 1.484, p.y)
				var r := .136 + .027 * smoothstep(1.18, 1., p.y)
				points[i].x -= maxf(0., p.x - r) * seam
				points[i].z -= maxf(0., p.z - .121) * seam * smoothstep(.047, .096, p.x)
				continue
			# 放开约五厘米厚的手包，将拇指合到一张纸的厚度。
			var pinch := (1. - smoothstep(1.108, 1.147, p.y)) * (1. - smoothstep(.17, .19, p.z))
			p.z += .049 * pinch
		var bent := smoothstep(1.108, 1.16, p.y) if part == body else 1.
		var orient := Basis.IDENTITY.slerp(_bind.basis, bent)
		points[i] = grip + orient * (p - GRIP)
		normals[i] = orient * normals[i]
		bones[4 * i] = binds.ElbowL
		weights[4 * i] = 1.
		for j in range(1, 4):
			weights[4 * i + j] = 0.
	a[Mesh.ARRAY_VERTEX] = points
	a[Mesh.ARRAY_NORMAL] = normals
	a[Mesh.ARRAY_BONES] = bones
	a[Mesh.ARRAY_WEIGHTS] = weights
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	mesh.surface_set_material(0, part.mesh.surface_get_material(0))
	if part == body:
		_sleeve(mesh, sk, binds)
	_pieces.append([part, part.mesh, mesh])


static func _sleeve(mesh: ArrayMesh, sk: Skeleton3D, binds: Dictionary):
	var upper := sk.get_bone_global_rest(sk.find_bone("ArmL")).origin
	var elbow := sk.get_bone_global_rest(sk.find_bone("ElbowL")).origin
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	const STEPS := 32
	# 贴着原披肩起袖，袖山、肘弯与腕部各自收放，在珍珠袖箍下收口。
	for j in 49:
		var u := j / 48.
		var t := clampf((u - .09) / .47, 0., 1.)
		var center := upper.lerp(elbow, t)
		center.y += maxf(.09 - u, 0.) * .59 - maxf(u - .56, 0.) * .613
		var radius := lerpf(.061, .041, smoothstep(.16, .48, u))
		radius += .004 * sin(PI * smoothstep(.48, .8, u))
		radius -= .018 * smoothstep(.66, 1., u)
		radius *= sqrt(smoothstep(0., .112, u))
		var w := smoothstep(.478, .637, u)
		for k in STEPS:
			var angle := TAU * k / STEPS
			var normal := Vector3(cos(angle), 0., sin(angle))
			var fold := .023 * sin(7. * angle + 4. * u) + .017 * sin(57. * u - 3. * angle)
			st.set_bones(PackedInt32Array([binds.ArmL, binds.ElbowL, 0, 0]))
			st.set_weights(PackedFloat32Array([1. - w, w, 0., 0.]))
			st.set_color(Color.WHITE)
			st.set_normal(normal)
			st.add_vertex(center + radius * (1. + fold) * normal)
			if j > 0:
				var a := j * STEPS + k
				var b := j * STEPS + (k + 1) % STEPS
				for index in [a - STEPS, a, b, a - STEPS, b, b - STEPS]:
					st.add_index(index)
	var velvet := StandardMaterial3D.new()
	velvet.resource_name = "velvet"
	velvet.albedo_color = Color("641b30")
	var draw := MeshInstance3D.new()
	draw.mesh = st.commit()
	Wardrobe.bind(draw, 0, velvet, "pianist")
	st.set_material(draw.get_active_material(0))
	st.commit(mesh)
	draw.free()
