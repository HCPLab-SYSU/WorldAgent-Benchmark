extends RefCounted
## 布面按分米采样。酒渍随棉布起伏，渗色边缘和小滴都在布纤维上。
const WEAVE := """
shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;
uniform int textile;
varying vec3 p;
void vertex() { p = VERTEX; }
float hash(vec2 a) {
	vec3 q = fract(vec3(a.xyx)*vec3(.1031,.1030,.0973));
	q += dot(q, q.yzx + 33.33);
	return fract((q.x+q.y)*q.z);
}
float mottling(vec2 a) {
	vec2 i = floor(a);
	vec2 f = fract(a);
	f = f*f*(3.-2.*f);
	return mix(mix(hash(i),hash(i+vec2(1.,0.)),f.x),
		mix(hash(i+vec2(0.,1.)),hash(i+vec2(1.)),f.x),f.y);
}
float drop(vec2 a, vec2 center, vec2 size) {
	return 1.-smoothstep(.76,1.12,length((a-center)/size));
}
void fragment() {
	vec2 q = p.xz;
	float linen = textile == 2 ? 0. : 1.;
	float frequency = mix(772.,1210.,linen);
	vec2 yarn = frequency * q;
	vec2 coverage = 1. - smoothstep(vec2(1.),vec2(4.1),fwidth(yarn));
	float weave = dot(cos(yarn),coverage)*.043;
	float grain = mottling(q*172.) - .5;
	float tint = mottling(q*12.);
	vec3 cloth = mix(vec3(.019,.033,.065),vec3(.819,.792,.707),linen);
	if (textile == 2) {
		float thread = q.x*60.8 + .21*sin(q.y*7.3+q.x*8.);
		float stripe = smoothstep(.945,.999,cos(thread));
		cloth += vec3(.017,.019,.028) * stripe;
		cloth *= 1. + .058*sin((q.x-q.y)*297.)*coverage.x;
	}
	if (textile == 1) {
		vec2 a = q - vec2(-.304,.033);
		vec2 b = vec2(.85*a.x-.53*a.y,.53*a.x+.85*a.y);
		float stain = length(b/vec2(.255,.163));
		stain -= .34*(mottling(a*13.)-.5) + .102*(mottling(a*48.)-.5) + .068*grain;
		float pool = 1. - smoothstep(.82,1.08,stain);
		float rim = 1. - smoothstep(.02,.117,abs(stain-.902));
		float run = drop(a,vec2(.211,-.137),vec2(.091,.047)) +
			drop(a,vec2(-.225,.151),vec2(.032,.03)) +
			drop(a,vec2(-.159,.205),vec2(.021,.013)) +
			drop(a,vec2(.133,-.203),vec2(.036,.023)) +
			drop(a,vec2(.255,-.226),vec2(.009,.012));
		float depth = clamp(pool + run,0.,1.);
		vec3 wine = mix(vec3(.164,.011,.03),vec3(.339,.032,.076),tint);
		cloth = mix(cloth,vec3(.585,.202,.231),1.-smoothstep(.92,1.19,stain));
		cloth = mix(cloth,wine,depth);
		cloth *= 1. - .36 * rim;
	}
	ALBEDO = cloth * (1. + weave + .133*grain + .046*(tint-.5));
	ROUGHNESS = .83 + grain*.1;
	SPECULAR = .21;
	RIM = .126;
	RIM_TINT = .71;
}
"""


static func materials(w):
	var shader := Shader.new()
	shader.code = WEAVE
	for i in 3:
		var cloth := ShaderMaterial.new()
		cloth.shader = shader
		cloth.set_shader_parameter("textile", i)
		w._mats[["cotton", "stained", "worsted"][i]] = cloth
	for key in ["salt", "thread", "jet", "pewter", "soot", "silver"]:
		var mat: StandardMaterial3D = w._mats.paper.duplicate()
		var spec: Array = {
			"salt":["deceb1",.74,.0], "thread":["485169",.81,.0], "jet":["242235",.32,.18],
			"pewter":["718193",.27,.76], "soot":["373641",.5,.57], "silver":["eef3fa",.23,.76]
		}[key]
		mat.albedo_color = Color(spec[0])
		mat.roughness = spec[1]
		mat.metallic = spec[2]
		mat.metallic_specular = .47
		mat.normal_scale = .144
		w._mats[key] = mat


static func grid(w, parent: Node3D, finish: String, bounds: Rect2, height: Callable, columns := 88, rows := 95) -> MeshInstance3D:
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for row in rows + 1:
		for col in columns + 1:
			var x := bounds.position.x + bounds.size.x * col / columns
			var z := bounds.position.y + bounds.size.y * row / rows
			var y := float(height.call(x, z))
			var dx := float(height.call(x-.001, z)) - float(height.call(x+.001, z))
			var dz := float(height.call(x, z-.001)) - float(height.call(x, z+.001))
			out.set_normal(Vector3(dx, .002, dz).normalized())
			out.add_vertex(Vector3(x, y, z))
			if row and col:
				var n := row * (columns + 1) + col
				for i in [n-columns-2, n-columns-1, n, n, n-1, n-columns-2]:
					out.add_index(i)
	return w.mesh(parent, out.commit(), finish)


static func button(w, root: Node3D, at: Vector3, dark: bool):
	var rim := "brass" if dark else "ivory"
	var fill := "jet" if dark else "ivory"
	var yarn := "thread" if dark else "salt"
	var button: Node3D = w.group(root, "Horn" if dark else "Shell", at)
	w.disk(button, fill, Vector3(0,.019,0),.069,.031,.067)
	w.ring(button, rim, Vector3(0,.034,0), .062,.005)
	w.ring(button, fill, Vector3(0,.035,0),.049,.003)
	for i in 4:
		var point := Vector3(.022,.035,0.).rotated(Vector3.UP, PI*.5*i + .53)
		w.disk(button, "ink", point, .007, .002)
		if i < 2:
			w.line(button, yarn, point, Vector3(-point.x,.036,-point.z), .0044)
	return button
