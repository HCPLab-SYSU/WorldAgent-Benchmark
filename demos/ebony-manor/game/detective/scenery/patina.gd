extends RefCounted
## Shared close-up finish for newly turned furniture. Project in part-local
## metres; a moving object carries its own grain. Filter pores before they
## become smaller than a pixel in the overview camera.
const SURFACE := """
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;
uniform int finish;
varying vec3 rest;
varying vec3 face;
float fleck(vec2 p) {
	vec3 t = fract(vec3(p.xyx) * vec3(.1031, .103, .0973));
	t += dot(t, t.yzx + 33.33);
	return fract((t.x + t.y) * t.z);
}
float weave(vec2 p) {
	vec2 i = floor(p);
	vec2 u = fract(p);
	u = u * u * (3.0 - 2.0 * u);
	return mix(mix(fleck(i), fleck(i + vec2(1., 0.)), u.x),
		mix(fleck(i + vec2(0., 1.)), fleck(i + 1.), u.x), u.y) - .5;
}
void vertex() {
	vec3 size = vec3(length(MODEL_MATRIX[0].xyz), length(MODEL_MATRIX[1].xyz), length(MODEL_MATRIX[2].xyz));
	rest = VERTEX * size;
	face = NORMAL;
}
void fragment() {
	float sample_length = max(length(dFdx(rest)), length(dFdy(rest)));
	float broad = 1. - smoothstep(.004, .014, sample_length);
	float small = 1. - smoothstep(.0006, .0026, sample_length);
	vec2 plane = abs(face.y) > .7 ? rest.xz : vec2(rest.x + rest.z, rest.y);
	float brightness = 1.;
	float polish = .52;
	float alloy = 0.;
	if (finish == 0) {
		// Long lines of heartwood and tighter pores crossing the curl.
		float bow = weave(plane * vec2(4.8, 9.1));
		float knot = weave(plane * vec2(1.2, 2.6));
		vec2 q = plane + vec2(0., bow * .007 + knot * .045);
		float streak = weave(q * vec2(5.6, 128.));
		float pores = weave(q * vec2(45., 760.)) * small;
		float vein = weave(q * vec2(8., 36.));
		brightness += broad * (.27 * vein + .32 * streak + .16 * bow) + .27 * pores;
		polish = .478 - .116 * streak * broad + .125 * pores;
	} else if (finish == 1) {
		vec2 q = rest.xy + rest.z * vec2(.427, -.716);
		float tarnish = weave(q * 36.) * broad;
		float tooling = weave(q * vec2(26., 773.)) * small;
		brightness += .26 * tarnish + .211 * tooling;
		polish = .266 + .14 * tarnish + .18 * tooling;
		alloy = .59;
	} else {
		float pulp = weave(plane * vec2(527., 801.)) * small;
		float pool = weave(plane * 61.) * broad;
		brightness += .135 * pulp + .073 * pool;
		polish = .839 - .076 * pulp;
	}
	ALBEDO = COLOR.rgb * brightness;
	ROUGHNESS = polish;
	METALLIC = alloy;
}
"""

static var _shader: Shader


static func material(kind: int) -> ShaderMaterial:
	if not _shader:
		_shader = Shader.new()
		_shader.code = SURFACE
	var mat := ShaderMaterial.new()
	mat.shader = _shader
	mat.set_shader_parameter("finish", kind)
	return mat
