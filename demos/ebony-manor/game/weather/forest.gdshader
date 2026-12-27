shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;

// Red is the snow mask, green the light gathered by each tuft, blue its height.
uniform float day;
uniform float squall;
varying vec3 tint;

void vertex() {
	vec3 side = normalize(MODEL_NORMAL_MATRIX * NORMAL);
	float rim = .5 + .5 * dot(side, normalize(vec3(-.74,.53,-.41)));
	vec3 needles = mix(vec3(.004,.013,.020), vec3(.017,.054,.064), day);
	vec3 frost = mix(vec3(.131,.226,.372), vec3(.653,.817,.978), day);
	float cover = smoothstep(.21,.72,COLOR.r * (1. + .18 * squall));
	vec3 base = mix(needles, frost, cover);
	float exposure = (.18 + .79 * rim) * (.31 + .86 * COLOR.b);
	tint = base * (.47 + .79 * COLOR.g) * exposure * INSTANCE_CUSTOM.x;
	tint += 4. * day * (1. - day) * max(rim - .66, .0) * vec3(.78,.346,.176) * cover;
}

void fragment() {
	ALBEDO = tint;
}
