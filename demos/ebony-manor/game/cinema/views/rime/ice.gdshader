shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;

uniform sampler2D crowns : source_color, filter_linear_mipmap, repeat_disable;
uniform float seconds;
uniform float day;
varying vec3 pane;
varying vec3 incident;

void vertex() {
	pane = VERTEX;
	incident = VERTEX - (inverse(MODEL_MATRIX) * vec4(CAMERA_POSITION_WORLD, 1.)).xyz;
}

float hash(vec2 p) {
	vec3 q = fract(p.xyx * vec3(.1031, .103, .0973));
	q += dot(q, q.yzx + 33.33);
	return fract((q.x + q.y) * q.z);
}

float grain(vec2 p) {
	vec2 i = floor(p);
	vec2 f = smoothstep(vec2(0.), vec2(1.), fract(p));
	return mix(mix(hash(i), hash(i + vec2(1., 0.)), f.x),
			   mix(hash(i + vec2(0., 1.)), hash(i + 1.), f.x), f.y);
}

// 复用庄园雪松。各片玻璃共用一道天际线，微小的表面波纹使枝梢稍有折断。
float grove(vec2 direction, float spacing, float seed) {
	float cell = direction.x / spacing + seed;
	float variant = hash(vec2(floor(cell), seed));
	float y = (direction.y + .39) / (spacing * (1.55 + .96 * variant));
	vec2 uv = vec2((floor(4. * variant) + clamp(fract(cell), .006, .994)) * .25,
				   1. - clamp(y, .002, .998));
	vec4 fir = textureLod(crowns, uv, 2.45);
	return fir.a * (1. - smoothstep(.92, 1., y)) * (.96 - .57 * fir.g);
}

// 霜枝从下缘及侧缘向玻璃中部生长。每枝各有弯度、长度及羽片间隔。
float plume(vec2 p, float seed, float aa) {
	float id = floor(p.x / .16);
	float r = hash(vec2(id, seed));
	float h = .07 + .22 * r;
	float y = p.y / h;
	float x = p.x - (id + .5) * .16 + (.5 - r) * .12 * y * y;
	float width = .047 * (1. - smoothstep(.32, 1., y));
	float mask = 1. - smoothstep(width * .46, width + aa, abs(x));
	float spine = 1. - smoothstep(.001, .003 + aa, abs(x));
	float veins = (p.y - abs(x) * (1.07 + r)) / (.012 + .01 * r);
	float fronds = 1. - smoothstep(.06, .28 + min(.18, aa * 16.), abs(fract(veins) - .5));
	return mask * max(spine, fronds) * (1. - smoothstep(.8, 1., y)) * (.28 + .72 * r);
}

// 横纵距离分别按木格、扇窗的放射线和暖房铜肋计算。
vec2 seam(vec2 p, float kind) {
	if (kind < .5) {
		return fract((p - vec2(0., .716)) / vec2(.48, 1.514 / 3.)) * vec2(.48, 1.514 / 3.);
	}
	if (kind < 1.5) {
		vec2 q = p - vec2(0., 2.23);
		float radius = length(q);
		float spoke = abs(fract(atan(q.y, q.x) / (.25 * PI) + .5) - .5) * radius * .7854;
		return vec2(spoke, min(.96 - radius, abs(radius - .3744)));
	}
	if (kind < 2.5) {
		return fract((p - vec2(sign(p.x) * 1.57, .824)) / vec2(.57, .6365)) * vec2(.57, .6365);
	}
	return vec2(abs(fract(p.x / .692 + .5) - .5) * .692,
				min(p.y - 3.84, 3.866 - length(p - vec2(0., 1.997))));
}

void fragment() {
	float kind = UV.x;
	vec2 p = pane.xy;
	vec3 light = mix(vec3(.025, .055, .118), vec3(.77, .91, 1.08), smoothstep(.035, .91, day));
	if (kind > 3.5) {
		float slope = smoothstep(.0, .39, UV.y) * (1. - .51 * smoothstep(.64, 1., UV.y));
		float dust = grain(pane.xz * 113.) + .5 * grain(pane.xz * 31.);
		ALBEDO = light * vec3(.71, .81, .94) * (.24 + .55 * slope + .13 * dust);
	} else {
		vec2 s = seam(p, kind);
		if (kind < .5 || (kind > 1.5 && kind < 2.5)) {
			vec2 size = kind < .5 ? vec2(.48, 1.514 / 3.) : vec2(.57, .6365);
			s.x = min(s.x, size.x - s.x);
			s.y = min(s.y, (size.y - s.y) * 1.58);
		}
		float aa = min(.025, length(fwidth(p)));
		float edge = min(s.x, s.y);
		float cloud = grain(p * 5.6);
		float chip = grain(p * 24. + cloud * 1.74);
		float grit = grain(p * 103. + chip * 2.2);
		float crystals = .40 * cloud + .37 * chip + .23 * grit;
		float fog = 1. - smoothstep(.016, .07 + .235 * crystals * crystals, edge);
		vec2 displacement = .007 * (vec2(chip, grit) - .5);
		float fern = plume(vec2(p.x, s.y) + displacement, floor(p.y * 1.57) + 23., aa);
		fern += .63 * plume(vec2(p.y, s.x) + displacement, floor(p.x * 1.67) + 8., aa);
		float frost = fog * (.16 + .67 * crystals) + .36 * fern;
		vec3 ray = normalize(incident);
		vec2 sky = vec2(atan(ray.x, -ray.z), ray.y) + p * .022 + displacement;
		sky += (vec2(cloud, chip) - .5) * .011;
		float trees = .35 * grove(sky, .394, 12.24) + .53 * grove(sky, .305, 21.59);
		float haze = grain(sky * vec2(3., 7.) + vec2(seconds * .038, 0.));
		vec3 blue = mix(vec3(.104, .21, .31), vec3(.31, .455, .63), smoothstep(-.27, .27, sky.y));
		blue *= (.8 + .28 * haze) * (1. - .81 * trees);
		blue += vec3(.08, .119, .14) * (1. + ray.z);
		vec3 glass = mix(blue, vec3(.69, .8, .89), clamp(frost, 0., .94));
		glass *= .7 + .3 * smoothstep(.012, .048, edge);
		ALBEDO = light * glass;
	}
}
