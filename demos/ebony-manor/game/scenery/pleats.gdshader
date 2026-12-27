shader_type spatial;
render_mode cull_disabled;

// Both shades share the static salotto mesh. Follow its 48 folds in local
// metres so the bands stay attached to the silk when the camera rotates.
uniform bool powered = true;
varying vec3 shade_point;

void vertex() {
	vec3 axis = VERTEX.x < 0.0 ? vec3(-2.103, 1.17, -4.127) : vec3(5.49, 1.156, 2.168);
	shade_point = VERTEX - axis;
}

void fragment() {
	float azimuth = atan(shade_point.z, shade_point.x);
	float rib = smoothstep(0.08, 0.97, 0.5 + 0.5 * cos(48.0 * azimuth));
	float h = clamp(shade_point.y / 0.144, -1.0, 1.0);
	float centre = 1.0 - h * h;
	float transmission = (0.68 + 0.32 * centre) * (1.0 - 0.37 * rib);
	ALBEDO = vec3(0.78, 0.583, 0.315) * (powered ? 0.055 : 0.88) * (1.0 - 0.23 * rib);
	ROUGHNESS = 0.83;
	SPECULAR = 0.04;
	EMISSION = powered ? vec3(1.41, 0.775, 0.277) * transmission : vec3(0.0);
}

