extends RefCounted
## 本场的毛巾和右侧袋盖。使用原服装的纱线图，裁片在手腕和胸骨的绑定空间生成。
const Wardrobe = preload("res://actors/wardrobe.gd")
const WEAVE := """
shader_type spatial;
render_mode cull_disabled;
uniform sampler2D thread_map : filter_linear_mipmap_anisotropic, repeat_enable;
uniform bool terry;
void fragment() {
	vec2 yarn = UV * (terry ? vec2(3.2, 1.52) : vec2(.84, .27));
	float slub = texture(thread_map, yarn).r - .5;
	float nap = texture(thread_map, yarn * vec2(.25, 1.45)).r - .5;
	vec3 pigment = COLOR.rgb;
	if (terry) {
		float hem = min(UV.x, 1. - UV.x);
		float warp = min(UV.y, 1. - UV.y);
		float stripe = min(abs(hem - .069) - .011, abs(hem - .045) - .003);
		pigment *= mix(vec3(.1, .30, .39), vec3(1.), smoothstep(-.001, .001, stripe));
		pigment *= 1. - .25 * (1. - smoothstep(.001, .004, min(abs(hem - .019), abs(warp - .04))));
	} else {
		float seam = min(min(UV.x, 1. - UV.x) * 3.6, 1. - UV.y);
		float stitch = 1. - smoothstep(.009, .035, abs(seam - .097));
		pigment *= 1. + .54 * stitch * smoothstep(.12, .31, fract(UV.x * 24. + UV.y * 6.));
	}
	ALBEDO = pigment * (1. + .36 * slub + .12 * nap);
	ROUGHNESS = .82 - .17 * nap;
	SPECULAR = .19;
	RIM = .087;
}
"""


static func _finish(parent: Node3D, st: SurfaceTool, label: String, terry: bool) -> MeshInstance3D:
	var mat := ShaderMaterial.new()
	mat.shader = Shader.new()
	mat.shader.code = WEAVE
	mat.set_shader_parameter("thread_map", Wardrobe.thread_map())
	mat.set_shader_parameter("terry", terry)
	st.generate_normals()
	var piece := MeshInstance3D.new()
	piece.name = label
	piece.mesh = st.commit()
	piece.material_override = mat
	parent.add_child(piece)
	return piece


static func _quad(st: SurfaceTool, i: int, stride: int):
	for k in [0, 1, stride, 1, stride + 1, stride]:
		st.add_index(i + k)


static func towel(parent: Node3D) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for row in 33:
		var v := row / 32.
		for col in 81:
			var u := col / 80.
			var side := 2. * u - 1.
			var drop := pow(absf(side), 1.52)
			var pleat := sin(17. * v + 1.72 * u) + .4 * sin(36. * v + drop)
			var x := tanh(5.2 * side) * (.082 + .023 * drop) + .016 * drop * pleat
			var y := .073 - (.357 + .042 * side + .023 * v) * drop
			y += .006 * pleat - .036 * pow(absf(v - .5) * 2., 3.)
			var z := (v - .5) * (.217 + .036 * drop) + .012 * drop * sin(12. * u)
			st.set_uv(Vector2(u, v))
			st.set_color(Color("e6dfcd").srgb_to_linear())
			st.add_vertex(Vector3(x, y, z))
			if row and col:
				_quad(st, (row - 1) * 81 + col - 1, 81)
	return _finish(parent, st, "BathLinen", true)


static func pocket(parent: Node3D) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	# 两道贴边夹着一道暗缝。封闭的袋口随前襟一起转动，里面没有单独道具。
	var bands := [0., .13, .20, .26, .33, .85, .94, 1.]
	var relief := [.0, .005, .004, .001, .006, .009, .006, .0]
	var tones := ["452220", "7c3c32", "5a2c26", "210f10", "613028", "6b3028", "50221d", "311813"]
	for row in bands.size():
		var v: float = bands[row]
		for col in 25:
			var u := col / 24.
			var x := -.182 + .132 * u
			var y := .989 + .052 * u - v * .038 + .004 * v * pow(2. * u - 1., 6.)
			var z := .134 + .068 * u + .01 * sin(PI * u) + float(relief[row])
			st.set_uv(Vector2(u, v))
			st.set_color(Color(tones[row]).srgb_to_linear())
			st.add_vertex(Vector3(x, y, z))
			if row and col:
				_quad(st, (row - 1) * 25 + col - 1, 25)
	return _finish(parent, st, "Welt", false)
