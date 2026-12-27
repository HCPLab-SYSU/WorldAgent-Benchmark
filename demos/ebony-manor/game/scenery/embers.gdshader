shader_type spatial;
render_mode unshaded, cull_disabled, blend_add, depth_draw_never, shadows_disabled, fog_disabled;

// The caller supplies replay time. Layers travel at different speeds, but
// every point on a layer is a pure function of clock, seed and position.
uniform float moment = 0.0;
uniform float phase = 0.0;
uniform float intensity = 1.0;

float hash(vec2 p) {
	vec3 h = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
	h += dot(h, h.yzx + 33.33);
	return fract((h.x + h.y) * h.z);
}

float field(vec2 p) {
	vec2 cell = floor(p);
	vec2 f = smoothstep(vec2(0.0), vec2(1.0), fract(p));
	return mix(mix(hash(cell), hash(cell + vec2(1, 0)), f.x),
		mix(hash(cell + vec2(0, 1)), hash(cell + vec2(1, 1)), f.x), f.y);
}

void fragment() {
	vec2 p = vec2(UV.x, 1.0 - UV.y);
	float t = moment * (1.67 + 0.041 * phase) + phase;
	float side = abs(p.x * 2.0 - 1.0);
	float ribbon = field(vec2(p.x * 7.0, p.y * 2.2 - t));
	p.x += (ribbon - 0.5) * (0.09 + 0.16 * p.y);
	float curl = field(vec2(13.0, 3.8) * p - vec2(phase, t * 1.56));
	float flicker = field(vec2(28.0, 10.0) * p - vec2(phase, t * 3.1));
	float height = 0.46 * ribbon + 0.37 * curl + 0.17 * flicker;
	float heat = height - p.y * 0.88 - 0.28 * side * side;
	float edge = (1.0 - smoothstep(0.61, 1.0, side)) * smoothstep(0.0, 0.17, p.y);
	float tongue = smoothstep(-0.036, 0.138, heat) * (1.0 - smoothstep(0.82, 1.0, p.y));
	vec3 coal = vec3(0.83, 0.039, 0.004);
	vec3 amber = vec3(1.68, 0.416, 0.026);
	vec3 core = vec3(1.93, 0.982, 0.32);
	ALBEDO = mix(mix(coal, amber, smoothstep(0.02, 0.34, heat)), core, smoothstep(0.35, 0.68, heat));
	ALPHA = edge * intensity * tongue;
}

