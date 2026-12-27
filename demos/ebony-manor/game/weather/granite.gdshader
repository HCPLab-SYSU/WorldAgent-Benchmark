shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, fog_disabled;

uniform sampler2D stone : filter_linear_mipmap, repeat_enable;
uniform float day;
uniform float squall;
varying vec3 place;

void vertex() {
	place = VERTEX;
}

void fragment() {
	vec3 normal = normalize(cross(dFdx(place),dFdy(place)));
	if (normal.y < 0.) { normal = -normal; }
	float r = length(place - INV_VIEW_MATRIX[3].xyz);
	vec2 p = vec2(place.x + place.z * .69, place.y + place.z * .22 - place.x * .28);
	float spine = texture(stone, p / vec2(43.,154.)).r;
	float strata = texture(stone, p / vec2(272.,55.) + .032 * spine).r;
	float talus = texture(stone, place.xz * .045).r;
	vec3 sun = normalize(vec3(-.74,.53,-.41));
	float lit = clamp(dot(normal, sun) + .17 * (talus - .5), .0, 1.);
	float cap = smoothstep(.41,.71, normal.y + .48 * (spine - .5) + .35 * (strata - .5)
		+ .21 * smoothstep(38.,85.,place.y));
	vec3 shale = mix(vec3(.009,.018,.041), vec3(.048,.084,.146), day) * (.37 + strata + .61 * spine);
	vec3 ice = mix(vec3(.065,.133,.223), vec3(.30,.46,.68), day);
	vec3 slope = mix(shale, ice, cap) * (.75 + talus * .46);
	float dusk = 4. * day * (1. - day);
	vec3 light = mix(vec3(.093,.145,.23), vec3(.81,.86,.91), day);
	slope += (light + dusk * vec3(.74,.321,.13)) * lit * (.14 + .86 * cap);
	// Veils gather below the ridgelines. Keep the upper snowfields distinct
	// from the sky even when a dense storm obscures the lower forest.
	vec3 fog = mix(vec3(.087,.152,.247), vec3(.519,.743,1.0), day);
	fog += dusk * vec3(.274,.129,.084);
	float low = 1. - smoothstep(14., 52., place.y + (strata - .5) * 14.);
	float haze = 1. - exp(-r * (.00218 + .00171 * squall + .0021 * low));
	ALBEDO = mix(slope, fog, haze);
}
