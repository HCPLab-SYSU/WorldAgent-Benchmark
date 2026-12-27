extends RefCounted

const Wardrobe = preload("res://actors/wardrobe.gd")
const FaceFinish = preload("res://actors/face/finish.gd")

# 仅适用于共用这套 UV 的头部。按各自的头发范围区分鬓角、眉弓和面颊，
# 眼球、牙齿、嘴唇各有独立区域，沿用原有的表情、眼神及口型形态键。
const ENSEMBLE := "res://actors/ensemble_fabric.gd"
const PORTRAITS := {
	"f007_head": 0, "m004_head": 1, "m005_head": 2,
	"m015_head": 3, "m012_head": 4, "m009_head": 5, "m016_head": 6,
	"f005_head": 6, "f004_head": 6, "f009_head": 6, "m003_head": 6, "m027_head": 6,
}
const PORTRAIT := """
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;
uniform sampler2D pigment : source_color, filter_linear_mipmap_anisotropic;
uniform int sitter;
uniform vec2 eye_surface = vec2(.285, .39);

float oval(vec2 uv, vec2 center, vec2 radius) {
	vec2 v = (uv - center) / radius;
	return 1. - smoothstep(.12, 1., dot(v, v));
}

void fragment() {
	vec3 c = texture(pigment, UV).rgb;
	vec2 cheek_uv = vec2(abs(UV.x - .5), UV.y);
	// 两颗眼球共用一块虹膜。远景按每像素覆盖范围逐渐收回虹膜细节及尖锐高光。
	vec2 iris_uv = (UV - vec2(.2632, .932)) / .0169;
	float radius = length(iris_uv);
	float eye = 1. - smoothstep(2.55, 3.28, radius);
	float footprint = length(fwidth(iris_uv));
	float focus = 1. - smoothstep(.16, .68, footprint);
	float aa = clamp(.52 * fwidth(radius), .044, .28);
	float mouth = smoothstep(.598, .655, UV.y) * (1. - smoothstep(.195, .246, UV.x)) * (1. - eye);
	float value = dot(c, vec3(.22, .65, .13));
	float dark = (1. - smoothstep(.024, .115, value)) * (1. - smoothstep(.17, .26, UV.y));
	float hairline = 1. - smoothstep(.085, .145, UV.y);
	float sides = smoothstep(.17, .246, cheek_uv.x) * (1. - smoothstep(.28, .39, UV.y));
	float hair = max(dark, max(sides, hairline));
	if (sitter == 0) {
		// 发髻的另一块 UV 岛在右下角。
		hair = max(hair, smoothstep(.69, .84, UV.y) * smoothstep(.47, .54, UV.x));
	} else if (sitter == 3) {
		// 商人的头顶和鬓角均为皮肤。
		hair = 0.;
	} else if (sitter == 4) {
		hair = max(dark, sides * smoothstep(.19, .29, cheek_uv.x));
	} else if (sitter == 5) {
		// 作家的灰白胡须在下颌两侧。保留唇线的反射和口腔内的阴影。
		float beard = oval(cheek_uv, vec2(0., .468), vec2(.24, .105));
		float stubble = 1. - smoothstep(.028, .105, c.r - c.b);
		hair = max(hair, beard * stubble);
	}
	// 避开耳廓和灰发之间不规则的发际线，保留耳轮暖色。
	float ear = oval(cheek_uv, vec2(.254, .361), vec2(.059, .073));
	hair *= 1. - ear;
	float skin = (1. - hair) * (1. - mouth) * (1. - eye);
	float socket = oval(cheek_uv, vec2(.069, .278), vec2(.066, .046)) * skin;
	float cheek = oval(cheek_uv, vec2(.116, .358), vec2(.078, .059)) * skin;
	float lip = oval(cheek_uv, vec2(0., .408), vec2(.059, .022)) * skin;
	float bridge = oval(cheek_uv, vec2(0., .318), vec2(.029, .062)) * skin;
	float chin = oval(cheek_uv, vec2(0., .50), vec2(.147, .063)) * skin;
	float rim = 1. - clamp(dot(NORMAL, VIEW), 0., 1.);
	// 原图已经有深色虹膜外环。按像素覆盖范围柔化这条边，不重复描黑。
	vec3 diffuse_mip = texture(pigment, UV, 2.).rgb;
	float iris = 1. - smoothstep(.98 - aa, 1.04 + aa, radius);
	float limbus = 1. - smoothstep(.035, .155 + aa, abs(radius - .995));
	c = mix(c, diffuse_mip, .24 * limbus * focus);
	// 只替换上半部的两块固定窗影，保留下部原有放射纹理和瞳色。
	// 取相近半径的纹理，用当前视距的 mip 避免侧脸闪烁。
	vec2 du = dFdx(UV);
	vec2 dv = dFdy(UV);
	if (iris > 0.) {
		float windows = oval(abs(iris_uv), vec2(.47, .19), vec2(.41, .43));
		float window = smoothstep(.105, .39, value) * windows * (1. - smoothstep(.07, .26, iris_uv.y));
		vec2 below = normalize(vec2(iris_uv.x * .68, .47 + abs(iris_uv.y)));
		vec2 sample_uv = vec2(.2632, .932) + below * clamp(radius, .48, .83) * .0169;
		c = mix(c, textureGrad(pigment, sample_uv, du, dv).rgb, .96 * window * focus);
	}
	float pupil = 1. - smoothstep(.365 - aa, .405 + aa, radius);
	c *= 1. - focus * .77 * pupil;
	// 上睑向眼白投下弧形半影，眼角偏暖，下半部虹膜保留透亮层次。
	float sclera = eye * (1. - iris);
	float corners = smoothstep(1., 2.1, abs(iris_uv.x));
	float lower = smoothstep(-.64, .65, iris_uv.y - .17 * corners);
	c *= 1. - eye * (.39 - .32 * lower);
	c *= 1. + iris * (.36 * lower - .13);
	c *= 1. - sclera * (vec3(.06, .085, .1) + vec3(.04, .135, .15) * corners);
	// 反光核随视角偏移，跨像素后扩大半径并按面积衰减，避免单帧白点。
	vec2 offset = vec2(-.32, -.21) - .37 * (NORMAL.xy - VIEW.xy) * vec2(1., -1.);
	vec2 reflection = (iris_uv - offset) * vec2(1., .88);
	float spread = .012 + .15 * footprint * footprint;
	float glint = exp(-dot(reflection, reflection) / spread) * .012 / spread;
	c += vec3(.49, .54, .58) * glint * focus * eye * (1. - rim);
	// 用原贴图的高频明暗调节皮肤反射，柔化脸部背光边缘，避免全脸同一层亮漆。
	float grain = value - dot(diffuse_mip, vec3(.22, .65, .13));
	float lower_lip = lip * smoothstep(.405, .416, UV.y);
	float upper_lip = lip * (1. - smoothstep(.397, .407, UV.y));
	c *= 1. + vec3(.093, -.039, -.041) * cheek + vec3(.034, -.099, -.066) * lip;
	c *= 1. - .16 * upper_lip + .042 * lower_lip;
	c *= 1. + .044 * bridge - .068 * socket - .068 * chin;
	c *= 1. + vec3(.167, .046, .021) * ear * skin;
	c *= 1. + rim * rim * (vec3(.28, .114, .081) * skin + vec3(.22) * hair);
	c += hair * vec3(.009, .0075, .006) * (1. - smoothstep(.01, .14, value));
	ALBEDO = c * (1. - .26 * mouth);
	AO = 1. - .61 * mouth - .12 * socket - .11 * chin;
	AO_LIGHT_AFFECT = .56;
	// View-space surface gradient follows the deformed face without mesh tangents.
	// Heights in metres, attenuated beyond close portrait scale and at UV seams.
	vec3 dx = dFdx(VERTEX);
	vec3 dy = dFdy(VERTEX);
	vec3 tx = cross(dy, NORMAL);
	vec3 ty = cross(NORMAL, dx);
	float area = dot(dx, tx);
	float detail = 1. - smoothstep(.0007, .0028, max(length(dx), length(dy)));
	float relief = clamp(grain, -.09, .09) * .00052 + .00075 * lip + .00042 * cheek;
	vec3 slope = (tx * dFdx(relief) + ty * dFdy(relief)) * sign(area) / max(abs(area), 1.e-10);
	float mask = (1. - smoothstep(.20, .26, cheek_uv.x)) * smoothstep(.13, .21, UV.y)
		* (1. - smoothstep(.49, .56, UV.y)) * skin * detail;
	NORMAL = normalize(NORMAL - slope * mask / max(1., length(slope) * 6.));
	float soft = .64 - .085 * lower_lip - .105 * bridge - .106 * lip - .064 * cheek - clamp(grain, -.09, .09) * skin;
	float eye_gloss = focus * (.28 + .72 * iris);
	ROUGHNESS = mix(mix(soft, .69, hair), mix(.43, eye_surface.x, eye_gloss), eye);
	SPECULAR = mix(mix(.265 + .052 * lower_lip, .177, hair), eye_surface.y * (.68 + .32 * iris), eye) * (1. - .59 * mouth);
	RIM = .105 * hair;
	RIM_TINT = .73;
}
"""

# 珍珠的乳白内层及略偏蓝的边缘反射，避免高光下变成一串纯白色圆点。
const NACRE := """
shader_type spatial;
void fragment() {
	float v = clamp(dot(NORMAL, VIEW), 0., 1.);
	ALBEDO = mix(vec3(.54, .57, .65), vec3(.98, .855, .703), smoothstep(.02, .83, v));
	ROUGHNESS = .245;
	SPECULAR = .51;
	CLEARCOAT = .26;
	CLEARCOAT_ROUGHNESS = .23;
}
"""
static var _portrait: Shader
static var _pearl: ShaderMaterial
static var _ensemble


static func _head(mesh: MeshInstance3D, index: int, mat: StandardMaterial3D) -> void:
	if not _portrait:
		_portrait = Shader.new()
		_portrait.code = PORTRAIT
	var skin := ShaderMaterial.new()
	skin.resource_name = mat.resource_name
	skin.shader = _portrait
	skin.set_shader_parameter("sitter", PORTRAITS[mat.resource_name])
	skin.set_shader_parameter("pigment", mat.albedo_texture)
	mesh.set_surface_override_material(index, skin)


static func _jewellery(mesh: MeshInstance3D, index: int, mat: StandardMaterial3D) -> void:
	match mat.resource_name:
		"pearl":
			if not _pearl:
				_pearl = ShaderMaterial.new()
				_pearl.resource_name = "pearl"
				_pearl.shader = Shader.new()
				_pearl.shader.code = NACRE
			mesh.set_surface_override_material(index, _pearl)
		"jade", "ruby":
			mat.metallic = .08
			mat.clearcoat_enabled = true
			mat.clearcoat = .47
			mat.clearcoat_roughness = .14
		"Oxidized rim":
			mat.roughness = .235
			mat.metallic = .74


static func dress(model: Node3D, id: String) -> void:
	var lead := Wardrobe.COATS.has(id)
	# 独立的主演试装及表情检查工程只复制了主演的衣料脚本。
	if not lead and not _ensemble and ResourceLoader.exists(ENSEMBLE):
		_ensemble = load(ENSEMBLE)
	for child in model.find_children("*", "MeshInstance3D", true, false):
		var mesh := child as MeshInstance3D
		if not mesh.mesh:
			continue
		mesh.set_meta("role", id)
		mesh.extra_cull_margin = 1.4
		for i in mesh.mesh.get_surface_count():
			var mat := mesh.get_active_material(i) as StandardMaterial3D
			if not mat:
				continue
			var tag := mat.resource_name
			if mat.albedo_texture:
				FaceFinish.prepare_color(mat.albedo_texture)
			if PORTRAITS.has(tag) and mat.albedo_texture:
				_head(mesh, i, mat)
				continue
			FaceFinish.bind(mesh, i, mat)
			if not lead:
				if _ensemble:
					_ensemble.finish(mesh, i, mat, id)
				continue
			_jewellery(mesh, i, mat)
			Wardrobe.bind(mesh, i, mat, id)
