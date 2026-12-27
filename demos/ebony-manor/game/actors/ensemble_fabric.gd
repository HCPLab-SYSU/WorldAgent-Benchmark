extends RefCounted

enum Fabric { AUTHOR, MERCHANT, HOST, LINEN, UNIFORM, FIELD, HEATHER, CRAVAT, TIE, SHIRT, WRAP }
const Wardrobe = preload("res://actors/wardrobe.gd")
const JACKETS := {
	"writer": Fabric.AUTHOR, "merchant": Fabric.MERCHANT, "host": Fabric.HOST,
	"doctor": Fabric.LINEN, "cook": Fabric.LINEN,
	"nurse": Fabric.UNIFORM, "maid": Fabric.UNIFORM,
	"hunter": Fabric.FIELD, "gardener": Fabric.FIELD, "old_lady": Fabric.HEATHER,
}
# 同名材质在不同演员身上用途不同。作家的松绿是领针，商人的松绿是领带。
const TRIMS := {
	"writer": {"claret": Fabric.CRAVAT},
	"merchant": {"pine": Fabric.TIE, "ivory": Fabric.SHIRT},
	"host": {"ivory": Fabric.SHIRT},
	"doctor": {"ivory": Fabric.SHIRT, "claret": Fabric.TIE},
	"gardener": {"madder": Fabric.WRAP},
	"hunter": {"forest": Fabric.WRAP},
	"old_lady": {"heather": Fabric.WRAP},
}

const TEXTILE := """
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx, cull_disabled;
""" + Wardrobe.LOOM + """
uniform sampler2D fibers : filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D cut_positions : filter_nearest, repeat_disable;
uniform sampler2D pigment : source_color, filter_linear_mipmap_anisotropic;
uniform sampler2D folds : hint_normal, filter_linear_mipmap_anisotropic;
uniform sampler2D finish_map : filter_linear_mipmap_anisotropic;
uniform vec4 dye : source_color;
uniform int style;
varying vec3 cut;

void vertex() {
	cut = texelFetch(cut_positions, ivec2(VERTEX_ID % 256, VERTEX_ID / 256), 0).xyz;
}

float band(float x, float width) {
	float aa = max(.002, fwidth(x));
	float d = abs(fract(x + .5) - .5);
	return (1. - smoothstep(width, width + aa, d)) * (1. - smoothstep(.07, .31, aa));
}

void fragment() {
	vec2 p = vec2(cut.x + .39 * cut.z, cut.y);
	float coverage = weave_coverage(cut, p);
	vec2 yarn = 212. * vec2(p.x + p.y * .64, p.y - p.x * .64);
	float fade = 1. - smoothstep(.21, .55, length(fwidth(yarn)));
	float nap = cos(TAU * yarn.x) * cos(TAU * yarn.y) * fade;
	float edge = 1. - clamp(dot(NORMAL, VIEW), 0., 1.);
	vec3 c = COLOR.rgb * dye.rgb;
	float rough = .69;
	float spec = .21;
	float cloth = 1.;
	float slub = texture(fibers, (p + vec2(.35, -.55) * cut.z) * vec2(4.1, 10.9)).r - .5;
	float side_yarn = texture(fibers, vec2(cut.z - .39 * cut.x, cut.y + .35 * cut.x) * vec2(4.1, 10.9)).r - .5;
	vec2 threads = vec2(side_yarn, slub);
	slub = mix(side_yarn, slub, coverage);
	float detail = .058 * nap;
	RIM_TINT = .89;
	if (style <= 6) {
		// 保留原版的染色顶点、法线、粗糙度与非衣物的金属度。
		vec3 base = texture(pigment, UV).rgb;
		vec3 finish = texture(finish_map, UV).rgb;
		c *= base;
		NORMAL_MAP = texture(folds, UV).rgb;
		float upper = smoothstep(.83, .925, cut.y);
		float pale = smoothstep(.37, .67, min(base.r, min(base.g, base.b)));
		if (style == 0) {
			// 手掌和皮书已拆为独立表面，原袖口区域也可延续呢料纹理。
			cloth = upper * (1. - smoothstep(.55, .86, COLOR.g));
			vec2 plaid = p / .043;
			float bars = band(plaid.x, .039) + band(plaid.y, .039);
			float pick = band(plaid.x + .14, .016) + band(plaid.y + .14, .016);
			detail += .063 * pick - .127 * bars;
		} else if (style == 1) {
			cloth = upper * smoothstep(.012, .045, base.b - base.r);
			float stripe = p.x / .016;
			detail += .235 * band(stripe, .023) + .10 * band(stripe + .145, .015);
		} else if (style == 2) {
			cloth = upper * (1. - smoothstep(.12, .72, COLOR.g));
			detail += .13 * band(p.x / .02, .022);
		} else if (style == 3) {
			cloth = pale * smoothstep(.51, .66, cut.y);
			detail += .036 * band(p.x * 106., .14);
		} else if (style == 4) {
			cloth = smoothstep(.41, .53, cut.y) * max(pale, smoothstep(.036, .14, c.b - c.r));
			detail += .04 * band((p.x - p.y) * 62., .04);
		} else if (style == 5) {
			cloth = upper * (1. - smoothstep(.10, .19, base.r - base.g));
			detail += .066 * band((p.x + p.y) * 93., .135);
		} else {
			cloth = smoothstep(.15, .25, cut.y) * (1. - smoothstep(.5, .95, COLOR.r));
			// 深浆果色披肩保留纱线反光，避免与黑色滚边在阴影中并成一块。
			c += vec3(.012, .004, .01) * cloth * (1. - smoothstep(.01, .12, c.r));
			detail += .052 * band(p.x * 94., .064);
		}
		// 白大褂和围裙保持干爽漫反射，深色户外呢料在掠光处保留细绒。
		float linen = (style == 3 || style == 4) ? pale : 0.;
		rough = mix(finish.g, clamp(finish.g * .42 + .45 + .055 * linen, .69, .91), cloth);
		spec = mix(.4, .19 - .052 * linen, cloth);
		METALLIC = finish.b * (1. - cloth);
		NORMAL_MAP_DEPTH = 1. - .22 * cloth;
	} else if (style == 7) {
		// 酒红领巾用斜排的细菱形提花，避开金属扣针。
		vec2 cell = vec2(p.x + p.y, p.x - p.y) / .027;
		float outline = max(band(cell.x, .024), band(cell.y, .024));
		float knot = band(cell.x + .5, .082) * band(cell.y + .5, .082);
		detail += .21 * outline + .16 * knot;
		c += vec3(.061, .023, .006) * knot * coverage;
		rough = .625 - .085 * outline;
		spec = .235;
	} else if (style == 8) {
		float bias = (p.y - .58 * cut.x) / .033;
		float braid = band(bias, .032) + .52 * band(bias + .124, .012);
		c += vec3(.123, .075, .025) * braid * coverage;
		rough = .553 - .059 * braid;
		spec = .263;
	} else if (style == 9) {
		detail += .049 * band(p.x * 110., .12);
		rough = .8;
	} else {
		detail += .077 * band(p.y * 92., .14);
		rough = .811;
	}
	bool silk = style == 7 || style == 8;
	NORMAL = woven_normal(VERTEX, NORMAL, threads, coverage, cloth * (silk ? .00009 : .00024));
	ALBEDO = c * (1. + cloth * (coverage * detail + .19 * slub + .109 * edge * edge));
	SPECULAR = spec;
	ROUGHNESS = clamp(rough - .099 * slub * cloth, 0., 1.);
	RIM = .083 * cloth;
}
"""

static var _textile: Shader


static func finish(mesh: MeshInstance3D, surface: int, mat: StandardMaterial3D, id: String) -> void:
	var tag := mat.resource_name
	if not JACKETS.has(id) or not mesh.name.begins_with("Tailoring"):
		return
	var atlas := tag == "Material_0"
	var trims: Dictionary = TRIMS.get(id, {})
	if not atlas and not trims.has(tag):
		return
	if atlas and not (mat.albedo_texture and mat.normal_texture and mat.roughness_texture):
		return
	if not _textile:
		_textile = Shader.new()
		_textile.code = TEXTILE
	var fabric := ShaderMaterial.new()
	fabric.shader = _textile
	fabric.resource_name = tag
	fabric.set_shader_parameter("style", JACKETS[id] if atlas else trims[tag])
	fabric.set_shader_parameter("dye", mat.albedo_color)
	fabric.set_shader_parameter("fibers", Wardrobe.thread_map())
	fabric.set_shader_parameter("cut_positions", Wardrobe._pattern(mesh.mesh, surface))
	if atlas:
		fabric.set_shader_parameter("pigment", mat.albedo_texture)
		fabric.set_shader_parameter("folds", mat.normal_texture)
		fabric.set_shader_parameter("finish_map", mat.roughness_texture)
	mesh.set_surface_override_material(surface, fabric)
