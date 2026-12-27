extends RefCounted
## 摄影台上的单位为分米。旋制件的剖面从底部向上，纸片轮廓按桌面 X / Z 排列。
const FINISH = {
	"gold": ["f7c979", .62, .23], "brass": ["cb8a42", .69, .32],
	"patina": ["78472c", .53, .41], "steel": ["d5e2ed", .8, .2],
	"ivory": ["faf1d5", .05, .2], "enamel": ["15444a", .17, .22],
	"ink": ["39252b", .02, .72], "ebony": ["221c21", .14, .3],
	"wax": ["961219", .09, .36], "seal": ["660d15", .13, .3],
	"fracture": ["bd3022", .04, .42], "ash": ["9e948a", .0, .92], "soot": ["413937", .0, .97],
	"tea": ["55200b", .04, .135], "paper": ["edd9b4", .0, .83],
	"folio": ["ceb385", .0, .75], "blue": ["082e5a", .02, .72],
	"wine": ["591424", .04, .68], "red": ["6d192b", .03, .63],
	"green": ["0f3c33", .04, .52], "lining": ["723442", .0, .78],
	"hide": ["713a22", .03, .5], "seam": ["a96837", .04, .49],
	"walnut": ["d4bda5", .02, .59], "label": ["71162b", .06, .52],
	"shellac": ["161b24", .18, .21], "nick": ["beb3a4", .24, .56]
}
var _mats := {}
var _fonts := {}
var _shapes := {}
static var _wood: Texture2D
static var _normal: Texture2D


func _init():
	for key in FINISH:
		var spec: Array = FINISH[key]
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(spec[0])
		mat.metallic = spec[1]
		if key in ["walnut","green","wine","red","blue","paper","folio","lining","hide"]:
			mat.metallic_specular = .22
		mat.roughness = spec[2]
		_mats[key] = mat
	_walnut()
	_grain()
	_grooves()
	for family in ["song", "script", "roman"]:
		var face := SystemFont.new()
		match family:
			"song": face.font_names = ["Palatino Linotype", "Georgia", "Times New Roman"]
			"script": face.font_names = ["Segoe Script", "Lucida Handwriting", "Gabriola", "Georgia"]
			"roman": face.font_names = ["Baskerville Old Face", "Garamond", "Georgia", "Times New Roman"]
		_fonts[family] = face


static func _wood_texture() -> Texture2D:
	if _wood:
		return _wood
	# 复用项目 02 工位嵌入的手绘木纹，不为微距镜头再次实例化整台唱机。
	var source := FileAccess.open("res://art/commissions/02-gramophone.glb", FileAccess.READ)
	if not source:
		return null
	source.seek(12)
	var length := source.get_32()
	source.get_32()
	var glb: Dictionary = JSON.parse_string(source.get_buffer(length).get_string_from_utf8())
	var start := source.get_position() + 8
	for entry in glb.images:
		if entry.name != "Hand drawn walnut grain":
			continue
		var view: Dictionary = glb.bufferViews[int(entry.bufferView)]
		source.seek(start + int(view.byteOffset))
		var image := Image.new()
		if image.load_png_from_buffer(source.get_buffer(int(view.byteLength))) == OK:
			image.generate_mipmaps()
			_wood = ImageTexture.create_from_image(image)
		break
	return _wood


func _walnut():
	_mats.walnut.albedo_texture = _wood_texture()
	_mats.walnut.uv1_triplanar = true
	_mats.walnut.uv1_scale = Vector3(.18, .33, .32)


func _grain():
	# 材质由各道具独立修改。只复用没有动画和参数的两张纹理。
	if not _normal:
		var noise := FastNoiseLite.new()
		noise.frequency = .245
		noise.fractal_octaves = 3
		var grain := noise.get_seamless_image(256, 256)
		grain.bump_map_to_normal_map(1.6)
		grain.generate_mipmaps()
		_normal = ImageTexture.create_from_image(grain)
	for key in ["wine", "red", "hide", "green", "blue", "paper", "folio", "wax", "lining", "brass", "walnut"]:
		var mat: StandardMaterial3D = _mats[key]
		if key != "walnut":
			mat.uv1_triplanar = true
			mat.uv1_scale = Vector3.ONE * (1.2 if key in ["green", "hide", "lining"] else 2.3)
		mat.normal_enabled = true
		mat.normal_texture = _normal
		mat.normal_scale = .32 if key in ["hide", "green", "lining"] else .105


func _grooves():
	# 依据局部半径形成密纹。远处低于一个像素的纹路退成连续高光。
	var finish := ShaderMaterial.new()
	finish.shader = Shader.new()
	finish.shader.code = """
shader_type spatial;
varying vec3 p;
void vertex() { p = VERTEX; }
void fragment() {
	float r = length(p.xz);
	float phase = r * 1030.0;
	float line = sin(phase) * (1.0 - smoothstep(1.1, 3.1, fwidth(phase)));
	float band = smoothstep(.43, .45, r) * (1.0 - smoothstep(1.45, 1.46, r));
	float glow = pow(abs(dot(normalize(p.xz + vec2(.00001)), vec2(.43,.903))), 30.0);
	float track = 0.78 + 0.22 * sin(floor(r * 17.0) * 1.33);
	ALBEDO = vec3(.007, .009, .014) + vec3(.042,.054,.071) * band * (glow + .11 + .08 * line) * track;
	ROUGHNESS = .27 + band * (.09 + line * .062 - .14 * glow);
	SPECULAR = .34;
	METALLIC = .21;
}
"""
	_mats.shellac = finish


func group(parent: Node3D, tag: String, p := Vector3.ZERO) -> Node3D:
	var node := Node3D.new()
	node.name = tag
	node.position = p
	parent.add_child(node)
	return node


func mesh(parent: Node3D, item: Mesh, finish: String, p := Vector3.ZERO) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	node.mesh = item
	node.material_override = _mats[finish]
	node.position = p
	parent.add_child(node)
	return node


func block(parent, finish: String, p: Vector3, size: Vector3) -> MeshInstance3D:
	if not _shapes.has(size):
		var item := BoxMesh.new()
		item.size = size
		_shapes[size] = item
	return mesh(parent, _shapes[size], finish, p)


func ball(parent, finish: String, p: Vector3, size: Vector3) -> MeshInstance3D:
	if not _shapes.has("ball"):
		var item := SphereMesh.new()
		item.radial_segments = 24
		item.rings = 12
		_shapes.ball = item
	var node := mesh(parent, _shapes.ball, finish, p)
	node.scale = size
	return node


func disk(parent, finish: String, p: Vector3, r: float, h: float, top := -1.) -> MeshInstance3D:
	var key := Vector3(r,h,top)
	var cache := str(key)
	if not _shapes.has(cache):
		var item := CylinderMesh.new()
		item.bottom_radius = r
		item.top_radius = top if top >= 0. else r
		item.height = h
		item.radial_segments = 128 if r > .1 else 32
		item.rings = 0
		_shapes[cache] = item
	return mesh(parent, _shapes[cache], finish, p)


func ring(parent, finish: String, p: Vector3, r: float, wire: float) -> MeshInstance3D:
	var key := Vector2(r,wire)
	if not _shapes.has(key):
		var item := TorusMesh.new()
		item.inner_radius = r - wire
		item.outer_radius = r + wire
		item.rings = 128 if r > .1 else 36
		item.ring_segments = 10
		_shapes[key] = item
	return mesh(parent, _shapes[key], finish, p)


func line(parent, finish: String, a: Vector3, b: Vector3, r: float) -> MeshInstance3D:
	var node := disk(parent, finish, (a+b)*.5, r, a.distance_to(b))
	node.quaternion = Quaternion(Vector3.UP, a.direction_to(b))
	return node


func lettering(parent, words: String, p: Vector3, height: float, tint: String, family := "song") -> Label3D:
	var node := Label3D.new()
	node.text = words
	node.font = _fonts[family]
	node.font_size = 160
	node.pixel_size = height / 160.
	node.outline_size = 0
	node.alpha_cut = Label3D.ALPHA_CUT_OPAQUE_PREPASS
	node.shaded = true
	node.modulate = Color(tint)
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	node.rotation.x = -PI*.5
	node.position = p
	parent.add_child(node)
	return node


func cut(parent, finish: String, points: PackedVector2Array, bottom: float, thickness: float) -> MeshInstance3D:
	# 使用三角化的顶面和独立切边，无运行时布尔运算。
	var tris := Geometry2D.triangulate_polygon(points)
	assert(not tris.is_empty())
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for h in [bottom + thickness, bottom]:
		out.set_normal(Vector3.UP if h > bottom else Vector3.DOWN)
		for j in tris.size():
			var point := points[tris[j if h > bottom else tris.size()-j-1]]
			out.add_vertex(Vector3(point.x,h,point.y))
	if Geometry2D.is_polygon_clockwise(points):
		points = points.duplicate()
		points.reverse()
	for i in points.size():
		var a := Vector3(points[i-1].x,bottom,points[i-1].y)
		var b := Vector3(points[i].x,bottom,points[i].y)
		var up := Vector3.UP * thickness
		out.set_normal(Vector3.UP.cross(b-a).normalized())
		for v in [a,b,a+up,b,b+up,a+up]:
			out.add_vertex(v)
	return mesh(parent, out.commit(), finish)


func turn(parent, finish: String, profile: PackedVector2Array, ripple := 0.) -> MeshInstance3D:
	const STEPS := 96
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for j in profile.size():
		var slope := (profile[mini(j+1,profile.size()-1)] - profile[maxi(0,j-1)]).normalized()
		for i in STEPS:
			var angle := TAU*i/STEPS
			var radial := Vector3.BACK.rotated(Vector3.UP, angle)
			var radius := profile[j].x
			if ripple > 0.:
				var uneven := .48*sin(angle*5.)+.29*cos(angle*8.)+.23*sin(angle*13.)
				radius += ripple * uneven * smoothstep(.306,.36,radius)
			out.set_normal(radial * slope.y - Vector3.UP * slope.x)
			out.add_vertex(radial * radius + Vector3.UP * profile[j].y)
			if j > 0:
				var here := j * STEPS + i
				var next := j * STEPS + (i+1)%STEPS
				for index in [here-STEPS,here,next,next,next-STEPS,here-STEPS]:
					out.add_index(index)
	return mesh(parent, out.commit(), finish)
