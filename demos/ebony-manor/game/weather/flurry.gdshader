shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;

uniform vec3 band;
uniform float clock;
uniform float day;
varying float opacity;
varying vec2 tip;
varying float shimmer;
varying float defocus;

vec3 hash3(float p) {
	vec3 q = fract(vec3(p) * vec3(.1031, .11369, .13787));
	q += dot(q, q.yzx + 19.19);
	return fract((q.xxy + q.yzz) * q.zyx);
}

float shelter(vec3 p, vec2 centre, vec2 span, float peak) {
	vec2 w = abs(p.xz - centre) - span;
	return smoothstep(0., .45, max(max(w.x, w.y), p.y - peak));
}

void vertex() {
	float r = band.x;
	vec3 a = hash3(float(INSTANCE_ID + 1) + 103.0 * r);
	vec3 b = hash3(float(INSTANCE_ID + 1273) + 73.0 * r);
	float speed = 1.08 + b.x * 1.48;
	float phase = 6.283 * a.y + clock * (1.23 + b.y);
	float gust = clock * .7 + b.z * .83;
	vec3 drift = vec3(2.8 * clock + 1.45 * sin(gust), -clock * speed,
		-clock * .72 + 1.12 * cos(.56 * clock));
	drift += vec3(.51 * sin(phase), .26 * sin(phase + 1.2), .53 * cos(phase));
	vec3 eye = INV_VIEW_MATRIX[3].xyz;
	vec3 rel = mod(a * (2.0 * r) + drift - eye, 2.0 * r) - r;
	vec3 p = eye + rel;
	float dist = length(rel);
	float fade = (1.0 - smoothstep(r * .75, r, dist)) *
		smoothstep(max(.72, band.z), max(2.15, 1.61 * band.z), dist);
	// Mansion, projecting wings, lantern tower and detached woodshed.
	fade *= shelter(p, vec2(1.5,2.), vec2(22.0,8.95), 14.4);
	fade *= shelter(p, vec2(0.,1.68), vec2(4.6), 24.);
	fade *= shelter(p, vec2(-14.5,17.5), vec2(5.75,8.2), 7.);
	fade *= shelter(p, vec2(14.5,19.), vec2(9.45,11.), 13.);
	fade *= shelter(p, vec2(18.,32.), vec2(12.9,5.4), 13.);
	fade *= shelter(p, vec2(-22.,-13.), vec2(4.3,3.25), 5.);
	// 用位移的导数定向。掠过镜头的雪粒虚焦，远处仍能看清阵风的方向。
	float flutter = 1.23 + b.y;
	vec2 wind = (VIEW_MATRIX * vec4(2.8 + 1.015 * cos(gust) + .51 * flutter * cos(phase),
		-speed + .26 * flutter * cos(phase + 1.2),
		-.72 - .6272 * sin(.56 * clock) - .53 * flutter * sin(phase), 0.)).xy;
	vec2 axis = normalize(wind + vec2(.0001));
	defocus = 1. - smoothstep(1., 6.5, dist);
	float scale = band.y * (.48 + b.z * b.z * 1.24);
	tip = UV * 2.0 - 1.0;
	vec3 centre = (VIEW_MATRIX * vec4(p,1.)).xyz;
	centre.xy += scale * ((UV.x - .5) * vec2(-axis.y,axis.x) * (1. + 1.34 * defocus)
		+ (UV.y - .5) * axis * (1.13 + .36 * length(wind) + .69 * defocus));
	opacity = fade * (.45 + .40 * a.x) / (1. + 2.7 * defocus);
	shimmer = .83 + .17 * cos(phase * 2.4);
	POSITION = opacity > .002 ? PROJECTION_MATRIX * vec4(centre, 1.) : vec4(2.,2.,2.,1.);
}

void fragment() {
	float d = dot(tip, tip);
	ALBEDO = mix(vec3(.51,.72,1.08), vec3(1.52,1.73,1.87), day) * shimmer;
	ALPHA = opacity * (1.0 - smoothstep(.015, .96, d)) * (1. + .19 * tip.y * (1. - defocus));
}
