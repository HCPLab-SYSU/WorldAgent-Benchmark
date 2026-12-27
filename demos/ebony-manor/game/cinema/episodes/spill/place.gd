extends RefCounted
const Linen = preload("../sleeve/linen.gd")
const Grip = preload("grip.gd")
const FABRIC := """
shader_type spatial;
render_mode specular_disabled;
uniform bool sleeve;
uniform float soak;
uniform vec3 contact;
uniform vec3 foot;
varying vec3 p;
void vertex() { p = VERTEX; }
float stain(vec2 uv, vec2 radius, float growth) {
	float d = length(uv/radius);
	float a = atan(uv.y,uv.x);
	d += .066*sin(8.*a+.7) + .042*cos(13.*a-1.) + .017*sin(37.*a);
	d += .024*cos(uv.x*142.)*sin(uv.y*193.);
	return (1.-smoothstep(growth-.057,growth+.038,d))*smoothstep(0.,.09,growth);
}
void fragment() {
	vec2 q = sleeve ? vec2(p.y-.222,p.z+.085) : p.xz-vec2(1.581,.055);
	vec2 f = q*1060.;
	float weave = dot(cos(f), 1.-smoothstep(vec2(1.),vec2(4.5),fwidth(f)))*.043;
	float speck = sin(q.x*741.+cos(q.y*979.))*cos(q.y*447.+sin(q.x*415.));
	vec3 base = sleeve ? vec3(.762,.715,.644) : vec3(.611,.421,.242);
	if (!sleeve) {
		float band = abs(p.z)-1.671;
		if (abs(band)<.096 || abs(abs(band)-.132)<.009) base = vec3(.213,.021,.032);
		if (abs(band)<.066 && abs(abs(sin(p.x*17.))*.063-abs(band))<.005)
			base = vec3(.734,.432,.157);
	}
	float depth = 0.;
	if (sleeve) {
		depth = stain(q, vec2(.161,.226), soak);
		depth += stain(q-vec2(.055,.182),vec2(.049,.122),pow(soak,3.));
		depth += stain(q-vec2(-.135,-.179),vec2(.024,.021),soak);
		depth += stain(q-vec2(.172,-.131),vec2(.037,.041),soak);
		depth += stain(q-vec2(-.037,-.207),vec2(.021,.022),soak);
		if (p.x > 0.) depth = 0.;
	} else {
		depth = stain(q,vec2(.486,.531),soak);
		depth += stain(q-vec2(-.358,.322),vec2(.346,.214),pow(soak,2.));
		depth += stain(q-vec2(-.251,-.454),vec2(.234,.179),pow(soak,2.));
		depth += stain(q-vec2(-.394,.614),vec2(.027,.037),soak);
		depth += stain(q-vec2(-.462,.648),vec2(.01,.019),soak);
		depth += stain(q-vec2(.162,-.559),vec2(.026,.029),soak);
		depth += stain(q-vec2(-.612,-.325),vec2(.037,.023),soak);
	}
	depth = clamp(depth,0.,1.);
	vec3 red = mix(vec3(.374,.021,.029), vec3(.142,.001,.009),depth);
	if (!sleeve) {
		// 玻璃只投一层接触暗部，杯肚离开布面时随高度消失。
		vec2 delta = (p.xz-contact.xz)/vec2(.33,.228);
		vec2 halo = (p.xz-foot.xz)/vec2(.092,.224);
		float shadow = .61*exp(-dot(delta,delta)-6.*max(0.,contact.y-.428));
		shadow += .48*exp(-dot(halo,halo)-4.*max(0.,foot.y-.354))*smoothstep(.28,.34,foot.y);
		base *= 1.-shadow;
	}
	ALBEDO = mix(base,red,depth) * (1.+weave+.047*speck);
	ROUGHNESS = .84;
	SPECULAR = 0.;
}
"""
var _fenn: Node3D
var _runner: ShaderMaterial
var _shirt: ShaderMaterial


func build(w, root: Node3D):
	var shade := Shader.new()
	shade.code = FABRIC
	_runner = ShaderMaterial.new()
	_runner.shader = shade
	_shirt = _runner.duplicate()
	_shirt.set_shader_parameter("sleeve", true)
	w._mats["runner"] = _runner
	w._mats["shirt"] = _shirt
	var table: Node3D = w.group(root,"Dinner")
	w.block(table,"runner",Vector3(0.,-.024,0.),Vector3(12.,.048,3.877))
	for edge in [-1.,1.]:
		w.line(table,"gold",Vector3(-6.,.002,edge*1.84),Vector3(6.,.002,edge*1.84),.005)
	# 远侧餐盘、刀和烛台留在焦平面外。
	var plate: Node3D = w.group(table,"China",Vector3(-.521,0.,-2.436))
	w.turn(plate,"ivory",[Vector2(0.,.025),Vector2(.688,.026),Vector2(.853,.068),
		Vector2(1.054,.137),Vector2(1.074,.153),Vector2(1.052,.175),Vector2(.856,.124),
		Vector2(.706,.063),Vector2(0.,.059)])
	w.ring(plate,"gold",Vector3.UP*.173,1.049,.008)
	w.ring(plate,"gold",Vector3.UP*.124,.856,.004)
	w.ring(plate,"enamel",Vector3.UP*.14,.922,.013)
	w.ring(plate,"gold",Vector3.UP*.158,.989,.004)
	var napkin: Node3D = w.group(plate,"Fold")
	napkin.rotation.y = -.49
	Grip._loft(w,napkin,"green",[
		[-.781,.166,0.,.077,.269],[-.686,.162,0.,.09,.259],[-.324,.174,0.,.112,.207],
		[-.151,.206,0.,.126,.155],[.158,.21,0.,.127,.156],[.386,.172,0.,.11,.198],
		[.58,.154,0.,.089,.255],[.748,.149,0.,.063,.285]])
	for side in [-1.,1.]:
		w.ring(napkin,"gold",Vector3(.108*side,.214,0.),.166,.013).rotation.z = PI*.5
		w.line(napkin,"brass",Vector3(.132*side,.329,0.),Vector3(.724*side,.211,0.),.004)
	w.disk(napkin,"brass",Vector3(0.,.214,0.),.166,.205).rotation.z = PI*.5
	var knife: Node3D = w.group(table,"Silver", Vector3(.748,.051,-2.31))
	knife.rotation.x = PI*.5
	w.turn(knife,"steel",[Vector2(0.,-1.012),Vector2(.062,-.968),Vector2(.079,-.759),
		Vector2(.066,.014),Vector2(.041,.183),Vector2(.051,.262),Vector2(.077,.816),
		Vector2(.068,.915),Vector2(.049,.955),Vector2(0.,.972)]).scale.z = .43
	for y in [.068,.123,.871]:
		w.ring(knife,"gold",Vector3.UP*y,.078 if y>.8 else .063,.008).scale.z = .53
	var foot: Node3D = w.group(table,"Candle",Vector3(1.34,0.,-2.262))
	w.turn(foot,"brass",[Vector2(0.,0.),Vector2(.4,.01),Vector2(.411,.067),
		Vector2(.347,.111),Vector2(.261,.14),Vector2(.122,.252),Vector2(.082,.358),
		Vector2(.059,.732),Vector2(.128,.829),Vector2(.073,.912),Vector2(.074,2.7)])
	for y in [.076,.118,.81]:
		w.ring(foot,"gold",Vector3.UP*y,.393 if y<.1 else (.327 if y<.2 else .119),.009)
	_fenn = w.group(root,"Fenn")
	var sleeve: Node3D = w.group(_fenn,"ShirtCuff")
	sleeve.rotation.x = PI*.5
	w.turn(sleeve,"shirt",[Vector2(.298,-.41),Vector2(.333,.024),Vector2(.341,.274),
		Vector2(.334,.326),Vector2(.324,.338),Vector2(.306,.329),Vector2(.292,.301),
		Vector2(.287,.202),Vector2(.124,.158)]).scale.z = .913
	for y in [.291,.316]:
		w.ring(sleeve,"salt",Vector3.UP*y,.338,.003).scale.z = .913
	_coat_sleeve(w, sleeve)
	w.ring(sleeve,"thread",Vector3.DOWN*.048,.401,.004)
	for i in 3:
		var button: Node3D = Linen.button(w,sleeve,Vector3(-.286,-.164-.161*i,-.278),true)
		button.quaternion = Quaternion(Vector3.UP,Vector3(-.72,0.,-.692))
	# 手腕顺着袖口向画外弯，溅到酒才缩手。
	var wrist: Node3D = w.group(_fenn,"Wrist",Vector3(0.,-.027,.296))
	wrist.rotation.y = -1.522
	Grip.resting(w,wrist)


static func _coat_sleeve(w, sleeve: Node3D):
	# 肘部在后排烛台前转向上臂。袖身一体放样，绕局部 X 弯曲，保留细条纹的横向坐标。
	const ELBOW := 1.64
	const RADIUS := 1.04
	const ARC := RADIUS * PI * .5
	var profile := PackedVector2Array([Vector2(.558,-5.85)])
	for i in range(16,-1,-1):
		var length := ELBOW + ARC * i / 16.
		profile.append(Vector2(.404 + .064 * (length - 1.27), -length))
	profile.append_array(PackedVector2Array([Vector2(.404,-1.27),Vector2(.428,-.997),
		Vector2(.392,-.838),Vector2(.416,-.615),Vector2(.4,-.066),Vector2(.395,-.014),
		Vector2(.376,.006),Vector2(.331,-.009)]))
	var coat: MeshInstance3D = w.turn(sleeve,"worsted",profile,.023)
	var arrays := coat.mesh.surface_get_arrays(0)
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	for i in points.size():
		var distance := -points[i].y - ELBOW
		if distance <= 0.:
			continue
		var angle := minf(distance, ARC) / RADIUS
		var center := Vector3(0., -ELBOW - RADIUS * sin(angle),
			RADIUS * (cos(angle) - 1.) - maxf(0., distance - ARC))
		points[i] = center + Vector3(points[i].x,0.,points[i].z).rotated(Vector3.RIGHT,angle)
		normals[i] = normals[i].rotated(Vector3.RIGHT,angle)
	arrays[Mesh.ARRAY_VERTEX] = points
	arrays[Mesh.ARRAY_NORMAL] = normals
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	coat.mesh = mesh


func sample(t: float, cup: Transform3D):
	_runner.set_shader_parameter("contact",cup * Vector3(0.,1.22,0.))
	_runner.set_shader_parameter("foot",cup.origin)
	var startle := smoothstep(1.619,2.171,t)
	_fenn.position = Vector3(2.201+.238*startle,.413+.053*startle,-.218-.187*startle)
	_fenn.rotation.z = -.193 * startle
	_shirt.set_shader_parameter("soak", .73*smoothstep(1.517,1.692,t)+.27*smoothstep(1.639,3.832,t))
	_runner.set_shader_parameter("soak", .664*smoothstep(1.553,1.891,t)+.336*smoothstep(1.83,3.82,t))
