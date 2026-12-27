extends Node3D
## 鞋印沿用第六章皮鞋的前掌、腰弓与鞋跟轮廓。末章鞋尖反向。
## 庭园原雪面和铺石交错，同一张网格里只有 36 号材质是雪。按雪面三角形贴合每枚鞋印。
const Drift = preload("res://cinema/episodes/snow/drift.gd")
const WIDTH := 23
const HEIGHT := 39
var contacts := []
var _faces := []
var _finish: Material


func prepare(stage):
	var land: MeshInstance3D
	for part in stage.sections.garden.parts:
		if part.kind == "land":
			land = part.view
			break
	_finish = land.get_active_material(0)
	var arrays := land.mesh.surface_get_arrays(0)
	var pts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var triangles: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var paint: PackedByteArray = arrays[Mesh.ARRAY_CUSTOM0]
	# 为南边最后几米的弯道建立地表采样表。场景切换时不改庄园自己的材质。
	for i in range(0, triangles.size(), 3):
		var a := pts[triangles[i]]
		if a.z < 31. or a.z > 43. or a.x < -4. or a.x > 2. or a.y > .12:
			continue
		var b := pts[triangles[i + 1]]
		var c := pts[triangles[i + 2]]
		var plane := Plane(a, b, c)
		if absf(plane.normal.y) < .78:
			continue
		var p := Vector2(a.x, a.z)
		var q := Vector2(b.x, b.z)
		var r := Vector2(c.x, c.z)
		var rect := Rect2(p, Vector2.ZERO).expand(q).expand(r)
		var snow := paint[triangles[i] * 4 + 3] == 36
		_faces.append({"a":p, "b":q, "c":r, "box":rect, "plane":plane, "snow":snow})


func _surface(faces: Array, p: Vector3) -> Vector2:
	var heights := Vector2(-1., -1.)
	var point := Vector2(p.x, p.z)
	for face in faces:
		if not Geometry2D.point_is_inside_triangle(point, face.a, face.b, face.c):
			continue
		var plane: Plane = face.plane
		var h := (plane.d - plane.normal.x * p.x - plane.normal.z * p.z) / plane.normal.y
		var layer := 0 if face.snow else 1
		heights[layer] = maxf(heights[layer], h)
	return heights


func stamp(id: String, tick: float, ankle: Vector3, basis: Basis, leg, step: int):
	var forward: Vector3 = basis * (leg._toe - leg._heel)
	forward.y = 0.
	forward = forward.normalized()
	var right := Vector3.UP.cross(forward)
	var center: Vector3 = ankle + basis * ((leg._heel + leg._toe) * .5)
	var area := Rect2(center.x - .25, center.z - .25, .5, .5)
	var faces := []
	for face in _faces:
		if face.box.intersects(area):
			faces.append(face)
	# 雪层还没盖过石板时不着印，避免在破雪的石板上印出半只鞋。
	for p in [center, center - forward * .17, center + forward * .17, center - right * .08, center + right * .08]:
		var ground := _surface(faces, p)
		if ground.x < ground.y + .005:
			return
	var footprint := MeshInstance3D.new()
	footprint.name = "%s_%d" % [id, step]
	footprint.material_override = _finish
	footprint.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(footprint)
	contacts.append({
		"id":id, "time":tick, "print":footprint, "ankle":ankle, "bone":leg._shoe,
		"center":center, "right":right, "forward":forward, "faces":faces,
		"side":leg._sign, "step":step
	})


func _build(mark: Dictionary):
	var center: Vector3 = mark.center
	var right: Vector3 = mark.right
	var forward: Vector3 = mark.forward
	var step: int = mark.step
	var faces: Array = mark.faces
	var points := PackedVector3Array()
	var paint := PackedByteArray()
	var normals := PackedVector3Array()
	var ix := PackedInt32Array()
	for row in HEIGHT:
		var v := (row - 19.) * .012
		for col in WIDTH:
			var u := (col - 11.) * .012
			var pos := center + forward * v + right * u
			var h := _surface(faces, pos)
			var pit := Drift.impression(Vector2(u, -v) / 1.09, mark.side)
			# 亮雪脊在鞋底两侧和蹬地的趾尖堆得略厚。利用压雪的色差表现凹面，底部贴着原雪层。
			var depth := pit.y
			var lip := maxf(0., pit.x) * (1.24 + .33 * sin(step + 91. * v + 19. * u))
			var fade := smoothstep(.0, .028, minf(.132 - absf(u), .228 - absf(v)))
			pos.y = h.x + lerpf(-.003, .0017 + lip, fade)
			points.append(pos)
			paint.append(255 - roundi(163. * depth))
			paint.append(255 - roundi(140. * depth))
			paint.append(255 - roundi(116. * depth))
			paint.append(36)
			if row > 0 and col > 0:
				var k := points.size() - 1
				ix.append_array(PackedInt32Array([k-WIDTH-1, k-WIDTH, k-1, k-WIDTH, k, k-1]))
	for k in points.size():
		var dx := points[k + 1] - points[k - 1] if k % WIDTH not in [0, WIDTH - 1] else right
		var dz := points[k + WIDTH] - points[k - WIDTH] if k >= WIDTH and k + WIDTH < points.size() else forward
		normals.append(dz.cross(dx).normalized())
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = points
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_CUSTOM0] = paint
	arrays[Mesh.ARRAY_INDEX] = ix
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, [], {},
		Mesh.ARRAY_FORMAT_CUSTOM0 | (Mesh.ARRAY_CUSTOM_RGBA8_UNORM << Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT))
	mark.print.mesh = mesh


func project(t: float):
	for mark in contacts:
		# 逐枚预制，正常播放时把网格开销分散在落脚前。直接拖到片尾也能一次还原。
		if t + .13 >= mark.time and not mark.print.mesh:
			_build(mark)
		mark.print.visible = t >= mark.time
