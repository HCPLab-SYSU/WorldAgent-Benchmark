shader_type sky;

uniform sampler2D vapour : filter_linear_mipmap, repeat_enable;
uniform float day;
uniform float squall;

float billows(vec2 p) {
	float low = textureLod(vapour, p, 0.).r;
	float high = textureLod(vapour, mat2(vec2(.8, -.6), vec2(.6, .8)) * p * 3.1, 0.).r;
	return low * .76 + high * .24;
}

void sky() {
	vec3 v = EYEDIR;
	float altitude = clamp(v.y, 0., 1.);
	float dusk = 4. * day * (1. - day);
	vec3 light = normalize(vec3(-.74,.53,-.41));
	vec3 moon = normalize(vec3(.39,.375,-.87));
	float d = length(v - moon);
	float silver = exp(-5.8 * d);
	float west = pow(max(0., dot(v, light)), 4.);
	vec3 zenith = mix(vec3(.005,.013,.038), vec3(.105,.249,.437), day);
	vec3 rim = mix(vec3(.105,.179,.281), vec3(.97,1.18,1.4), day);
	rim += vec3(.66,.29,.175) * dusk * (.49 + west);
	vec3 sky_tint = mix(rim, zenith, 1. - exp(-altitude * 3.69));
	vec3 light_tint = mix(vec3(.35,.62,1.), vec3(1.,.834,.64), day);
	float shaft = mix(silver, west, day);
	sky_tint += light_tint * (shaft * .38 + day * pow(west, 10.) * 1.21);
	if (v.y > -.09) {
		// Spherical shell projection bends at the horizon without a pole seam.
		vec2 p = v.xz / (altitude + sqrt(altitude * altitude + .052));
		float veil = billows(p * .41 + vec2(.15,.22));
		vec2 q = p * vec2(.283,.355) + .088 * veil;
		float n = billows(q);
		float light_n = billows(q + .013 * mix(moon.xz, light.xz, day));
		float edge = clamp((n - light_n) * 2.78, -.37, .42);
		float cloudy = smoothstep(.34 - squall * .13, .71, n + .16 * (veil - .5));
		vec3 base = mix(vec3(.018,.037,.071), vec3(.26,.375,.49), day);
		vec3 ice = mix(vec3(.11,.179,.26), vec3(1.36,1.45,1.55), day);
		vec3 cloud = mix(base, ice, clamp(.62 - n * .55 + edge + shaft * .38, .0, 1.));
		cloud += light_tint * shaft * (.22 + .42 * edge);
		cloud += dusk * vec3(.43,.145,.064) * (west + .21) * (.87 - altitude);
		cloud = mix(rim, cloud, smoothstep(.0,.26,altitude) * (.98 - .23 * squall));
		float stars = 0.;
		if (!AT_CUBEMAP_PASS && day < .42) {
			vec3 px = v * 275.;
			vec3 cell = fract(floor(px) * vec3(.1031,.11369,.13787));
			cell += dot(cell, cell.yzx + 19.19);
			float seed = fract((cell.x + cell.y) * cell.z);
			stars = smoothstep(.994, 1., seed) * (1. - smoothstep(.0,.175,length(fract(px) - .5)));
		}
		float disc = 1. - smoothstep(.020,.0218,d);
		float maria = textureLod(vapour, (v.xy - moon.xy) * 4.7, 0.).r;
		sky_tint += vec3(.78,.91,1.) * (1. - smoothstep(.01,.42,day)) *
			(disc * (1.34 + 1.95 * maria) + .48 * exp(-27. * d) + .87 * stars * smoothstep(.1,.42,altitude));
		sky_tint = mix(sky_tint, cloud, cloudy);
	}
	COLOR = mix(sky_tint, rim * .22, smoothstep(0.,.28,-v.y));
}
