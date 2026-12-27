extends RefCounted
## 餐厅原有的屏风椅、金边瓷盘和三枝烛台与木桌烘在同一批网格里。
## 只替换放映时使用的 Mesh 资源，不改动原始数组、房间材质、灯池或通行图。
const CENTER := Vector3(14.745, 0., 5.002)
const LEFT := -1.85
const RIGHT := 1.80
const HEAD := 2.314
const FORMAT := Mesh.ARRAY_FORMAT_CUSTOM0 | (Mesh.ARRAY_CUSTOM_RGBA8_UNORM << Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT)

# 对应 estate/architecture/supper.ts 的 banquet：地毯之后是两只柱脚、围板、
# 横梁、台面与西端流苏；东端流苏紧接第一座烛台。第一张餐垫至第二张餐垫为完整一席。
const FEET := 868
const RAIL := 2078
const TOP := 2342
const EAST_FRINGE := 22042
const SOUTH := 22930
const NORTH := 3494
const NEXT := 7894
const INDEX_START := 8028
const INDEX_END := 19848


static func furniture(stage) -> MeshInstance3D:
	if stage.sections.has("dining"):
		for part in stage.sections.dining.parts:
			if part.kind == "objects" and part.vertices == 56953 and part.indexCount == 161730:
				return part.view
	return null


static func extend(source: ArrayMesh) -> ArrayMesh:
	var data := source.surface_get_arrays(0)
	var points: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	# 模型重新烘焙后如改变了批次布局，旧切片不可套用在别的陈设上。
	if not points[NORTH].is_equal_approx(CENTER + Vector3(-.852, .834, -.2605)) or \
			not points[SOUTH].is_equal_approx(CENTER + Vector3(-1.41, .834, .2605)):
		return null
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var finish: PackedByteArray = data[Mesh.ARRAY_CUSTOM0]
	var uv: PackedVector2Array = data[Mesh.ARRAY_TEX_UV]
	var indices: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	var place := points.slice(NORTH, NEXT)
	var normal := normals.slice(NORTH, NEXT)
	var colors := finish.slice(NORTH * 4, NEXT * 4)
	var tex := uv.slice(NORTH, NEXT)
	var triangles := indices.slice(INDEX_START, INDEX_END)
	for i in range(FEET, NORTH):
		var point := points[i]
		var west := point.x < CENTER.x
		# 柱脚移入相邻两席的空隙，围板、台面和织锦各向外展开，整块保留圆角。
		if i < RAIL or (i < TOP and absf(point.x - CENTER.x) < 1.4):
			point.x += -.27 if west else .27
		else:
			point.x += -.75 if west else .99
		points[i] = point
	for i in range(EAST_FRINGE, SOUTH):
		points[i].x += -.75 if points[i].x < CENTER.x else .99

	var pivot := CENTER + Vector3(-1.131, 0., -.462)
	for seat in [Vector3(LEFT, 0., -.462), Vector3(RIGHT, 0., -.462),
			Vector3(LEFT, 0., .462), Vector3(RIGHT, 0., .462), Vector3(HEAD, 0., 0.)]:
		var angle := -PI * .5 if seat.z == 0. else (PI if seat.z > 0. else 0.)
		var rotation := Basis(Vector3.UP, angle)
		var offset := Transform3D(rotation, CENTER + seat - rotation * pivot)
		var extra := offset * place
		if seat.z == 0.:
			# 桌首餐垫跨过桌旗的凸边，椅脚落在地毯以外的木地板上。
			for i in extra.size():
				extra[i].y += .004 if i < 2343 else -.012
		var first := points.size() - NORTH
		var copies := triangles.duplicate()
		for i in copies.size():
			copies[i] += first
		points.append_array(extra)
		normals.append_array(Transform3D(rotation, Vector3.ZERO) * normal)
		finish.append_array(colors)
		uv.append_array(tex)
		indices.append_array(copies)
	data[Mesh.ARRAY_VERTEX] = points
	data[Mesh.ARRAY_NORMAL] = normals
	data[Mesh.ARRAY_CUSTOM0] = finish
	data[Mesh.ARRAY_TEX_UV] = uv
	data[Mesh.ARRAY_INDEX] = indices
	# Godot 读回网格时可能会自动生成切线；庄园着色器使用表面导数。
	data[Mesh.ARRAY_TANGENT] = null
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data, [], {}, FORMAT)
	mesh.surface_set_material(0, source.surface_get_material(0))
	return mesh
