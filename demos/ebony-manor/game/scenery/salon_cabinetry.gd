extends RefCounted
## 会客室的活动家具与摆件。坐标取自 baseline/props.py 和 Furnish 的米制装配点。

const DESK := Transform3D(Basis(Vector3.UP, -.72), Vector3(3.32, 0, .844))
const TABLE := Transform3D(Basis(Vector3.UP, deg_to_rad(-6.)), Vector3(-1.866, 0, -.476))

var _brass := SurfaceTool.new()
var _box := BoxMesh.new()
var _bead := SphereMesh.new()
var _ring := TorusMesh.new()


static func leaded_glass() -> ShaderMaterial:
	# 沿原灯罩十四条铜肋展开玻璃，按每瓣的真实下垂量对齐珐琅边。
	var finish := ShaderMaterial.new()
	var shader := Shader.new()
	shader.code = """
shader_type spatial;
render_mode cull_disabled;
uniform float lit = 1.0;
varying vec3 pane;
void vertex() {
	pane = VERTEX - vec3(3.999794, 1.375, 1.301892);
}
float seam(float d) {
	float aa = clamp(fwidth(d), .001, .08);
	return 1.0 - smoothstep(.011 - aa*.5, .011 + aa*.5, abs(d));
}
void fragment() {
	float phase = (atan(pane.x,pane.z) + .72) * 14.0 / TAU;
	float u = fract(phase) - .5;
	float h = pane.y / .214;
	float y = h + .266*cos(PI*u)*pow(1.0-clamp(h,0.,1.), 2.55);
	float x = abs(u);
	float arch = y - .90 + 1.12*x*x;
	float wing = y - .58 + 1.47*x*x;
	float jewel = length(vec2(u*1.75,(y-.403)*1.5)) - .137;
	float line = max(max(seam(arch), seam(wing)), max(seam(jewel), seam(y-.12)));
	vec3 color = mix(vec3(.016,.175,.163), vec3(.043,.395,.288),y);
	if (arch>0.) color = vec3(.025,.197,.221);
	if (wing<0.) color = vec3(.036,.265,.216);
	if (y<.12) color = vec3(.492,.287,.077);
	if (jewel<0.) color = vec3(.88,.545,.143);
	float grain = sin(183.*pane.x + 87.*pane.z + 3.*sin(104.*pane.y));
	color *= 1. + .058*grain + .041*sin(448.*pane.y+grain*3.);
	ALBEDO = mix(color*.57,vec3(.13,.066,.028),line);
	ROUGHNESS = mix(.24,.43,line);
	METALLIC = .12+.54*line;
	EMISSION = color*lit*(1.-line)*(.53+.27*(1.-h));
}
"""
	finish.shader = shader
	return finish


func fit(stage: Node3D, furniture):
	var sofa: Node3D = furniture.book["sofa"]
	_bead.radial_segments = 10
	_bead.rings = 5
	_ring.rings = 28
	_ring.ring_segments = 6
	_ring.inner_radius = .88
	_ring.outer_radius = 1.
	_brass.begin(Mesh.PRIMITIVE_TRIANGLES)
	_chess_table(stage, sofa)
	_writing_desk()
	_cushion(stage, sofa.get_parent().transform)
	furniture.north.append(_bouquets(stage))
	var metal := StandardMaterial3D.new()
	metal.albedo_color = Color("#d49a50")
	metal.roughness = .34
	metal.metallic = .65
	_brass.set_material(metal)
	_mount(stage, _brass.commit(), "Ormolu")


func _mount(stage: Node3D, mesh: Mesh, title: String) -> MeshInstance3D:
	var item := MeshInstance3D.new()
	item.name = title
	item.mesh = mesh
	stage.add_child(item)
	return item


func _trim(frame: Transform3D, center: Vector3, size: Vector3, shape: Mesh, yaw := 0.):
	var t := Transform3D(Basis(Vector3.UP, yaw).scaled_local(size), center)
	_brass.append_from(shape, 0, frame * t)


func _chess_table(stage: Node3D, sofa: Node3D):
	# 木框顶高 .426，凹槽底 .4017。皮包衬板托住棋盘，左侧书册另垫四只包角。
	var leather := StandardMaterial3D.new()
	leather.albedo_color = Color("22554e")
	leather.roughness = .59
	leather.uv1_scale = Vector3(4., 4., 1.)
	for part in sofa.find_children("*", "MeshInstance3D", true, false):
		var hide := part.get_active_material(0) as StandardMaterial3D
		if hide and hide.normal_texture:
			leather.normal_enabled = true
			leather.normal_texture = hide.normal_texture
			leather.normal_scale = .61
	var pad := BoxMesh.new()
	pad.size = Vector3(.893, .0245, .893)
	pad.material = leather
	var insert := _mount(stage, pad, "Skiver")
	insert.transform = TABLE.translated_local(Vector3.UP * .41375)
	for i in 4:
		var side := TABLE.rotated_local(Vector3.UP, i * PI / 2.)
		for w in [.434, .420]:
			_trim(side, Vector3(0, .42625, w), Vector3(w * 2., .001, .0028), _box)
		_trim(side, Vector3(0, .4264, .427), Vector3(.014, .0013, .014), _box, PI / 4.)
		var corner := side.translated_local(Vector3(.378, .4266, .378))
		_trim(corner, Vector3.ZERO, Vector3(.028, .012, .028), _ring)
		for k in 8:
			var a := k * PI / 4.
			_trim(corner, Vector3(sin(a), 0, cos(a)) * .014, Vector3(.006, .0015, .015), _bead, a)
		for s in [-1., 1.]:
			for j in 5:
				var x: float = (.298 - .025*j) * s
				_trim(side, Vector3(x, .4265, .407), Vector3(.012, .0016, .023), _bead, -.92*s)
	var book := Transform3D(Basis(Vector3.UP, .219), Vector3(-2.177, .428, -.345))
	for x in [-.069, .069]:
		for z in [-.092, .092]:
			_trim(book, Vector3(x, 0, z), Vector3(.026, .0045, .028), _box)
	var cover := Transform3D(Basis(Vector3.UP, .054), Vector3(-2.182, .559, -.348))
	for x in [-.072, .072]:
		for z in [-.095, .095]:
			_trim(cover, Vector3(x, 0, z), Vector3(.018, .0035, .022), _box)
			_trim(cover, Vector3(x, .002, z), Vector3(.006, .0015, .006), _bead)
	for k in 16:
		var a := k * TAU / 16.
		var leaf := Vector3(.037 * sin(a), 0, .011 + .043 * cos(a))
		_trim(cover, leaf, Vector3(.005, .0009, .015), _bead, a + .97)


func _writing_desk():
	# 四只扁圆脚托和一对架笔叉均与原木件交叠少许，避免侧看露出缝隙。
	for x in [-.969, .969]:
		for z in [-.395, .395]:
			_trim(DESK, Vector3(x, .016, z), Vector3(.128, .017, .128), _bead)
			_trim(DESK, Vector3(x, .011, z), Vector3(.057, .063, .057), _ring)
	for t in [.21, .79]:
		var p := Vector3(.394, .847, .175).lerp(Vector3(.55, .847, .268), t)
		_trim(DESK, p + Vector3.UP * .004, Vector3(.053, .005, .053), _bead)
		_trim(DESK, p + Vector3.UP * .033, Vector3(.015, .031, .015), _bead)
		_trim(DESK, p + Vector3.UP * .057, Vector3(.031, .006, .031), _bead)


func _cushion(stage: Node3D, seat: Transform3D):
	# 靠垫用双面缝合的格网，四周收边，中间以钮扣拉紧。座面在局部 .47 米。
	var frame := seat * Transform3D(Basis.from_euler(Vector3(-.38, .17, -.055)), Vector3(-.491, .617, -.041))
	var cloth := SurfaceTool.new()
	cloth.begin(Mesh.PRIMITIVE_TRIANGLES)
	const STEPS := 28
	for face: int in [1, -1]:
		var start := 0 if face == 1 else (STEPS+1)*(STEPS+1)
		for j in STEPS+1:
			for i in STEPS+1:
				var u := (2.*i/STEPS-1.) * face
				var v := 1.-2.*j/STEPS
				var puff := pow(maxf(0., (1.-u*u)*(1.-v*v)), .52)
				var tuft := exp(-19.*(u*u+v*v))
				var ripple := sin(28.*u + 3.*v)*pow(v, 6.) + sin(26.*v-u)*pow(u, 6.)
				var x := u*(.208+.018*v*v)
				var y := v*(.16+.012*u*u)
				var z := face*puff*(.098-.047*tuft+.012*ripple)
				# 两层金线包边，深碧菱纹只在绒面中部延续。
				var edge := mini(mini(i,j), mini(STEPS-i,STEPS-j))
				var diamond := (i+j)%4 == 0 or (i-j)%4 == 0
				var dye := Color("35615c") if diamond else Color("123938")
				if edge == 0 or edge == 2:
					dye = Color("d2a464") if not edge else Color("916838")
				cloth.set_color(dye)
				cloth.add_vertex(Vector3(x,y,z))
				if i and j:
					var n := start + j*(STEPS+1) + i
					for k in [n-STEPS-2, n-STEPS-1, n, n-STEPS-2, n, n-1]:
						cloth.add_index(k)
	cloth.generate_normals()
	var velvet := StandardMaterial3D.new()
	velvet.vertex_color_use_as_albedo = true
	velvet.vertex_color_is_srgb = true
	velvet.roughness = .88
	velvet.rim_enabled = true
	velvet.rim = .24
	velvet.rim_tint = .92
	cloth.set_material(velvet)
	_mount(stage, cloth.commit(), "SilkCushion").transform = frame
	_trim(frame, Vector3(0, 0, .055), Vector3(.026, .012, .013), _bead)


func _bouquets(stage: Node3D) -> MeshInstance3D:
	# 两束白花沿用原瓶口。每叶中脉略高，两侧叶片随外伸距离卷曲。
	var sprigs := SurfaceTool.new()
	sprigs.begin(Mesh.PRIMITIVE_TRIANGLES)
	var index := 0
	for x: float in [-3.12, 3.17]:
		var neck := Vector3(x, 1.308, -3.36)
		for k in 15:
			var a := 2.4*k + x
			var reach := Vector3(sin(a)*.222, .147 + .103*sin(3.7*a), cos(a)*.15)
			var across := Vector3(cos(a), .24*sin(a*4.), -sin(a))
			var green := Color("507046") if k%2 else Color("758751")
			for i in 9:
				var t := i / 8.
				var mid := neck + reach*t + Vector3.UP*.094*sin(PI*t)
				var width := .023*sin(t*PI) + .001
				for s: int in [-1, 0, 1]:
					sprigs.set_color(green if s == 0 else green.darkened(.55))
					sprigs.add_vertex(mid + (across*s - Vector3.UP*.34*absf(s))*width)
					if i and s > -1:
						for n in [-4,-3,0,-4,0,-1]:
							sprigs.add_index(index+n)
					index += 1
	sprigs.generate_normals()
	var leaves := StandardMaterial3D.new()
	leaves.vertex_color_use_as_albedo = true
	leaves.vertex_color_is_srgb = true
	leaves.cull_mode = BaseMaterial3D.CULL_DISABLED
	leaves.roughness = .56
	sprigs.set_material(leaves)
	return _mount(stage, sprigs.commit(), "NorthFoliage")
