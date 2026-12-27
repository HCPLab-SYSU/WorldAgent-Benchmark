extends RefCounted

# 一套灯光下，分开处理吸光的呢面、提花绒、缎带和棉质礼服衬衫。
# 正片与补片共用同一把米尺，保持翻领和覆肩的格距。
enum Cloth { TWEED, DAMASK, SERGE, SATIN, PIQUE }
const PANELS := {
	"Tobacco wool": Cloth.TWEED, "Wool binding": Cloth.TWEED, "Under collar": Cloth.TWEED,
	"Ruby satin": Cloth.DAMASK, "velvet": Cloth.DAMASK,
	"Tailcoat": Cloth.SERGE,
	"Imperial silk": Cloth.SATIN, "Wine twill": Cloth.SATIN, "Ox-blood silk": Cloth.SATIN,
	"Silk bow": Cloth.SATIN, "Silk band": Cloth.SATIN, "Satin roll": Cloth.SATIN,
	"Marcella": Cloth.PIQUE, "Collar fold": Cloth.PIQUE,
}
const COATS := {"detective": Cloth.TWEED, "pianist": Cloth.DAMASK, "butler": Cloth.SERGE}

# 从未变形的裁片估计经纬投影覆盖率。肩侧和袖底近平行于投影方向时，
# 逐渐让位给侧向纱线，避免一根竖线拉宽到整片袖子。运动时纹理仍锁在原衣上。
const LOOM := """
float weave_coverage(vec3 rest, vec2 plane) {
	vec3 surface = cross(dFdx(rest), dFdy(rest));
	vec2 dx = dFdx(plane);
	vec2 dy = dFdy(plane);
	float ratio = abs(dx.x * dy.y - dx.y * dy.x) / max(length(surface), 1.e-10);
	return smoothstep(.14, .52, ratio);
}

// 细纱起伏按当前变形后的表面求梯度。仅近处纱线参与法线，远处用粗糙度表现布面。
vec3 woven_normal(vec3 point, vec3 normal, vec2 threads, float coverage, float depth) {
	vec3 dx = dFdx(point);
	vec3 dy = dFdy(point);
	vec3 tx = cross(dy, normal);
	vec3 ty = cross(normal, dx);
	float area = dot(dx, tx);
	// 先分别求导再按投影覆盖率混合，避免对屏幕导数再次求导。
	vec2 weights = vec2(1. - coverage, coverage) * depth;
	vec3 slope = (tx * dot(dFdx(threads), weights) + ty * dot(dFdy(threads), weights))
		* sign(area) / max(abs(area), 1.e-10);
	float near_weight = 1. - smoothstep(.0011, .0045, max(length(dx), length(dy)));
	return normalize(normal - near_weight * slope / max(1., length(slope) * 9.));
}
"""

const FABRIC := """
shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;
""" + LOOM + """
uniform sampler2D fibers : filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D cut_positions : filter_nearest, repeat_disable;
uniform sampler2D garment : source_color, filter_linear_mipmap_anisotropic;
uniform sampler2D folds : hint_normal, filter_linear_mipmap_anisotropic;
uniform vec4 dye : source_color;
uniform bool from_atlas;
uniform bool scarf;
uniform bool bow_band;
uniform int cloth;
varying vec3 cut;

void vertex() {
	// 蒙皮后的 VERTEX 已经随步态变化。取原裁片的坐标，纹路才会跟着袖口和裙摆。
	cut = texelFetch(cut_positions, ivec2(VERTEX_ID % 256, VERTEX_ID / 256), 0).xyz;
	if (scarf) {
		// 围巾背面的折边包住后颈下缘。前襟和结头保持原位。
		float nape = smoothstep(.012, .075, -cut.z) * smoothstep(1.621, 1.666, cut.y);
		VERTEX.y += .018 * nape;
	} else if (cloth == 0 && from_atlas) {
		// 沿倒 V 形覆肩收进底衣。避开侧缝、腰带和袖片。
		float x = abs(cut.x);
		float yoke = smoothstep(.09, .135, -cut.z) * (1. - smoothstep(.154, .19, x));
		yoke *= smoothstep(1.292, 1.325, cut.y - .5 * x);
		yoke *= 1. - smoothstep(1.55, 1.592, cut.y + .14 * x);
		VERTEX.z += .0018 * yoke;
	} else if (cloth == 4) {
		// 管家的领座、双道滚边和翼领共用胸骨，按原裁片位置同时提起前中，
		// 让领座盖过颈根下的深色里布，侧后方和袖口保持原高。
		float front = 1. - smoothstep(.009, .057, abs(cut.x - .129));
		float rise = smoothstep(1.578, 1.602, cut.y) * smoothstep(-.144, -.095, cut.z);
		VERTEX.y += .009 * front * rise;
	} else if (bow_band) {
		// 缎带绕过领座，顶边收入结心下方。结心最深处在 -51 mm，保留它的原形。
		float wrap = smoothstep(.051, .054, -cut.z);
		VERTEX.y -= .008 * wrap * smoothstep(1.553, 1.578, cut.y);
	}
}

// 超过像素可分辨的频率时，分别淡去织线、暗格和大花。
float visibility(vec2 repeat_count) {
	vec2 w = fwidth(repeat_count);
	return 1.0 - smoothstep(.18, .52, max(w.x, w.y));
}

float check_line(float x, float width, float aa) {
	return 1.0 - smoothstep(width, width + aa, abs(fract(x + .5) - .5));
}

float herringbone(vec2 p) {
	vec2 warp = p * vec2(44., 243.);
	float wave = abs(fract(warp.x) - .5);
	float thread = cos(TAU * (warp.y + wave * 4.0));
	return thread * visibility(vec2(warp.x * 4., warp.y));
}

// 四瓣花心和两侧折叶，隔行错半格。以同色深浅和粗糙度差表现提花。
float damask(vec2 p) {
	vec2 period = p / vec2(.051, .059);
	float fade = visibility(period * 2.4);
	period.x += .5 * mod(floor(period.y + .5), 2.);
	vec2 q = abs(fract(period + .5) - .5);
	vec2 leaf = vec2(q.x + q.y - .39, q.x - q.y);
	float pair = 1. - smoothstep(.84, 1., length(leaf * vec2(11., 4.5)));
	vec2 axis = vec2(min(q.x, q.y), max(q.x, q.y) - .13);
	float petal = 1. - smoothstep(.83, 1., length(axis * vec2(15., 7.2)));
	float stem = 1. - smoothstep(.018, .042, abs(q.x + q.y - .47));
	return (max(pair, petal) + .38 * stem - .28) * fade;
}

void fragment() {
	vec3 color = dye.rgb * COLOR.rgb;
	vec3 source = vec3(1.);
	if (from_atlas) {
		source = texture(garment, UV).rgb;
		NORMAL_MAP = texture(folds, UV).rgb;
		NORMAL_MAP_DEPTH = .65;
		color = source;
	}
	vec2 p = vec2(cut.x + .46 * cut.z, cut.y);
	// 毫米级纱结打散规则的织纹，近景分出斜纹与绒毛，远景交给缩小贴图。
	float coverage = weave_coverage(cut, p);
	float yarn = texture(fibers, (p + vec2(.42, -.61) * cut.z) * vec2(3.5, 12.)).r - .5;
	float across = texture(fibers, vec2(cut.z - .46 * cut.x, cut.y + .35 * cut.x) * vec2(3.5, 12.)).r - .5;
	vec2 threads = vec2(across, yarn);
	yarn = mix(across, yarn, coverage);
	float weave = herringbone(p) * coverage;
	float cloth_weight = 1.;
	float grazing = 1. - clamp(dot(NORMAL, VIEW), 0., 1.);
	float nap = grazing * grazing;
	SPECULAR = .24;
	RIM_TINT = .88;
	if (cloth == 0) {
		float wool = from_atlas ? smoothstep(.079, .32, source.r) : 1.;
		cloth_weight = wool;
		if (from_atlas) {
			color *= mix(vec3(.689), vec3(.547, .402, .254), wool);
		}
		vec2 grid = p / .047;
		vec2 aa = max(fwidth(grid), vec2(.009));
		vec2 bars = vec2(check_line(grid.x, .043, aa.x), check_line(grid.y, .043, aa.y));
		float light = check_line(grid.x + .096, .012, aa.x) + check_line(grid.y + .096, .012, aa.y);
		float tartan = (.082 * light - .137 * (bars.x + bars.y)) * visibility(grid * 1.6) * coverage;
		color *= 1. + wool * (tartan + .083 * weave + .294 * yarn + .115 * nap);
		ROUGHNESS = mix(.57, .797 - .046 * weave - .113 * yarn, wool);
		RIM = .105 * wool;
	} else if (cloth == 1) {
		float glove = from_atlas ? smoothstep(.105, .35, source.g / (source.r + .001)) : 0.;
		cloth_weight = 1. - glove;
		if (from_atlas) {
			vec3 ivory = vec3(.934, .824, .663) * (.158 + dot(source, vec3(.25, .52, .23)));
			color = mix(source * vec3(.585, .47, .664), ivory, glove);
			NORMAL_MAP_DEPTH = .46;
		}
		float jacquard = damask(p) * (1. - glove) * coverage;
		color *= 1. + .205 * jacquard + .048 * weave + .196 * yarn;
		color *= 1. + vec3(.28, .18, .22) * nap * (1. - glove);
		ROUGHNESS = .665 - .12 * jacquard - .118 * yarn;
		SPECULAR = .205 + .062 * jacquard;
		RIM = .24 * (1. - glove);
	} else if (cloth == 2) {
		// 深靛毛料留出细竖条，托盘手套和白衬衫不染色。
		float suit = 1. - smoothstep(.027, .105, color.r);
		cloth_weight = suit;
		float stripe = p.x * 66.;
		float pin = check_line(stripe, .022, max(.015, fwidth(stripe))) * visibility(vec2(stripe));
		color = mix(color, color * vec3(.95, 1.01, 1.16) + vec3(.0019, .0026, .0047), suit);
		color *= 1. + suit * (.265 * pin * coverage + .082 * weave + .201 * yarn);
		ROUGHNESS = .785 - suit * (.12 * yarn + .04 * weave);
		SPECULAR = .175;
		RIM = .084 * suit;
	} else if (cloth == 3) {
		// 缎带的折面比呢料更亮，丝光只出现在掠射角。
		color *= 1. + .059 * weave + .201 * yarn + .245 * nap;
		ROUGHNESS = .552 - .06 * nap - .145 * yarn;
		SPECULAR = .271;
		RIM = .094;
	} else {
		vec2 ribs = p * vec2(126., 187.);
		float pique = cos(TAU * ribs.x) * cos(TAU * ribs.y) * visibility(ribs) * coverage;
		color *= 1. + .076 * pique + .092 * yarn;
		// 翼领压在领座上。沿内折边和领结上缘逐渐减弱反光，避免两层白布粘成平面。
		float x = abs(cut.x - .129);
		float front = smoothstep(-.109, -.072, cut.z);
		float fold = .008 + .013 * clamp((1.6 - cut.y) / .023, 0., 1.);
		float shade = (1. - smoothstep(.0, .008, abs(x - fold))) * smoothstep(1.565, 1.58, cut.y)
			* (1. - smoothstep(1.596, 1.604, cut.y));
		float under = (1. - smoothstep(.015, .062, x)) * (1. - smoothstep(.0, .016, abs(cut.y - 1.568)));
		color *= 1. - front * (.145 * shade + .16 * under);
		ROUGHNESS = .725;
		RIM = .036;
	}
	float relief = cloth == 3 ? .00009 : .00024;
	NORMAL = woven_normal(VERTEX, NORMAL, threads, coverage, relief * cloth_weight);
	ALBEDO = color;
}
"""

static var _fabric: Shader
static var _fibers: ImageTexture


static func thread_map() -> ImageTexture:
	# 单张灰度纱线图由全体演员共享，使用局部固定种子，避免影响其他随机序列。
	if not _fibers:
		var rng := RandomNumberGenerator.new()
		rng.seed = 1877
		var data := PackedByteArray()
		data.resize(128 * 128)
		for i in data.size():
			data[i] = rng.randi() & 255
		var image := Image.create_from_data(128, 128, false, Image.FORMAT_R8, data)
		image.generate_mipmaps()
		_fibers = ImageTexture.create_from_image(image)
	return _fibers


static func _pattern(mesh: Mesh, surface: int) -> ImageTexture:
	# 不改原网格的顶点色、UV、蒙皮与形态键。每个顶点保存一个原始位置。
	var points: PackedVector3Array = mesh.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX]
	var height := ceili(points.size() / 256.0)
	points.resize(256 * height)
	var image := Image.create_from_data(256, height, false, Image.FORMAT_RGBF, points.to_byte_array())
	return ImageTexture.create_from_image(image)


# 管家胸片和立领共用 Marcella 表面。原胸片的上沿高 1585 mm，正中突出
# 领座约 3 mm。按胸片末段的等高横列内收，避开同一高度附近的弧形领座。
# 在绑定姿态下改一次，保留原骨权、顶点色和索引，动作时两层仍共用胸骨。
static func _tuck_shirt(mesh: MeshInstance3D) -> void:
	var source := mesh.mesh
	if source.get_surface_count() != 1 or source.get_blend_shape_count() != 0:
		return
	var arrays := source.surface_get_arrays(0)
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var rows := [1.57766, 1.58119, 1.58337, 1.585]
	var offsets := [.002, .005, .008, .011]
	var indices := [[], [], [], []]
	for i in points.size():
		var p := points[i]
		if p.y < 1.577 or p.y > 1.586 or absf(p.x - .129) > .073 or p.z < -.115:
			continue
		for row in rows.size():
			if absf(p.y - rows[row]) < .00001:
				indices[row].append(i)
	# 精修版每行 41 针。新裁片或其他款式不能沿用这组尺寸。
	for line in indices:
		if line.size() != 41:
			return
	for row in rows.size():
		for i in indices[row]:
			points[i].z -= offsets[row]
	arrays[Mesh.ARRAY_VERTEX] = points
	var shirt := ArrayMesh.new()
	shirt.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	shirt.surface_set_material(0, source.surface_get_material(0))
	mesh.mesh = shirt


# 翼领只有外沿和下沿带滚边。从原内沿的十个针脚向领座反折一层窄边，
# 侧面能看见厚度，俯视时不会透过两层白布的间隙看见领带。共用原绘制表面。
static func _face_wings(mesh: MeshInstance3D) -> void:
	var source := mesh.mesh
	if source.get_surface_count() != 1 or source.get_blend_shape_count() != 0:
		return
	var arrays := source.surface_get_arrays(0)
	for slot in range(Mesh.ARRAY_TANGENT, Mesh.ARRAY_BONES):
		if arrays[slot] != null:
			return
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = arrays[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = arrays[Mesh.ARRAY_WEIGHTS]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	if bones.size() != points.size() * 4 or weights.size() != bones.size():
		return
	for side in [-1., 1.]:
		var previous := -1
		for row in 10:
			var t := row / 9.
			var target := Vector3(.129 + side * (.008 + .013 * t), 1.6 - .023 * t, -.068 + .009 * t)
			var stitch := -1
			for i in points.size():
				if points[i].distance_squared_to(target) < .00005 * .00005:
					stitch = i
					break
			if stitch < 0:
				return
			var rim := points.size()
			points.append(points[stitch] + Vector3(-.0008 * side, 0., -.009))
			normals.append(Vector3(-.86 * side, -.46, .23).normalized())
			for j in range(stitch * 4, stitch * 4 + 4):
				bones.append(bones[j])
				weights.append(weights[j])
			if row > 0:
				var quad := PackedInt32Array([previous, stitch, rim - 1, rim - 1, stitch, rim])
				if side < 0.:
					quad.reverse()
				indices.append_array(quad)
			previous = stitch
	arrays[Mesh.ARRAY_VERTEX] = points
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_BONES] = bones
	arrays[Mesh.ARRAY_WEIGHTS] = weights
	arrays[Mesh.ARRAY_INDEX] = indices
	var wings := ArrayMesh.new()
	wings.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	wings.surface_set_material(0, source.surface_get_material(0))
	mesh.mesh = wings


static func bind(mesh: MeshInstance3D, surface: int, mat: StandardMaterial3D, id: String) -> void:
	if not COATS.has(id):
		return
	var tag := mat.resource_name
	var atlas := tag == "Material_0" and mat.albedo_texture != null
	if not atlas and not PANELS.has(tag):
		return
	if id == "butler" and tag == "Marcella" and mesh.name.begins_with("Chest"):
		_tuck_shirt(mesh)
	elif id == "butler" and tag == "Collar fold" and mesh.name.begins_with("Chest"):
		_face_wings(mesh)
	if not _fabric:
		_fabric = Shader.new()
		_fabric.code = FABRIC
	var fabric := ShaderMaterial.new()
	fabric.shader = _fabric
	fabric.resource_name = tag
	fabric.set_shader_parameter("fibers", thread_map())
	fabric.set_shader_parameter("cut_positions", _pattern(mesh.mesh, surface))
	fabric.set_shader_parameter("cloth", COATS[id] if atlas else PANELS[tag])
	fabric.set_shader_parameter("dye", mat.albedo_color)
	fabric.set_shader_parameter("scarf", tag == "Wine twill" and mesh.name.begins_with("ChestWrap"))
	fabric.set_shader_parameter("bow_band", id == "butler" and tag == "Silk band")
	fabric.set_shader_parameter("from_atlas", atlas)
	if atlas:
		fabric.set_shader_parameter("garment", mat.albedo_texture)
		fabric.set_shader_parameter("folds", mat.normal_texture)
	mesh.set_surface_override_material(surface, fabric)
