extends Node3D
## 篱笆下拆开的包裹。两次取景只换机位，印布、护封和镇纸保持相对位置。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const SHOP := 111
const JACKETS := 112
const STAMP := "263944"
const GILT := "ffdb8e"
var _table
var _weight: Node3D


func _init(table):
	_table = table
	hide()


static func active(index: int, _local: float) -> bool:
	return index == SHOP or index == JACKETS


func _prepare():
	global_transform = _table.global_transform
	var w := Workshop.new()
	for key in ["stamp", "gilt", "twine"]:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color({"stamp":STAMP, "gilt":GILT, "twine":"b19163"}[key])
		mat.roughness = .91
		w._mats[key] = mat
	_sack(w)
	_jacket(w, false)
	_jacket(w, true)
	# 原台上的镇纸还要单独拍供述。只移动这份共用网格的副本。
	_weight = _table._set.weight.duplicate(0)
	_weight.name = "Recovered"
	add_child(_weight)
	_weight.position = Vector3(0., .086, 0.)
	_weight.show()


func _sack(w):
	var cloth: Node3D = w.group(self, "Bookshop")
	# 经线和纬线交替浮起，近景下沿布袋褶皱一起转向。
	var weave := Image.create(16, 16, false, Image.FORMAT_L8)
	for i in 16:
		for j in 16:
			var yarn := i if (i < 8) == (j < 8) else j
			var v := .88 - .095 * cos((yarn + .5) * PI / 4.) - .02 * cos((i + j) * PI)
			weave.set_pixel(i, j, Color(v, v, v))
	weave.generate_mipmaps()
	var linen := StandardMaterial3D.new()
	linen.albedo_color = Color("d8be8c")
	linen.roughness = .98
	linen.albedo_texture = ImageTexture.create_from_image(weave)
	weave.bump_map_to_normal_map(1.3)
	linen.normal_enabled = true
	linen.normal_texture = ImageTexture.create_from_image(weave)
	linen.normal_scale = .45
	linen.uv1_scale = Vector3(58., 61., 1.)
	w._mats["linen"] = linen
	w.mesh(cloth, _grid(Vector2(-2.48, -1.32), Vector2(1.12, 1.32), _linen), "linen")
	for x in [-2.375, -2.335]:
		for n in 46:
			var z := -1.305 + n * .057
			w.line(cloth, "twine", _linen(x,z) + Vector3.UP * .003,
				_linen(x,z+.035) + Vector3.UP * .003, .004)
	# 印章只露出开卷图记和「书店」，剧本未给出店号。
	var print_block: Node3D = w.group(cloth, "Stamp", Vector3(-1.69, .044, 0.))
	for radius in [.513, .545]:
		var edge: Node3D = w.ring(print_block, "stamp", Vector3.ZERO, radius, .006 if radius < .53 else .012)
		edge.scale.y = .22
	for signum in [-1., 1.]:
		var a := Vector2(0., -.095)
		for p in [Vector2(.084,-.142), Vector2(.24,-.161), Vector2(.24,-.331),
				Vector2(.086,-.303), Vector2(0.,-.25), Vector2(0.,-.095)]:
			_stroke(w, print_block, "stamp", a, p * Vector2(signum, 1.), .014)
			a = p * Vector2(signum, 1.)
		_stroke(w, print_block, "stamp", Vector2(0.,-.052), Vector2(signum*.285,-.105), .014)
		_stroke(w, print_block, "stamp", Vector2(signum*.285,-.105), Vector2(signum*.285,-.258), .014)
	_type(w, print_block, "BOOKSHOP", .145, .139, STAMP)


func _linen(x: float, z: float) -> Vector3:
	var loose := smoothstep(.55,.69,Vector2(x+1.69,z).length()) * (1. - smoothstep(-1.21,-1.07,x))
	var cord := exp(-absf(x+2.43)*24.)
	var wave := sin(17.*z + 6.*x + sin(z*7.)) + .42 * cos(32.*z - 12.*x)
	var y := .042 + loose * (.023 * wave + .076 * cord + .019 * sin(9.*x + z*4.) + .021)
	var hem := smoothstep(1.24,1.32,absf(z))
	return Vector3(x + loose * .019 * wave, y + hem * .008, z + hem * .022 * sin(6.*x))


func _jacket(w, inner: bool):
	var sheet: Node3D = w.group(self, "Inner" if inner else "Outer")
	sheet.rotation.y = -.065 if inner else .072
	sheet.position = Vector3(0., .086 if inner else .055, -.64 if inner else -1.53)
	var stock: StandardMaterial3D = w._mats.green.duplicate()
	stock.albedo_color = Color("16483d")
	stock.roughness = .84
	stock.cull_mode = BaseMaterial3D.CULL_DISABLED
	w._mats["jacket"] = stock
	w.mesh(sheet, _grid(Vector2(-.94,0.), Vector2(2.51,2.25), _fold.bind(inner)), "jacket")
	# 与初版一致的绿底、金线和六枝雪花。勒口向外翻开，书脊折线靠近镇纸。
	var panel: Node3D = w.group(sheet, "WinterGarden", Vector3(1.56,.002,0.))
	for width in [.552,.584]:
		var margin := .123 if width < .56 else .091
		for side in [-1.,1.]:
			_stroke(w, panel, "gilt", Vector2(width*side,margin), Vector2(width*side,2.25-margin), .006)
			var z := margin if side < 0. else 2.25-margin
			_stroke(w, panel, "gilt", Vector2(-width,z), Vector2(width,z), .006)
	for side in [-1.,1.]:
		_stroke(w, panel, "gilt", Vector2(.146*side,.302), Vector2(.418*side,.302), .006)
	var center := Vector2(0.,.302)
	for i in 6:
		var twig := Vector2.UP.rotated(i*PI/3.)
		_stroke(w, panel, "gilt", center, center+twig*.109, .009)
		for side in [-1.,1.]:
			var joint := center + twig*.053
			_stroke(w, panel, "gilt", joint, joint+twig.rotated(side*.82)*.043, .007)
	_type(w, panel, "Winter Garden", .595, .121, GILT)


func _fold(x: float, z: float, inner: bool) -> Vector3:
	# 被镇纸压平的一段留在桌面，两侧沿包裹压痕隆起，松开的纸角仍有回卷。
	var ridge := maxf(0., 1. - absf(absf(x)-.747) / .207)
	var y := ridge * (.19 if inner else .024) * (.88 + .12 * sin(z*5.))
	var flap := maxf(0., x - 2.177)
	y += flap * (.39 if inner else .18) + flap*flap * (z-.83) * .49
	y += maxf(0., -x-.786) * (.72 if inner else .115)
	y += maxf(0., .076-z) * (.44 if inner else .23)
	return Vector3(x,y,z)


func _grid(lo: Vector2, hi: Vector2, sample: Callable) -> ArrayMesh:
	var mesh := SurfaceTool.new()
	mesh.begin(Mesh.PRIMITIVE_TRIANGLES)
	const NX := 144
	const NZ := 96
	for j in NZ+1:
		for i in NX+1:
			var uv := lo + (hi-lo) * Vector2(float(i)/NX, float(j)/NZ)
			mesh.set_uv(uv)
			mesh.add_vertex(sample.call(uv.x,uv.y))
			if i and j:
				var n := j*(NX+1)+i
				for k in [n-NX-2, n-NX-1, n, n-NX-2, n, n-1]:
					mesh.add_index(k)
	mesh.generate_normals()
	mesh.generate_tangents()
	return mesh.commit()


func _stroke(w, parent, ink: String, a: Vector2, b: Vector2, width: float):
	var p := (a+b)*.5
	var mark: MeshInstance3D = w.block(parent, ink, Vector3(p.x,0.,p.y), Vector3(a.distance_to(b),.001,width))
	mark.rotation.y = -(b-a).angle()
	mark.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _type(w, parent, words: String, z: float, size: float, ink: String):
	var label: Label3D = w.lettering(parent, words, Vector3(0.,.002,z), size, ink)
	label.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC


func compose(rig, cast, _acting, _scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if not active(index, seconds - float(cut.start) / 30.):
		conceal()
		return false
	_table.show_insert("weight", 0., seconds, rig)
	_table._set.weight.hide()
	if not _weight:
		_prepare()
	show()
	cast.hide()
	_frame(rig.lens, index == SHOP)
	return true


func _frame(camera: Camera3D, cloth: bool):
	var aim := to_global(Vector3(-.975,.142,.035) if cloth else Vector3(.74,.13,-.178))
	var width := 3.58 if cloth else 4.23
	var radius := width * 1.455
	var viewport := camera.get_viewport().get_visible_rect().size
	var height := width / minf(viewport.aspect(), _table.ASPECT)
	camera.fov = rad_to_deg(2. * atan(height * .5 / radius))
	var axis := Vector3.BACK.rotated(Vector3.RIGHT, -deg_to_rad(53. if cloth else 59.))
	axis = axis.rotated(Vector3.UP, deg_to_rad(2. if cloth else 4.))
	camera.look_at_from_position(aim + axis * radius, aim)
	var glass := camera.attributes as CameraAttributesPractical
	glass.dof_blur_far_distance = radius + width * .16
	glass.dof_blur_near_distance = radius - width * .14


func conceal():
	if visible:
		hide()
		if is_instance_valid(_table):
			_table.conceal()


func _exit_tree():
	conceal()
