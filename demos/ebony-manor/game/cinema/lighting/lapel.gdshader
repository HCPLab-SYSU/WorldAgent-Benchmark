shader_type spatial;
render_mode cull_disabled, diffuse_lambert, specular_schlick_ggx;

// 作家配饰的顶点色 A=0x50 是缝线和滚绳。远景略增绳径，让驳头
// 与底布之间的缝隙少于一个采样点，近景保留原本的截面。
void vertex() {
	if (abs(COLOR.a - 80.0 / 255.0) < 0.002) {
		float distance_m = length((MODELVIEW_MATRIX * vec4(VERTEX, 1.0)).xyz);
		VERTEX += NORMAL * (0.00072 * smoothstep(2.5, 4.5, distance_m));
	}
}

// 作家的 1.7 毫米滚边在远景只有一两个像素。多重采样时，片元中心
// 可能在细三角形外。先约束插值，再将染色顶点转成线性颜色。
void fragment() {
	vec4 swatch = clamp(COLOR, vec4(0.0), vec4(1.0));
	float suede = step(0.42, swatch.a) - step(0.68, swatch.a);
	float brass = step(0.68, swatch.a);
	vec2 yarn = vec2(UV.x + 0.36 * UV.y, UV.y - 0.36 * UV.x) * 183.0;
	float fade = 1.0 - smoothstep(0.21, 0.6, length(fwidth(yarn)));
	float grain = fade * cos(TAU * yarn.x) * cos(TAU * yarn.y);

	// 掠射时用织物染色表现绒边。保留房间光和阴影，黄铜纽扣仍有金属反射。
	float facing = dot(NORMAL, VIEW);
	float edge = 1.0 - clamp(facing, 0.0, 1.0);
	NORMAL = normalize(NORMAL + VIEW * max(0.0, 0.08 - facing));
	ALBEDO = pow(swatch.rgb, vec3(2.2)) * (1.0 + (1.0 - brass) * (0.08 * grain + 0.22 * edge * edge));
	ROUGHNESS = 0.83 - 0.12 * suede - 0.36 * brass;
	SPECULAR = 0.14 + 0.05 * suede + 0.22 * brass;
	METALLIC = 0.61 * brass;
}
