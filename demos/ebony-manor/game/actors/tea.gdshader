shader_type spatial;
render_mode unshaded, depth_draw_never, shadows_disabled;

uniform sampler2D scene_depth : hint_depth_texture, repeat_disable, filter_nearest;
uniform vec3 half_size;
uniform float clock;
instance uniform float phase;
varying vec3 entry;
varying mat3 view_to_local;
varying float clearance;

void vertex() {
	entry = VERTEX;
	view_to_local = inverse(mat3(MODELVIEW_MATRIX));
	// 近景剖切面扫到包围盒前，整股热汽先淡出，避免被切出平整的断面。
	vec4 near_point = INV_PROJECTION_MATRIX * vec4(0., 0., 1., 1.);
	vec3 axis = transpose(mat3(MODELVIEW_MATRIX))[2];
	float front = -MODELVIEW_MATRIX[3].z - dot(abs(axis), half_size);
	clearance = smoothstep(0., .035, front + near_point.z / near_point.w);
}

// 一股热汽从茶面缓缓上升，随高度卷曲散开。相邻细丝的升速和相位略有差异。
float wisp(vec3 p, float offset) {
	float h = p.y;
	float u = h / (2. * half_size.y);
	float wave = h * (54. + offset * 4.) - clock * (4.1 + offset * .37) + phase + offset * 2.5;
	float roll = .57 * wave + .6 * sin(wave * .88 + phase);
	vec2 bend = vec2(sin(roll), cos(roll * 1.25 + phase));
	vec2 curl = vec2(sin(wave + phase), cos(wave));
	vec2 center = (.005 + .021 * u) * bend + (.003 + .007 * u) * curl;
	center.x -= .012 * u;
	float width = (.010 + .012 * u) * (1. + .26 * cos(wave * 1.43));
	vec2 d = (p.xz - center) / width;
	float density = .75 + .25 * sin(wave + roll * .51);
	return exp(-dot(d, d)) * density / width;
}

void fragment() {
	// 由前表面沿视线穿过体积，到杯壁、茶水或其他实物表面为止。
	vec3 ray = normalize(view_to_local * -VIEW);
	vec3 span = (half_size - sign(ray) * entry) / max(abs(ray), vec3(.00001));
	float depth = textureLod(scene_depth, SCREEN_UV, 0.).r;
	vec4 surface = INV_PROJECTION_MATRIX * vec4(SCREEN_UV * 2. - 1., depth, 1.);
	float limit = dot(view_to_local * (surface.xyz / surface.w - VERTEX), ray);
	float ds = max(0., min(limit, min(min(span.x, span.z), span.y))) / 20.;
	vec3 p = entry + vec3(0., half_size.y, 0.) + .5 * ds * ray;
	float mass = 0.;
	for (int i = 0; i < 20; i++) {
		float fade = smoothstep(0., .019, p.y) * (1. - smoothstep(.042, .182, p.y));
		mass += fade * (wisp(p, 0.) + .57 * wisp(p, 1.));
		p += ds * ray;
	}
	// 西窗的冷光穿过茶汽，面向窗户看时散射更亮。
	vec3 to_eye = mat3(INV_VIEW_MATRIX) * VIEW;
	float backlight = pow(max(dot(to_eye, vec3(.94, 0., .34)), 0.), 6.);
	ALBEDO = vec3(.57, .52, .46) + vec3(.91, .98, 1.1) * backlight;
	ALPHA = clearance * (1. - exp(-mass * ds * .065));
}
