extends RefCounted
## 杯肚母线、最大直径和圈足共同决定落桌角。酒面法线在杯身坐标中计算，不跟着杯子滚。
const FOOT := .354
const REST := PI / 2. - atan((.428 - FOOT) / (1.22 - .013))
const BOWL := [
	Vector2(.036, .841), Vector2(.092, .856), Vector2(.178, .882), Vector2(.249, .915),
	Vector2(.317, .964), Vector2(.369, 1.022), Vector2(.403, 1.084), Vector2(.422, 1.15),
	Vector2(.428, 1.22), Vector2(.424, 1.308), Vector2(.408, 1.413), Vector2(.384, 1.531),
	Vector2(.356, 1.655), Vector2(.337, 1.776), Vector2(.333, 1.781), Vector2(.326, 1.777)]
const GLASS := """
shader_type spatial;
render_mode cull_back, depth_draw_never, specular_disabled;
varying float h;
void vertex() { h = VERTEX.y; }
void fragment() {
	float edge = 1.-abs(dot(NORMAL,VIEW));
	float stem = 1.-smoothstep(.84,.94,h);
	vec3 r = reflect(-VIEW,NORMAL);
	// 厚玻璃边缘映入深色护墙，明窗与烛火在杯脚形成两条窄光。
	float glint = exp(-31.*abs(r.x+.63)) + .66*exp(-57.*abs(r.x-.42));
	glint *= smoothstep(-.74,-.26,r.y) * (1.-smoothstep(.54,.82,r.y));
	float wall = .54*smoothstep(.24,.58,edge) + .32*smoothstep(.62,.73,edge);
	float band = exp(-19.*abs(edge-.648));
	float core = .32*stem+.17*abs(r.y);
	ALBEDO = mix(vec3(.018,.045,.066), vec3(.053,.099,.127),stem);
	ROUGHNESS = .27;
	SPECULAR = 0.;
	EMISSION = vec3(1.,.83,.54)*glint*2.4 + vec3(.68,.81,1.)*band*1.3;
	ALPHA = clamp(.116 + wall + core + .73*glint + .54*band, 0., .96);
}
"""
const RED := """
shader_type spatial;
render_mode cull_disabled, specular_disabled;
void fragment() {
	vec3 r = reflect(-VIEW, NORMAL);
	float glint = exp(-39.*abs(r.x+.53)) * smoothstep(.13,.6,r.y);
	float rim = pow(1.-abs(dot(NORMAL,VIEW)), 3.);
	ALBEDO = vec3(.194,.002,.012) * (.73+.24*NORMAL.y);
	EMISSION = vec3(.024,.0,.001)+rim*vec3(.132,.005,.011)+glint*vec3(.21,.061,.032);
	SPECULAR = 0.;
	ROUGHNESS = .56;
}
"""
var _body: Node3D
var _wine: MeshInstance3D
var _profile := PackedVector2Array()


static func support(theta: float) -> float:
	var y := maxf(.338 * absf(sin(theta)), FOOT * absf(sin(theta)) - .013 * cos(theta))
	for p in BOWL:
		y = maxf(y, p.x * sin(theta) - p.y * cos(theta))
	return y


func build(w, cup: Node3D):
	_body = w.group(cup, "GiltCrystal")
	var glass := ShaderMaterial.new()
	glass.shader = Shader.new()
	glass.shader.code = GLASS
	w._mats["crystal"] = glass
	var shape := [Vector2(0., .016), Vector2(.212, .012), Vector2(.338, 0.),
		Vector2(FOOT, .013), Vector2(.349, .026), Vector2(.274, .035),
		Vector2(.137, .053), Vector2(.075, .073), Vector2(.043, .111),
		Vector2(.036, .154), Vector2(.031, .207), Vector2(.028, .715),
		Vector2(.053, .77), Vector2(.057, .791), Vector2(.036, .821)]
	shape.append_array(BOWL)
	w.turn(_body, "crystal", shape).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for bead in [Vector3(.344, .018, .006), Vector3(.042, .127, .006),
			Vector3(.056, .787, .006), Vector3(.343, 1.743, .004), Vector3(.333, 1.778, .006)]:
		w.ring(_body, "gold", Vector3.UP * bead.y, bead.x, bead.z)
	# 手刻麦穗为转动提供非对称的视觉参照。
	for i in 5:
		var twig: Node3D = w.group(_body, "Wheat")
		twig.rotation.y = TAU * i / 5.
		w.line(twig, "gold", Vector3(0., 1.53, .384), Vector3(0., 1.693, .351), .0024)
		for j in 3:
			for side in [-1., 1.]:
				var leaf: Node3D = w.ball(twig, "gold", Vector3(.021 * side, 1.56 + j*.04,
					.377 - .0085*j), Vector3(.015,.058,.006))
				leaf.rotation = Vector3(-.21, 0., -.768 * side)
	var claret := ShaderMaterial.new()
	claret.shader = Shader.new()
	claret.shader.code = RED
	w._mats["claret"] = claret
	_wine = w.mesh(cup, ArrayMesh.new(), "claret")
	_profile.append(Vector2(0., .867))
	for i in range(1, BOWL.size() - 2):
		_profile.append(BOWL[i] - Vector2(.016, 0. if i >= 7 else .019 * (i-7.) / 7.))


func sample(t: float, theta: float, roll: float):
	_body.rotation.y = roll
	_wine.visible = t < 1.78
	if not _wine.visible:
		return
	# 水平液面与各段圆台求交。液面到杯沿开始流出，冲击后余酒随惯性越过杯肚。
	var tilt := maxf(.002, theta + .021 * sin(t*32.-1.) * (1.-smoothstep(1.,1.3,t)))
	var height := minf(1.376 * cos(tilt), 1.776 * cos(tilt) - .321 * sin(tilt))
	height -= .151 * smoothstep(1.533, 1.78, t)
	_fill(tilt, height)


func _fill(tilt: float, height: float):
	const N := 48
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	var s := sin(tilt)
	var c := cos(tilt)
	var ring := 0
	var cap: Array[Vector3] = []
	for j in range(1, _profile.size()):
		var a := _profile[j-1]
		var b := _profile[j]
		# 额外插入液面与两侧轮廓的交点，让近乎水平的液面也有完整的弧边。
		var stops := [0., .25, .5, .75]
		for sign_x in [-1., 1.]:
			var d: float = a.y*c - a.x*s*sign_x - height
			var e: float = b.y*c - b.x*s*sign_x - height
			if d*e < 0.:
				stops.append(d/(d-e))
		if j == _profile.size()-1:
			stops.append(1.)
		stops.sort()
		for u in stops:
			var p := a.lerp(b, u)
			var x := (p.y*c - height) / s
			if x > p.x + .00001:
				continue
			var arc := acos(clampf(x / maxf(.00001, p.x), -1., 1.))
			var slope := (b-a).normalized()
			for k in N+1:
				var phi := arc * (2.*k/N - 1.)
				var radial := Vector3(cos(phi), 0., sin(phi))
				var v := radial * p.x + Vector3.UP * p.y
				out.set_normal(radial*slope.y - Vector3.UP*slope.x)
				out.add_vertex(v)
				if (k == 0 or k == N) and x >= -p.x - .00001:
					cap.append(v)
				if ring and k:
					var m := ring * (N+1) + k
					for n in [m-N-2, m-N-1, m, m, m-1, m-N-2]:
						out.add_index(n)
			ring += 1
	var next := ring * (N+1)
	for i in range(2, cap.size(), 2):
		out.set_normal(Vector3(-s, c, 0.))
		for n in [i-2,i,i+1,i+1,i-1,i-2]:
			out.add_vertex(cap[n])
			out.add_index(next)
			next += 1
	if ring > 1:
		_wine.mesh = out.commit()
	else:
		_wine.hide()
