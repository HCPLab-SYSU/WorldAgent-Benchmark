extends RefCounted
## Rocketbox paints the eyes, skin and scalp in different islands of one UV set.
## Give the cornea a smaller highlight and the dark crown a softer edge light.
## Do not apply these coordinates to materials using a different topology.
const SKIN := """
shader_type spatial;
render_mode diffuse_burley,specular_schlick_ggx;
uniform sampler2D pigment : source_color, filter_linear_mipmap_anisotropic;
void fragment() {
	vec3 c = texture(pigment,UV).rgb;
	float cornea = 1.0-smoothstep(.044,.056,length(UV-vec2(.263,.932)));
	float jaw = smoothstep(.598,.655,UV.y)*(1.0-smoothstep(.199,.256,UV.x))*(1.0-cornea);
	float temple = abs(UV.x-.5);
	float crown = max(1.0-smoothstep(.113,.17,UV.y),
		smoothstep(.176,.27,temple)*(1.0-smoothstep(.33,.45,UV.y)));
	float shade = dot(c,vec3(.22,.65,.13));
	float dark = (1.0-smoothstep(.018,.082,shade))*(1.0-smoothstep(.18,.29,UV.y));
	float hair = max(dark,crown);
	float cheek = (1.0-smoothstep(.024,.092,length(vec2(temple-.129,UV.y-.334))))*(1.0-hair);
	c *= 1.0+vec3(.048,-.012,-.024)*cheek;
	// Upper and lower teeth and tongue sit behind the lip edge on separate islands.
	// The exterior lights should lose strength inside the mouth.
	ALBEDO = c*(1.0-.246*jaw);
	AO = 1.0-.62*jaw;
	AO_LIGHT_AFFECT = .57;
	// Spread highlights across the cheeks while retaining the painted skin values.
	float skin_roughness = .71 + .047*cheek - .038*smoothstep(.18,.55,shade);
	ROUGHNESS = mix(mix(skin_roughness,.918,hair),.297,cornea);
	SPECULAR = mix(mix(.245,.064,hair),.5,cornea);
	SPECULAR *= 1.-.59*jaw;
	METALLIC = 0.;
}
"""
static var _skin: Shader


# 通过 GLTFDocument 运行时载入的颜色贴图只有原尺寸。每张纹理只在装配时生成一次，
# 保留原对象，蒙皮材质和发片就能按视距使用同一组缩小贴图。
static func prepare_color(texture: Texture2D) -> void:
	if not texture is ImageTexture or texture.has_meta("portrait_mips"):
		return
	var image := texture.get_image()
	if image and not image.has_mipmaps() and image.generate_mipmaps() == OK:
		texture.set_image(image)
	texture.set_meta("portrait_mips", true)


static func bind(mesh: MeshInstance3D, index: int, mat: StandardMaterial3D) -> void:
	var tag := mat.resource_name
	if tag.ends_with("_head") and mat.albedo_texture:
		if not _skin:
			_skin = Shader.new()
			_skin.code = SKIN
		var skin := ShaderMaterial.new()
		skin.shader = _skin
		skin.resource_name = tag
		skin.set_shader_parameter("pigment", mat.albedo_texture)
		mesh.set_surface_override_material(index, skin)
	elif "opacity" in tag or "haircard" in tag.to_lower():
		# 细发和睫毛在同一张图上，保留覆盖率抗锯齿，提起深发色的掠射反光。
		mat.metallic = 0.
		mat.roughness = .669
		mat.metallic_specular = .18
		mat.rim_enabled = true
		mat.rim = .129
		mat.rim_tint = .718
		mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		# 轻量档的 FXAA 没有多重采样，先用硬裁切剔除睫毛间的稀疏黑点。
		# 管家的稀疏灰发保持原阈值。开启 MSAA 后由覆盖率细分边缘，
		# 两种路径都写入深度，避免透明排序让远侧的发片盖过眼睛。
		var role: String = mesh.get_meta("role", "")
		var threshold := .32
		if role == "pianist":
			threshold = .47
		elif role == "detective":
			threshold = .39
		mat.alpha_scissor_threshold = threshold
		mat.alpha_antialiasing_mode = BaseMaterial3D.ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE
		mat.alpha_antialiasing_edge = threshold * .58
	elif tag == "Material_0.001" and mesh.get_meta("role", "") == "old_lady":
		# 白发与脸部共用不同拓扑的扫描图，保留独立的法线与粗糙度贴图。
		mat.normal_scale = .82
		mat.metallic = 0.
		mat.metallic_specular = .31
