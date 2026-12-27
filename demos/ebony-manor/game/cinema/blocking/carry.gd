extends RefCounted
## 放映用换装。两人的持物手与道具都缝在 Chest 上，原模型的空肘骨没有权重。
## 每位演员只生成一次替换裁片。立绘与之同步，离开放映后归还原始网格。
const Cut = preload("res://actors/company/adorn_cut.gd")
const Trim = preload("res://actors/company/adornments.gd")
const Care = preload("res://cinema/blocking/care.gd")
const CUPS := ["07_022", "07_023", "07_024", "07_025"]
var _costumes := {}
# 放映机随当前庄园销毁。只缓存两份裁好的网格，骨架姿势和托盘显隐仍按场次还原。
var _alternates := {}


func prepare(cast):
	for id in ["butler", "maid"]:
		if cast.nodes.has(id):
			var body := cast.nodes[id].find_child("Tailoring", true, false) as MeshInstance3D
			_alternate(body, body.get_node(body.skeleton), id)


# 大厅迎客、西廊第一次问话。第六天重新送来两只杯子，在特写时放下。
static func empty_handed(id: String, cut: Dictionary) -> bool:
	if id == "butler":
		return int(cut.scene) not in [0, 1, 3, 4] and cut.id not in CUPS
	if id == "maid":
		return int(cut.scene) != 6
	return false


func update(cast, scene: Dictionary, cut: Dictionary, seconds: float) -> void:
	for id in ["butler", "maid"]:
		if id not in scene.actors or not cast.nodes[id].visible:
			continue
		var service := not empty_handed(id, cut)
		if service and not _costumes.has(id):
			continue
		if not _costumes.has(id):
			_costumes[id] = _fit(cast.nodes[id], id)
		var suit: Dictionary = _costumes[id]
		_change(suit, not service)
		if not service:
			_pose(suit.rig, id, cut, seconds)
			if id == "maid":
				Care.hands(cast, cut, seconds)


func reset() -> void:
	for suit in _costumes.values():
		if is_instance_valid(suit.body):
			_change(suit, false)
	_costumes.clear()


static func _change(suit: Dictionary, empty: bool) -> void:
	if suit.empty == empty:
		return
	suit.empty = empty
	suit.body.mesh = suit.alternate if empty else suit.original
	for part in suit.tray:
		part.visible = not empty and suit.tray[part]
	for joint in suit.joints:
		if empty:
			suit.rotations[joint] = suit.rig.get_bone_pose_rotation(joint)
		else:
			suit.rig.set_bone_pose_rotation(joint, suit.rotations[joint])


static func _pose(rig: Skeleton3D, id: String, cut: Dictionary, seconds: float) -> void:
	var t: float = seconds - (cut.start + cut.lead) / 30.
	var release := smoothstep(.0, .4, (cut.start + cut.duration) / 30. - seconds)
	var beat := smoothstep(.0, .37, t) * (1. - smoothstep(.79, 1.86, t)) * release
	var breath := sin(seconds * 1.63)
	if id == "butler":
		# 右手垂在燕尾服外，左手原有的指点和邀请动作全部保留。
		var lift := .17 * beat if cut.speaker == id else 0.
		rig.set_bone_pose_rotation(rig.find_bone("ElbowR"), Quaternion(Vector3.RIGHT, -.16 - .018 * breath - lift))
		return
	var alarm: bool = cut.speaker == id and cut.action == "flinch"
	var jolt := smoothstep(.0, .17, t) * (1. - smoothstep(.49, 1.64, t)) * release if alarm else 0.
	for side in [-1., 1.]:
		var lead: bool = side > 0. and cut.speaker == id
		var reach := beat if lead and cut.action in ["point", "offer", "lean"] else 0.
		# 平时两手垂在裙边。受惊时两腕同时抬起，指认杯子时只伸左手。
		var bend := .32 + .018 * breath + .97 * jolt + .84 * reach
		var yaw: float = -side * (.03 + .16 * reach + .19 * jolt)
		var bone := rig.find_bone("ElbowL" if side > 0. else "ElbowR")
		rig.set_bone_pose_rotation(bone, Quaternion.from_euler(Vector3(-bend, yaw, 0.)))


func _fit(actor: Node3D, id: String) -> Dictionary:
	var body := actor.find_child("Tailoring", true, false) as MeshInstance3D
	var rig := body.get_node(body.skeleton) as Skeleton3D
	var tray := {}
	var joints := [rig.find_bone("ElbowR")]
	if id == "butler":
		for part in actor.find_children("Tray_*", "MeshInstance3D", true, false):
			tray[part] = part.visible
		for steam in actor.find_children("TeaSteam*", "MeshInstance3D", true, false):
			tray[steam] = steam.visible
	else:
		joints.append(rig.find_bone("ElbowL"))
		joints.append(rig.find_bone("ArmL"))
	return {"body":body, "rig":rig, "original":body.mesh, "alternate":_alternate(body, rig, id),
		"joints":joints, "rotations":{}, "tray":tray, "empty":false}


func _alternate(body: MeshInstance3D, rig: Skeleton3D, id: String) -> ArrayMesh:
	# 空镜会归还演员原装。重新入场时避免读回所有表面、重做袖子并再次缝合围裙。
	var key := [body.mesh.get_instance_id(), body.skin.get_instance_id(), rig.get_instance_id()]
	if _alternates.has(id) and _alternates[id].source == key:
		return _alternates[id].mesh
	var binds := {}
	for i in body.skin.get_bind_count():
		var bone := body.skin.get_bind_bone(i)
		var label: StringName = rig.get_bone_name(bone) if bone >= 0 else body.skin.get_bind_name(i)
		binds[label] = i
	var replacement := ArrayMesh.new()
	for i in body.mesh.get_surface_count():
		var data := body.mesh.surface_get_arrays(i)
		if i == 0:
			if id == "butler":
				_sleeve(data, binds.ElbowR)
			else:
				_trim(data)
				Care.sleeve(data, binds)
		replacement.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
		replacement.surface_set_material(i, body.mesh.surface_get_material(i))
	if id == "butler":
		# 镜像原有的自然下垂手套和袖头，独立表面保持原着色器的顶点序号。
		for i in [1, 2]:
			var data := body.mesh.surface_get_arrays(i)
			_mirror(data, binds.ElbowR)
			replacement.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
			replacement.surface_set_material(replacement.get_surface_count() - 1, body.get_active_material(i))
	else:
		_arms(replacement, binds)
		_apron(replacement, body, binds.Chest)
	_alternates[id] = {"source":key, "mesh":replacement}
	return replacement


# 持盘的袖筒在肘窝处弯了直角。沿弧长摊开，在肘弯前后渐入蒙皮，保留腋下接缝与原 UV。
static func _sleeve(data: Array, elbow: int) -> void:
	var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
	for i in vertices.size():
		var p := vertices[i]
		if p.x >= -.074 or p.y >= 1.332 or p.y < 1.18 or p.z < -.306:
			continue
		var seam := smoothstep(.074, .106, -p.x) * smoothstep(-.306, -.274, p.z)
		var delta := Vector2(1.332 - p.y, p.z + .14)
		var angle := atan2(delta.x, maxf(0., -delta.y))
		var radius := delta.length() if delta.y < 0. else delta.x
		var length := .083 * angle + 1.18 * maxf(0., delta.y)
		vertices[i] = p.lerp(Vector3(p.x, 1.332 - length, -.14 - radius), seam)
		normals[i] = normals[i].rotated(Vector3.RIGHT, angle * seam)
		var w := smoothstep(.04, .19, length) * seam
		bones[4 * i + 1] = elbow
		weights[4 * i] = 1. - w
		weights[4 * i + 1] = w
	data[Mesh.ARRAY_VERTEX] = vertices
	data[Mesh.ARRAY_NORMAL] = normals
	data[Mesh.ARRAY_BONES] = bones
	data[Mesh.ARRAY_WEIGHTS] = weights


static func _mirror(data: Array, elbow: int) -> void:
	var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
	var indices: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	for i in vertices.size():
		vertices[i] = Vector3(.233 - vertices[i].x, vertices[i].y, vertices[i].z - .035)
		normals[i].x *= -1.
		bones[4 * i] = elbow
	indices.reverse()
	data[Mesh.ARRAY_VERTEX] = vertices
	data[Mesh.ARRAY_NORMAL] = normals
	data[Mesh.ARRAY_BONES] = bones
	data[Mesh.ARRAY_INDEX] = indices


# 毛巾、掌心、围裙是一张连续的皮。沿两只短袖下缘和围裙胸片内侧剪掉抱持部分。
static func _trim(data: Array) -> void:
	var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var discard := PackedByteArray()
	discard.resize(vertices.size())
	for i in vertices.size():
		var p := vertices[i]
		if p.y <= .973 or p.y >= 1.228:
			continue
		if p.z > .196 or (p.y > .998 and p.y < 1.195 and p.z > .165) \
				or (p.y > .985 and p.y < 1.148 and absf(p.x) > .149 and p.z > -.06) \
				or (p.y > .985 and p.y < 1.098 and p.z > .115 and absf(p.x) > .115):
			discard[i] = 1
	var indices: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	var dst := 0
	var boundary := {}
	for src in range(0, indices.size(), 3):
		if discard[indices[src]] or discard[indices[src + 1]] or discard[indices[src + 2]]:
			for k in 3:
				boundary[vertices[indices[src + k]]] = true
			continue
		for k in 3:
			indices[dst] = indices[src + k]
			dst += 1
	# 把断面收进新胸片和袖下，跨 UV 接缝的重复顶点同样处理。
	for i in vertices.size():
		var p := vertices[i]
		# 肩带下残留的毛巾上沿收进围裙以内。
		if p.y > 1.19 and p.y < 1.215 and p.z > .17:
			vertices[i].z = minf(.17, .182 - 3.5 * p.x * p.x)
		if not boundary.has(p):
			continue
		if absf(p.x) > .149 and p.y >= 1.14 and p.z < .06:
			var center := Vector3(.191 * signf(p.x), p.y, .012)
			vertices[i] = center.lerp(p, .81)
		elif p.y > .949 and absf(p.x) < .15:
			vertices[i] = Vector3(p.x * .89, p.y, minf(p.z, .174 - 3.5 * p.x * p.x))
	data[Mesh.ARRAY_VERTEX] = vertices
	indices.resize(dst)
	data[Mesh.ARRAY_INDEX] = indices


# 立绘与实景共用同一幅空手围裙。肩带、腰带原来紧贴毛巾，撤下时把折边收在胸片内。
static func _apron(mesh: ArrayMesh, body: MeshInstance3D, bind: int) -> void:
	var cut := Cut.new(body, 0)
	var rows := []
	for row in [[954, 169, 150], [976, 170, 151], [996, 169, 151], [1014, 167, 149],
			[1023, 162, 144], [1100, 151, 143], [1140, 148, 148], [1160, 147, 147],
			[1170, 147, 146], [1192, 147, 150], [1210, 147, 153], [1232, 147, 155]]:
		var line := []
		for k in 49:
			var t := (k / 24. - 1.) * 1.84
			var h := float(row[0]) - 59. * smoothstep(1100., 1232., row[0]) * smoothstep(.58, 1.6, absf(t))
			# 肩带的折边在胸片内侧。左右各让出一层厚度，中央与腋下保持原弧度。
			var overlap := smoothstep(.22, .54, absf(t)) * (1. - smoothstep(.88, 1.43, absf(t)))
			var depth: float = 65. + (6. + 17. * overlap) * smoothstep(1100., 1180., row[0])
			depth += (row[2] + 1.15 * cos(17. * t)) * cos(t)
			# 胸片顶端沿胸廓收回，侧视时肩带直接缝进翻边。
			depth -= (46. - 16. * smoothstep(.25, .68, absf(t))) * smoothstep(1155., 1232., h)
			line.append(Cut.Pin.new(Vector3(row[1] * sin(t), h, depth), bind))
		# 侧缝继续绕过腰身，藏进背面的腰带与衣料。
		for side in [-1, 1]:
			var end: Cut.Pin = line.front() if side == -1 else line.back()
			for turn in [Vector2(.90, -19.), Vector2(.67, -31.), Vector2(.45, -35.)]:
				var pin := end.move(Vector3(end.p.x * (turn.x - 1.), 0., turn.y))
				if side == -1:
					line.push_front(pin)
				else:
					line.append(pin)
		rows.append(line)
	cut.fabric(rows, Trim.LINEN)
	var fold := []
	for pin in rows[-1]:
		fold.append(pin.move(Vector3(-.085 * pin.p.x, -6., -20.)))
	cut.fabric([rows[-1], fold], Trim.LINEN)
	var tucked := []
	for pin in rows[0]:
		tucked.append(pin.move(Vector3(-.17 * pin.p.x, 1., -.17 * (pin.p.z - 65.))))
	cut.fabric([tucked, rows[0]], Trim.LINEN)
	for i in [0, 3, -1]:
		cut.cord(rows[i], 1.65, Trim.FLAX)
	var front := cut.finish()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, front.surface_get_arrays(0))
	mesh.surface_set_material(mesh.get_surface_count() - 1, front.surface_get_material(0))


# 按短袖断面续接前臂，肘窝以上逐步交还胸骨。截面给出中心 x、y、z 和横向、纵深半径，单位为毫米。
static func _loft(st: SurfaceTool, rows: Array, side: int, chest: int, joint: int, tint: Color) -> void:
	const COLUMNS := 12
	var offset: int = st.get_meta("vertices", 0)
	st.set_meta("vertices", offset + rows.size() * (COLUMNS + 1))
	for j in rows.size():
		var row: Array = rows[j]
		var w := 1. - smoothstep(982., 1118., row[1])
		for i in COLUMNS + 1:
			var angle := (float(i) / COLUMNS - .5) * TAU
			var normal := Vector3(sin(angle), 0., cos(angle))
			var p := Vector3(row[0] * side, row[1], row[2])
			p += Vector3(row[3] * normal.x, 0., row[4] * normal.z)
			st.set_bones(PackedInt32Array([chest, joint, 0, 0]))
			st.set_weights(PackedFloat32Array([1. - w, w, 0., 0.]))
			st.set_color(tint)
			st.add_vertex(p * .001)
			if i > 0 and j > 0:
				var b := offset + (COLUMNS + 1) * j + i
				for k in [b - COLUMNS - 2, b - COLUMNS - 1, b, b - COLUMNS - 2, b, b - 1]:
					st.add_index(k)


static func _arms(mesh: ArrayMesh, binds: Dictionary) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var skin := Color("ddb7a8").srgb_to_linear()
	var chest: int = binds.Chest
	for side in [-1, 1]:
		var joint: int = binds.ElbowL if side > 0 else binds.ElbowR
		var upper: int = binds.ArmL if side > 0 else chest
		_loft(st, [
			[186, 1177, 12, 37, 35], [191, 1158, 12, 44, 44], [196, 1132, 14, 42, 43],
			[208, 1081, 18, 35, 37], [215, 1041, 23, 34, 38], [218, 1007, 25, 37, 40],
			[219, 969, 29, 37, 38], [220, 908, 35, 31, 32], [221, 845, 41, 22, 26],
			[221, 817, 45, 19, 27], [220, 790, 47, 21, 33], [218, 750, 46, 17, 37],
			[217, 733, 45, 14, 34], [217, 727, 45, 7, 28], [217, 724, 45, 0, 0]
		], side, upper, joint, skin)
		for i in 4:
			var z := 18 + 18 * i
			var tip: int = [676, 661, 652, 659][i]
			_loft(st, [
				[219, 746, z, 11, 10], [217, 727, z, 10, 9],
				[211, tip + 32, z, 9, 8], [202, tip + 9, z, 7, 7],
				[198, tip + 3, z, 6, 6], [197, tip, z, 0, 0]
			], side, upper, joint, skin)
		_loft(st, [
			[218, 799, 69, 10, 11], [210, 783, 77, 14, 13], [203, 759, 87, 12, 12],
			[192, 739, 90, 10, 10], [185, 728, 87, 8, 8], [183, 724, 86, 0, 0]
		], side, upper, joint, skin)
	var textile := StandardMaterial3D.new()
	textile.vertex_color_use_as_albedo = true
	textile.roughness = .76
	textile.cull_mode = BaseMaterial3D.CULL_DISABLED
	st.set_material(textile)
	st.generate_normals()
	st.commit(mesh)
