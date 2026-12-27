extends RefCounted
## 水渍在原衣片坐标里晕开。水珠从外袖、衬衫边脱离，按片时重算，暂停时不会继续掉。
const Textile = preload("res://actors/ensemble_fabric.gd")
const WET := """
	float reach = smoothstep(.196, .235, abs(cut.x));
	float speckle = texture(fibers, (cut.xy + .49 * cut.z) * .61).r;
	float wick = .04 * speckle + .009 * sin(cut.x * 159. + .41 * cut.y);
	float top = smoothstep(1.345, 1.49, cut.y + wick);
	float cuff = reach * (1. - smoothstep(.963, 1.112, cut.y - wick));
	float hem = 1. - smoothstep(.875, .984, cut.y - wick);
	float wet = max(top, max(hem, cuff)) * cloth;
	ALBEDO *= 1. - .54 * wet;
	ROUGHNESS = mix(ROUGHNESS, .29 + .11 * slub, wet);
	SPECULAR += .38 * wet;
	RIM += .26 * wet;
	// 肩缝上的残雪和湿绒反光，露出原来的格纹。
	float snow = smoothstep(.63, .96, speckle + .27 * slub) * smoothstep(.76, 1., top) * cloth;
	ALBEDO += vec3(.38, .49, .56) * snow;
	EMISSION = vec3(.038, .059, .08) * snow + vec3(.014, .022, .036) * wet * edge * edge;
}
"""
const WATER := """
shader_type spatial;
render_mode cull_back, depth_prepass_alpha;
void fragment() {
	float rim = pow(1. - max(0., dot(NORMAL, VIEW)), 2.);
	float glint = smoothstep(.894, .99, dot(NORMAL, normalize(vec3(-.45, .64, .57))));
	float back = smoothstep(.75, .96, dot(NORMAL, normalize(vec3(.15, -.81, .47))));
	ALBEDO = vec3(.09, .23, .31);
	ROUGHNESS = .115;
	SPECULAR = .86;
	EMISSION = vec3(.66, .85, 1.) * (.064 + rim * .76 + glint * .93 + back * .34);
	ALPHA = min(.99, .59 + rim + glint + back);
}
"""
const CUFF := [
	Vector3(-.313, .872, .038), Vector3(-.286, .884, .013),
	Vector3(.332, .883, .082), Vector3(.319, .883, .055)
]
var _body: MeshInstance3D
var _dry: ShaderMaterial
var _wet: ShaderMaterial
var _beads: Array[MeshInstance3D] = []


func prepare(parent: Node3D, actor: Node3D):
	_body = actor.find_child("Tailoring", true, false)
	_dry = _body.get_surface_override_material(0)
	# 保留原来的染料、纤维、法线与裁片查表，只在这个实例的 fragment() 末尾加湿。
	_wet = _dry.duplicate()
	var fabric := Shader.new()
	fabric.code = Textile.TEXTILE.left(Textile.TEXTILE.rfind("}")) + WET
	_wet.shader = fabric
	var water := ShaderMaterial.new()
	water.shader = Shader.new()
	water.shader.code = WATER
	var drop := SphereMesh.new()
	drop.radial_segments = 12
	drop.rings = 8
	drop.radius = 1.
	drop.height = 2.
	drop.material = water
	for i in CUFF.size():
		var bead := MeshInstance3D.new()
		bead.name = "Melt%d" % i
		bead.mesh = drop
		bead.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(bead)
		_beads.append(bead)


func sample(wrist: Transform3D, left: Transform3D, entry: float):
	if _body.get_surface_override_material(0) != _wet:
		_body.set_surface_override_material(0, _wet)
	for i in _beads.size():
		var bead := _beads[i]
		bead.show()
		# 「袖口还在滴水」时，两处缝线先后汇成水珠。
		var period := 42. + 11. * i
		var phase := fposmod(entry + float([41., 34., 5., 15.][i]) + .00001, period)
		var growing := smoothstep(15., period, phase)
		var falling := phase < 12.
		var radius := (.0056 if i % 2 == 0 else .0041) * (1. if falling else .41 + .59 * growing)
		var point: Vector3 = (wrist if i < 2 else left) * CUFF[i]
		var size := Vector3.ONE * radius
		size.y *= 1. + .62 * growing
		if falling:
			var sec := phase / 30.
			size.y *= 1.35 + 3.8 * sec
			point.y -= 4.905 * sec * sec
		bead.global_transform = Transform3D(Basis.from_scale(size), point - Vector3.UP * size.y * .63)


func restore():
	if is_instance_valid(_body) and _body.get_surface_override_material(0) == _wet:
		_body.set_surface_override_material(0, _dry)
	for bead in _beads:
		if is_instance_valid(bead):
			bead.hide()
