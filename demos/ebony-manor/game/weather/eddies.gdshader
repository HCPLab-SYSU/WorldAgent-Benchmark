shader_type spatial;
render_mode unshaded, cull_front, depth_test_disabled, depth_draw_never, shadows_disabled, fog_disabled;

uniform sampler3D turbulence : repeat_enable, filter_linear;
uniform sampler2D scene_depth : hint_depth_texture, repeat_disable, filter_nearest;
uniform vec3 half_size;
uniform vec3 offset;
uniform bool smoke;
uniform float day;
uniform float squall;
uniform float clock;
varying vec3 local_exit;
varying float seed;

void vertex() {
	local_exit = VERTEX;
	seed = INSTANCE_CUSTOM.r * 6.283185;
}

float curl(vec3 q) {
	return textureLod(turbulence, q, 0.).r - .5;
}

// 用 x+y 作烟流上的弧长近似。热气先上升，出烟口后才逐渐被风吹向东偏北。
float plume(vec3 p, float u, float advected, float gust) {
	float width = .118 + (.131 + .021 * cos(seed)) * u;
	float lift = mix(.37, .175, squall) + .04 * sin(seed);
	float rise = (1. - lift) * 2.68 * (1. - exp(-u / 2.68)) + lift * u;
	vec2 d = vec2(1.26 * (p.y - rise), p.z + .257 * p.x);
	d += width * .34 * vec2(sin(.87 * advected), cos(.61 * advected + gust));
	if (dot(d,d) > 3. * width * width) {
		return 0.;
	}
	vec3 q = vec3(advected * .153, d * .21 + seed);
	float billow = curl(q);
	float detail = curl(q * 2.9 + vec3(0., gust * .08, 0.));
	d += width * vec2(billow, detail) * .81;
	float core = max(0., 1. - dot(d,d) / (width * width * (1.12 + billow)));
	float veil = smoothstep(-.38, .25, billow + detail * .52);
	return core * core * (.19 + 1.6 * veil) * (1. - smoothstep(4. + 2. * cos(seed), 15., u)) / width;
}

float powder(vec3 p, float travel, float gust) {
	vec2 drift = vec2(p.x, p.z + .257 * p.x);
	float envelope = 1. - smoothstep(.36, 1., length(drift / vec2(6.35, 2.15)));
	vec3 q = vec3((p.x - travel) * .067, p.y * .29, drift.y * .17 + seed);
	float roll = curl(q);
	float wave = p.y - .195 - .47 * roll - .12 * sin(gust + q.x * 8.);
	float fine = curl(q * 3.7 + vec3(0., gust * .053, 0.));
	float wisps = smoothstep(-.16, .29, roll + .55 * fine);
	return envelope * exp(-wave * wave * 9.) * wisps * (.7 + .3 * sin(gust));
}

void fragment() {
	// 从包围盒背面沿视线回溯到入口，按场景深度截断，避免烟穿过烟囱和屋脊。
	vec3 ray = -(INV_VIEW_MATRIX * vec4(VIEW, 0.)).xyz;
	vec3 span = (half_size + sign(ray) * local_exit) / max(abs(ray), vec3(.00001));
	float length_in_box = min(min(span.x, span.y), span.z);
	float depth = textureLod(scene_depth, SCREEN_UV, 0.).r;
	vec4 surface = INV_PROJECTION_MATRIX * vec4(SCREEN_UV * 2. - 1., depth, 1.);
	float end = min(-VERTEX.z / VIEW.z, length_in_box);
	float t = max(0., dot(surface.xyz / surface.w - VERTEX, VIEW));
	if (t >= end) {
		discard;
	}
	float gust = clock * .7 + seed;
	float travel = clock * 2.8 + 1.45 * sin(gust) + seed;
	float wind = mix(clock * 2.07 + seed, travel, squall);
	float mass = 0.;
	for (int i = 0; i < 48; i++) {
		if (t >= end) {
			break;
		}
		vec3 p = local_exit + offset - ray * t;
		float u = max(.0, p.x + p.y);
		float step_size = smoke ? clamp(.06 + .048 * max(u, abs(p.z)), .06, .52) : .26;
		step_size = max(step_size, (end - t) / float(48 - i));
		step_size = min(step_size, end - t);
		p -= ray * (.5 * step_size);
		if (smoke) {
			u = p.x + p.y;
			if (u > 0. && u < 15. && p.y >= -.01) {
				mass += step_size * plume(p, u, u - wind, gust);
			}
		} else {
			mass += step_size * powder(p, travel, gust);
		}
		t += step_size;
	}
	vec3 tint = smoke ? vec3(.44,.55,.68) : vec3(.51,.74,1.);
	ALBEDO = mix(tint, vec3(1.14,1.29,1.52), day);
	float strength = smoke ? .295 + .106 * cos(seed * 2. + .2 * sin(gust)) : .26;
	ALPHA = 1. - exp(-mass * strength);
}
