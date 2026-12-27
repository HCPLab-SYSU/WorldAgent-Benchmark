shader_type spatial;
render_mode unshaded, cull_back, shadows_disabled;

// Physical windows carry the projection, not a full-screen snow pass.
// The arguments are sampled from the presentation clock, never TIME.
uniform sampler2D crowns : source_color, filter_linear_mipmap_anisotropic, repeat_disable;
uniform sampler2D panorama : filter_linear, repeat_enable;
uniform bool has_spruces = false;
uniform bool has_panorama = false;
uniform float seconds = 0.0;
uniform float day : hint_range(0.0, 1.0) = 0.68;
uniform bool storm = true;
uniform float floor_y = 0.0;
instance uniform int visible_walls = 15;
varying vec3 glass_position;
varying vec3 glass_normal;

void vertex() {
	// Collapse hidden sides to zero-area triangles before rasterization.
	if (visible_walls != 15 && (visible_walls & (1 << int(UV2.x + .5))) == 0) {
		VERTEX = vec3(0.);
	}
	glass_position = (MODEL_MATRIX * vec4(VERTEX, 1.)).xyz;
	glass_normal = normalize(MODEL_NORMAL_MATRIX * NORMAL);
}

float hash2(vec2 p) {
	vec3 q = fract(vec3(p.xyx) * vec3(.1031, .103, .0973));
	q += dot(q, q.yzx + 33.33);
	return fract((q.x + q.y) * q.z);
}

float noise2(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3. - 2. * f);
	return mix(mix(hash2(i), hash2(i + vec2(1., 0.)), f.x),
	           mix(hash2(i + vec2(0., 1.)), hash2(i + vec2(1.)), f.x), f.y);
}

// Avoid discontinuities in mip selection as the view crosses from one
// tree to the next. Each of the four rows is sampled at a different depth.
vec3 tree_line(vec3 bg, vec2 p, float spacing, float seed, float mist) {
	float cell = p.x / spacing + seed;
	float k = floor(cell);
	float h = 1.48 + .88 * hash2(vec2(k, seed));
	float s = hash2(vec2(seed, k + 2.));
	float x = (fract(cell) - .5) * (1.068 + .24 * s) + .5;
	float y = (p.y / spacing + .13 * s) / h;
	float mask = step(0., min(x, y)) * step(max(x, y), 1.);
	vec2 uv = vec2((floor(s * 4.) + clamp(x, .008, .992)) * .25, 1. - clamp(y, .001, .999));
	vec2 g = vec2(.307, -1. / h) / spacing;
	vec4 c = textureGrad(crowns, uv, dFdx(p) * g, dFdy(p) * g);
	vec3 needles = c.rgb * vec3(.68, .96, 1.21) + vec3(.016, .037, .077);
	needles *= .83 + .28 * s + .067 * clamp(y, 0., 1.);
	vec3 veil = mix(vec3(.294, .503, .762), bg, .38);
	float lower = (1. - smoothstep(.03, .53, y)) * .68;
	float fog = max(lower, mist * (storm ? 1. : .73));
	return mix(bg, mix(needles, veil, fog), mask * c.a * smoothstep(0., .11, y));
}

float flurry(vec2 p, float rate, float radius, float seed) {
	float t = seconds * rate;
	vec2 field = p + vec2(t * .431 + .31 * sin(.53 * t + seed), t);
	vec2 key = floor(field);
	float r = hash2(key + seed);
	vec2 centre = vec2(.5 + .36 * sin(64. * r + .76 * t), .18 + .64 * hash2(key.yx - seed));
	vec2 v = fract(field) - centre;
	v.x -= v.y * .305;
	float aa = max(.004, fwidth(p.x) + fwidth(p.y)) * .34;
	float rad = radius * (.36 + .64 * r * r);
	float d = length(v * vec2(1., .61));
	return (1. - smoothstep(rad * .18, rad + aa, d)) * min(1., rad / aa) * (.38 + .62 * r);
}

vec3 hills(vec2 p, vec2 slope) {
	float alt = (p.y - 1.43) * .107 + slope.y * .28;
	float az = p.x * .045 + slope.x * .31;
	float blue = smoothstep(-.18, .32, alt);
	vec3 col = mix(vec3(.408, .704, 1.012), vec3(.274, .516, .962), blue);
	float peaks = 1. - abs(2. * fract(az * 4.36 + .33) - 1.);
	float ridge = .036 + peaks * .107 + noise2(vec2(az * 16., 3.)) * .046
	            + noise2(vec2(az * 69., 3.)) * .018 + noise2(vec2(az * 147., 7.)) * .009;
	float relief = noise2(vec2(az * 112. + alt * 24., 18. + alt * 27.)) * .047;
	vec3 crags = mix(vec3(.147, .316, .53), vec3(.67, .812, .998),
			smoothstep(ridge - .042, ridge + .019, alt + relief));
	col = mix(crags, col, smoothstep(ridge - .007, ridge + .01, alt));
	if (has_panorama) {
		vec2 view = vec2(.421 + atan(slope.x) * .139 + p.x * .016, .407 - .145 * alt);
		vec3 hdr = texture(panorama, view).rgb;
		float lum = dot(hdr, vec3(.212, .72, .068));
		float canopy = lum / (lum + .323);
		vec3 forest = mix(vec3(.135, .242, .41), vec3(.993, 1.36, 2.12), canopy);
		col = mix(col, forest, .305 - .132 * blue);
	}
	float snow_field = 1. - smoothstep(-.31, -.055, alt);
	return mix(col, vec3(.608, .898, 1.309), snow_field);
}

void fragment() {
	// VIEW is parallel for a cutaway and diverges naturally for a close-up.
	vec3 ray = -normalize(mat3(INV_VIEW_MATRIX) * VIEW);
	vec3 n = normalize(glass_normal);
	vec3 along = normalize(cross(n, vec3(0., 1., 0.)));
	vec2 slope = vec2(dot(ray, along), ray.y) / max(-dot(n, ray), .28);
	vec2 p = vec2(dot(glass_position, along), glass_position.y - floor_y);
	vec3 col = hills(p, slope);
	if (has_spruces) {
		col = tree_line(col, p + (slope + vec2(0., .49)) * 7.56, 3.46, 14.5, .75);
		col = tree_line(col, p + (slope + vec2(0., .56)) * 4.38, 2.96, 9.71, .56);
		col = tree_line(col, p + (slope + vec2(0., .63)) * 2.61, 2.31, 18.08, .36);
		col = tree_line(col, p + (slope + vec2(0., .635)) * 1.39, 1.837, 26.396, .137);
	}
	vec2 pane = fract(UV * vec2(3., 4.7));
	vec2 edge = min(UV, 1. - UV);
	vec2 sash = min(pane, 1. - pane) * vec2(.747, .657);
	float ice = noise2(p * 19.) * .68 + noise2(p * 68.) * .32;
	float frost = 1. - smoothstep(.02, .064 + .076 * ice, min(sash.x, sash.y));
	frost += max(0., UV.y - .76) * 2. + 1. - smoothstep(.02, .071, min(edge.x, edge.y));
	col += frost * (.011 + .153 * ice) * vec3(.851, .936, 1.);
	col += .026 * vec3(.9, 1.31, 1.68);
	float dusk = 4. * day * (1. - day);
	vec3 light = mix(vec3(.048, .098, .171), vec3(.847, .941, 1.14), day);
	light += vec3(.158, .051, .042) * dusk;
	col *= light;
	if (storm) {
		float flakes = .94 * flurry((p + 1.15 * slope) * 2.84, 2.16, .037, 1.121)
		             + .93 * flurry((p + .63 * slope) * 1.87, 1.82, .035, 2.4)
		             + flurry((p + .27 * slope) * 1.42, 1.03, .028, 8.901);
		col += vec3(1.42, 1.617, 1.861) * flakes * (.25 + .75 * day);
	}
	ALBEDO = col;
}

