extends RefCounted
## 量体坐标为原装 GLB 的毫米数，朝向 +Z。所有裁片、滚边和钮扣共用一个蒙皮表面。
## 在静止姿势上投影，按命中三角形的重心坐标插值原衣的骨权，动画中无需再次投影。


class Pin:
	var p: Vector3
	var joints := Vector4i.ZERO
	var weights := Vector4(1, 0, 0, 0)

	func _init(point: Vector3, bone := 0):
		p = point
		joints.x = bone

	func move(delta: Vector3) -> Pin:
		var other := Pin.new(p + delta)
		other.joints = joints
		other.weights = weights
		return other


const CLOTH := """
shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;
void fragment(){
	// 顶点色的第四通道区分缎面、亚麻、皮革和金属，全程不使用透明混合。
	// 细缝和肩带在多重采样下，片元中心可能落到三角形外。先限制色值，避免白布边缘发光。
	vec4 swatch = clamp(COLOR, vec4(0.), vec4(1.));
	float silk = 1. - step(.18, swatch.a);
	float calf = step(.42, swatch.a) - step(.68, swatch.a);
	float metal = step(.68, swatch.a) - step(.88, swatch.a);
	vec3 dye = pow(swatch.rgb, vec3(2.2));
	vec2 yarn = vec2(UV.x + .36 * UV.y, UV.y - .36 * UV.x) * 183.;
	float fade = 1. - smoothstep(.21, .6, length(fwidth(yarn)));
	float grain = fade * cos(TAU * yarn.x) * cos(TAU * yarn.y);
	float edge = 1. - clamp(dot(NORMAL, VIEW), 0., 1.);
	// 皮带与金属不沿用亚麻织纹。皮面只有柔和的折光，缎带的亮丝随视角显现。
	float thread = grain * (1. - calf - metal);
	float nap = .22 - .14 * calf + .08 * silk;
	ALBEDO = dye * (1. + .08 * thread + (1. - metal) * nap * edge * edge);
	ROUGHNESS = .81 - silk * .37 - calf * .225 - metal * .51 - (.04 + .05 * silk) * thread;
	SPECULAR = .19 + silk * .13 + calf * .10 + metal * .32;
	METALLIC = .73 * metal;
	RIM = .10 * (1. - metal) + silk * .16;
	RIM_TINT = .84;
}
"""
static var _finish: ShaderMaterial
var _surface := TriangleMesh.new()
var _points: PackedVector3Array
var _faces: PackedInt32Array
var _joints: PackedInt32Array
var _weights: PackedFloat32Array
var _vertices := PackedVector3Array()
var _normals := PackedVector3Array()
var _colors := PackedColorArray()
var _uv := PackedVector2Array()
var _bones := PackedInt32Array()
var _skin := PackedFloat32Array()
var _indices := PackedInt32Array()
var _neck: int
var _chest := -1
var _fit_failed := false


func _init(body: MeshInstance3D, index: int):
	var data := body.mesh.surface_get_arrays(index)
	_points = data[Mesh.ARRAY_VERTEX]
	_faces = data[Mesh.ARRAY_INDEX]
	_joints = data[Mesh.ARRAY_BONES]
	_weights = data[Mesh.ARRAY_WEIGHTS]
	var tris := PackedVector3Array()
	tris.resize(_faces.size())
	for k in _faces.size():
		tris[k] = _points[_faces[k]]
	_surface.create_from_faces(tris)
	var sk := body.get_node(body.skeleton) as Skeleton3D
	for i in body.skin.get_bind_count():
		var bone := body.skin.get_bind_bone(i)
		if bone < 0:
			bone = sk.find_bone(body.skin.get_bind_name(i))
		if bone >= 0 and bone == sk.find_bone("Neck"):
			_neck = i
		elif bone >= 0 and bone == sk.find_bone("Chest"):
			_chest = i


func finish() -> ArrayMesh:
	if _fit_failed:
		push_warning("服装裁片无法贴合当前模型，保留原装。")
		return null
	var data := []
	data.resize(Mesh.ARRAY_MAX)
	data[Mesh.ARRAY_VERTEX] = _vertices
	data[Mesh.ARRAY_NORMAL] = _normals
	data[Mesh.ARRAY_COLOR] = _colors
	data[Mesh.ARRAY_TEX_UV] = _uv
	data[Mesh.ARRAY_BONES] = _bones
	data[Mesh.ARRAY_WEIGHTS] = _skin
	data[Mesh.ARRAY_INDEX] = _indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
	if not _finish:
		_finish = ShaderMaterial.new()
		_finish.shader = Shader.new()
		_finish.shader.code = CLOTH
		_finish.resource_name = "Passementerie"
	mesh.surface_set_material(0, _finish)
	return mesh


func _pin(from: Vector3, direction: Vector3) -> Pin:
	var hit := _surface.intersect_ray(from * .001, direction)
	if hit.is_empty():
		_fit_failed = true
		return Pin.new(from)
	var k: int = hit.face_index * 3
	var ids := Vector3i(_faces[k], _faces[k + 1], _faces[k + 2])
	var bary := Geometry3D.get_triangle_barycentric_coords(
		hit.position, _points[ids.x], _points[ids.y], _points[ids.z]
	)
	var pin := Pin.new(hit.position * 1000.)
	var influences := {}
	for v in 3:
		var start := ids[v] * 4
		for i in range(start, start + 4):
			var w := _weights[i] * bary[v]
			if w > .00001:
				var bone := _joints[i]
				influences[bone] = influences.get(bone, 0.) + w
	return _bind_pin(pin, influences)


func _bind_pin(pin: Pin, influences: Dictionary) -> Pin:
	var sum := 0.
	var count := 0
	pin.joints = Vector4i.ZERO
	pin.weights = Vector4.ZERO
	for bone in influences:
		if count == 4:
			var weakest := pin.weights.min_axis_index()
			if influences[bone] > pin.weights[weakest]:
				sum += influences[bone] - pin.weights[weakest]
				pin.joints[weakest] = bone
				pin.weights[weakest] = influences[bone]
		else:
			sum += influences[bone]
			pin.joints[count] = bone
			pin.weights[count] = influences[bone]
			count += 1
	if sum <= .00001:
		_fit_failed = true
		return pin
	pin.weights /= sum
	return pin


func at(x: float, y: float, depth: float, lift := 0.) -> Pin:
	var side := signf(depth)
	var p := _pin(Vector3(x, y, depth), Vector3.FORWARD * side)
	p.p.z += side * lift
	return p


func head(p: Vector3) -> Pin:
	return Pin.new(p, _neck)


# 两片后领在中缝统一绑定到胸椎。前端仍与原驳领共用权重，不随左右摆臂扯开后领。
func collar_pin(front: Pin, point: Vector3, amount: float) -> Pin:
	if _chest < 0 or amount <= 0.:
		return front.move(point - front.p)
	if amount >= 1.:
		return Pin.new(point, _chest)
	var influences := {}
	influences[_chest] = amount
	for i in 4:
		var bone := front.joints[i]
		if front.weights[i] > 0.:
			influences[bone] = influences.get(bone, 0.) + front.weights[i] * (1. - amount)
	return _bind_pin(Pin.new(point), influences)


func _put(p: Pin, normal: Vector3, dye: Color, light := 1.):
	_vertices.append(p.p * .001)
	_normals.append(normal)
	_colors.append(Color(dye.r * light, dye.g * light, dye.b * light, dye.a))
	_uv.append(Vector2(p.p.x + .49 * p.p.z, p.p.y) * .001)
	for i in 4:
		_bones.append(p.joints[i])
		_skin.append(p.weights[i])


func _stitch(first: int, n: int, close: bool):
	for j in range(n if close else n - 1):
		var a := first + j
		var b := first + (j + 1) % n
		_indices.append(a - n)
		_indices.append(a)
		_indices.append(b)
		_indices.append(a - n)
		_indices.append(b)
		_indices.append(b - n)


# 裁片按行缝合，滚边和环形饰带闭合。每行末尾的折角与中部的褶皱各自使用曲面法线。
func fabric(rows: Array, tint: Color, closed := false):
	var n: int = rows[0].size()
	for k in rows.size():
		var before: Array = rows[maxi(0, k - 1)]
		var after: Array = rows[mini(k + 1, rows.size() - 1)]
		var row: Array = rows[k]
		var start := _vertices.size()
		for j in n:
			var a: Pin = row[posmod(j - 1, n) if closed else maxi(j - 1, 0)]
			var b: Pin = row[(j + 1) % n if closed else mini(j + 1, n - 1)]
			var tangent: Vector3 = after[j].p - before[j].p
			var normal := (b.p - a.p).cross(tangent).normalized()
			var light := .93 if not closed and (j == 0 or j == n - 1) else 1.
			_put(row[j], normal, tint, light)
		if k > 0:
			_stitch(start, n, closed)


func cord(path: Array, radius: float, tint: Color):
	const N := 6
	var axis := Vector3.BACK
	for k in path.size():
		var start := _vertices.size()
		var a: Pin = path[maxi(k - 1, 0)]
		var b: Pin = path[mini(k + 1, path.size() - 1)]
		var tangent := (b.p - a.p).normalized()
		if absf(tangent.dot(axis)) > .99:
			axis = Vector3.UP if absf(tangent.y) < .9 else Vector3.RIGHT
		var across := tangent.cross(axis).normalized()
		axis = across.cross(tangent)
		for j in N:
			var t := j * TAU / N
			var normal := axis * cos(t) + across * sin(t)
			_put(path[k].move(normal * radius), normal, tint)
		if k > 0:
			_stitch(start, N, true)


func stud(pin: Pin, radius: Vector3, tint: Color, n := 12):
	var m := maxi(5, n >> 1)
	for k in m + 1:
		var start := _vertices.size()
		var a := (float(k) / m - .5) * PI
		for j in n:
			var t := j * TAU / n
			var normal := Vector3(sin(t) * cos(a), sin(a), cos(t) * cos(a))
			_put(pin.move(normal * radius), (normal / radius).normalized(), tint)
		if k > 0:
			_stitch(start, n, true)


# 车制钮扣截面。每行给出半径、离底座的高度、法线相对扣面轴的夹角和明度。
# 保留原有扣面最高点与外径，让穿线、珐琅嵌片和肩带仍然贴住扣面。
const BUTTON_PROFILE := [
	[0., -.52, 180., .71],
	[.83, -.32, 147., .78],
	[1., -.09, 95., .88],
	[.97, .18, 59., 1.],
	[.85, .39, 8., 1.08],
	[.71, .26, -27., .76],
	[.57, .32, 31., .96],
	[.32, .47, 16., 1.],
	[0., .52, 0., 1.]
]


func button(x: float, y: float, depth: float, lift: float, radius: float, tint: Color):
	const N := 12
	var seat := at(x, y, depth, lift)
	var side := signf(depth)
	var axis := Vector3.BACK * side
	# 正背面镜像时同时翻转环向，所有顶点直接继承底座骨权。
	for k in BUTTON_PROFILE.size():
		var ring: Array = BUTTON_PROFILE[k]
		var angle := deg_to_rad(ring[2])
		var start := _vertices.size()
		for j in N:
			var t := TAU * j / N
			var radial := Vector3(side * sin(t), cos(t), 0.)
			var offset: Vector3 = radial * ring[0] + axis * ring[1]
			var normal := radial * sin(angle) + axis * cos(angle)
			_put(seat.move(offset * radius), normal, tint, ring[3])
		if k > 0:
			_stitch(start, N, true)


# 针脚坐标每行为 [高, 起点, 终点]，正负深度分别从胸前和背后投影。
func panel(
	pattern: Array,
	depth: float,
	tint: Color,
	lift := 5.,
	roll := 3.,
	piping := Color.TRANSPARENT,
	waves := 1,
	divisions := 6
) -> Array:
	var rows := []
	var edge_a := []
	var edge_b := []
	for k in range(1, pattern.size()):
		var a: Array = pattern[k - 1]
		var b: Array = pattern[k]
		var length := maxf(absf(b[0] - a[0]), maxf(absf(b[1] - a[1]), absf(b[2] - a[2])))
		var steps := maxi(1, ceili(length / 14.))
		for i in range(0 if k == 1 else 1, steps + 1):
			var t := float(i) / steps
			var y := lerpf(a[0], b[0], t)
			var left := lerpf(a[1], b[1], t)
			var right := lerpf(a[2], b[2], t)
			var row := []
			for j in divisions + 1:
				var u := float(j) / divisions
				var crease := absf(sin(u * PI * waves)) * roll
				var p := at(lerpf(left, right, u), y, depth, lift + crease)
				row.append(p)
			rows.append(row)
			edge_a.append(row.front())
			edge_b.append(row.back())
	fabric(rows, tint)
	# 四周翻折到衣面以下，侧视时也能看见厚度。
	var turn := Vector3.FORWARD * signf(depth) * (lift + roll + 2.)
	for line in [rows[0], rows[-1], edge_a, edge_b]:
		var tucked := []
		for p in line:
			tucked.append(p.move(turn))
		fabric([line, tucked], Color(tint.r * .83, tint.g * .83, tint.b * .83, tint.a))
	if piping != Color.TRANSPARENT:
		cord(edge_a, 1.7, piping)
		cord(edge_b, 1.7, piping)
	return rows


func seam(pattern: Array, depth: float, tint: Color, lift := 6., radius := 1.7):
	var path := []
	for k in range(1, pattern.size()):
		var a := Vector2(pattern[k - 1][0], pattern[k - 1][1])
		var b := Vector2(pattern[k][0], pattern[k][1])
		var steps := ceili(a.distance_to(b) / 12.)
		for j in range(0 if k == 1 else 1, steps + 1):
			var pt := a.lerp(b, float(j) / steps)
			path.append(at(pt.x, pt.y, depth, lift))
	cord(path, radius, tint)


# 从腰腹内部往外量取腰围，避开端在身前的双手、毛巾和器具。
func sash(y: float, height: float, center_z: float, tint: Color, edge: Color, lift := 6.):
	var rows := []
	for k in 5:
		var row := []
		var h := y + height * (float(k) / 4. - .5)
		for j in 64:
			var t := j * TAU / 64.
			var dir := Vector3(sin(t), 0, cos(t))
			var p := _pin(Vector3(0, h, center_z), dir)
			p.p += dir * (lift + 2. * sin(k * PI / 4.))
			row.append(p)
		rows.append(row)
	fabric(rows, tint, true)
	for line in [rows[0], rows[-1]]:
		var inside := []
		for j in line.size():
			var t: float = j * TAU / line.size()
			inside.append(line[j].move(-Vector3(sin(t), 0., cos(t)) * (lift + 2.)))
		fabric([line, inside], tint, true)
		cord(line + [line[0]], 1.8, edge)


func bow(y: float, width: float, tint: Color, edge: Color):
	var center := at(0, y, -600., 35.)
	for side in [-1, 1]:
		var rows := []
		for k in 25:
			var t := k * TAU / 24.
			var row := []
			var extent := (1. - cos(t)) * .5
			for j in 9:
				var u := j / 4. - 1.
				var x: float = side * (8. + extent * (width - 8.) - 4. * u * u)
				var h := u * (12. + extent * 27.) + 8. * extent
				# 袢圈由腰结承托，不要求外缘全部落在狭窄腰身上。
				var depth := 22. * sin(t) + 5. * cos(2. * PI * u) - extent * 13.
				row.append(center.move(Vector3(x, h, depth)))
			rows.append(row)
		fabric(rows, tint)
		for j in [0, 8]:
			var line := []
			for row in rows:
				line.append(row[j])
			cord(line, 1.5, edge)
		panel(
			[
				[y, 4 * side, 24 * side],
				[y - 50, 13 * side, 51 * side],
				[y - 139, 41 * side, 90 * side],
				[y - 183, 43 * side, 102 * side],
				[y - 201, 45 * side, 51 * side]
			],
			-600.,
			tint,
			10.,
			6.,
			edge,
			2,
			10
		)
	# 腰结横跨两侧袢圈。中部收紧，两端翻出细褶，随围裙或礼服的腰带一起弯转。
	var knot := []
	for k in 13:
		var u := k / 6. - 1.
		var ring := []
		for j in 24:
			var t := j * TAU / 24.
			var fold := 1.7 * cos(3. * PI * u + .6 * sin(t))
			var r := 21. + 4. * u * u + fold
			ring.append(center.move(Vector3(21. * u + 2. * sin(t), r * cos(t), r * sin(t))))
		knot.append(ring)
	fabric(knot, tint, true)
	for rim in [knot.front(), knot.back()]:
		var tucked := []
		for point in rim:
			tucked.append(point.move((center.p - point.p) * .45))
		fabric([rim, tucked], tint, true)
		cord(rim + [rim[0]], 1.4, edge)
	# 圆润的内结遮住卷边开口，也承接背后的两条垂带。
	stud(center, Vector3(26, 20, 20), tint, 16)


# 以肩关节为中心从后往前卷尺量取，避免沿领口投影到裤腿。首末行与躯干裁片同高。
func shoulder(
	side: int, rear: Vector3, top: Vector2, front: Vector3, tint: Color, edge: Color, z := 0., lift := 5.
):
	var rows := []
	var inner := []
	var outer := []
	var lining_a := []
	var lining_b := []
	for j in 33:
		var t := j / 32.
		var angle := (t - .5) * PI
		var origin := lerpf(rear.x, front.x, t)
		var dir := Vector3(0., cos(angle), sin(angle))
		var width := Vector2(rear.y, rear.z).lerp(Vector2(front.y, front.z), t)
		width = width.lerp(top, sin(t * PI))
		var row := []
		for i in 9:
			var u := i / 8.
			var x := lerpf(width.x, width.y, u) * side
			var p := _pin(Vector3(x, origin, z) + dir * 350., -dir)
			p.p += dir * (lift + 2. * sin(PI * u))
			row.append(p)
		inner.append(row[0])
		outer.append(row[-1])
		# 紧贴同一投影点向内收边，沿用该点骨权，抬臂时包边不离开肩带。
		lining_a.append(row[0].move(-dir * (lift + 1.5)))
		lining_b.append(row[-1].move(-dir * (lift + 1.5)))
		rows.append(row)
	fabric(rows, tint)
	var lining := Color(.76 * tint.r, .76 * tint.g, .76 * tint.b, tint.a)
	fabric([inner, lining_a], lining)
	fabric([lining_b, outer], lining)
	cord(inner, 1.6, edge)
	cord(outer, 1.6, edge)


func crown(center: Vector3, pattern: Array, tint: Color, ripples := 0, height := 0.) -> Array:
	var rings := []
	for level in pattern:
		var row := []
		for i in 64:
			var t := i * TAU / 64.
			var pleat := height * cos(ripples * t)
			var v := Vector3((level[1] + pleat) * sin(t), level[0], (level[2] + pleat) * cos(t))
			row.append(head(center + v))
		rings.append(row)
	fabric(rings, tint, true)
	return rings
