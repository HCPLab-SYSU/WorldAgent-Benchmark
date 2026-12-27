extends RefCounted

var stage: Node3D
var fires: Array[ShaderMaterial] = []
var lamps: Array[Node3D] = []


func card(
	width: float, height: float, at: Vector3, angles: Vector3, code: String, params: Dictionary
) -> MeshInstance3D:
	var layer = MeshInstance3D.new()
	var mesh = QuadMesh.new()
	mesh.size = Vector2(width, height)
	var fx := ShaderMaterial.new()
	var shader := Shader.new()
	shader.code = code
	fx.shader = shader
	for name in params:
		fx.set_shader_parameter(name, params[name])
	mesh.material = fx
	layer.mesh = mesh
	layer.position = at
	layer.rotation_degrees = angles
	layer.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	stage.add_child(layer)
	return layer


const CONTACT = """
shader_type spatial;
render_mode unshaded,cull_disabled,blend_mix,depth_draw_never;
uniform float amount;
void fragment(){
 vec2 d=UV*2.-1.;
 float f=max(0.,1.-dot(d,d));
 ALBEDO=vec3(.007,.003,.006);
 ALPHA=amount*f*f;
}
"""


func shade(x: float, z: float, w: float, d: float, a: float, y: float = .027, deg: float = 0.):
	card(w, d, Vector3(x, y, z), Vector3(-90, deg, 0), CONTACT, {"amount": a})


const FOREST = """
shader_type spatial;
render_mode unshaded,cull_disabled,shadows_disabled;
uniform sampler2D sky : filter_linear,repeat_enable;
void fragment(){
 vec2 u=vec2(.447+.328*UV.x,.403+.13*UV.y);
 vec3 t=texture(sky,u).rgb;
 vec3 c=mix(vec3(.09,.171,.29),vec3(.381,.553,.976),t/(t+2.948));
 ALBEDO=c*1.95+vec3(.02,.038,.055);
}
"""
const GLOW = """
shader_type spatial;
render_mode unshaded,cull_disabled,blend_add,depth_draw_never;
uniform float lum;
uniform vec3 tint;
void vertex(){
 MODELVIEW_MATRIX=VIEW_MATRIX*mat4(INV_VIEW_MATRIX[0],INV_VIEW_MATRIX[1],INV_VIEW_MATRIX[2],MODEL_MATRIX[3]);
}
void fragment(){
 float q=max(0.,1.-2.*length(UV-vec2(.5)));
 ALBEDO=tint*lum;
 ALPHA=q*q*q;
}
"""
const FIRE = """
shader_type spatial;
render_mode unshaded,blend_add,cull_disabled,depth_draw_never;
uniform float seed;
uniform float moment;
float hash(vec2 p){
 vec3 c=fract(vec3(p.xyx)*vec3(.1031,.1030,.0973));c+=dot(c,c.yzx+33.33);return fract((c.x+c.y)*c.z);
}
float noise(vec2 p){
 vec2 i=floor(p),u=fract(p);u=u*u*(3.-2.*u);
 return mix(mix(hash(i),hash(i+vec2(1,0)),u.x),mix(hash(i+vec2(0,1)),hash(i+1.),u.x),u.y);
}
void fragment(){
 vec2 p=UV;
 float y=1.-p.y; p.x+=.024*sin(13.*y-2.91*moment+seed);
 p.x+=sin(y*9.0+seed-moment*3.)*.028; p.y+=moment*.938;
 float f=noise(vec2(12.,4.)*p+seed)*.59+noise(vec2(26.,8.)*p+seed)*.28+noise(vec2(51.,12.)*p+seed)*.13;
 float a=(f+.31-y*.78-abs(p.x-.5)*.974);
 float flame=smoothstep(.08,.358,a)*smoothstep(0.,.13,y);
 vec3 c=mix(vec3(1.05,.083,.005),vec3(2.07,.604,.082),smoothstep(.184,.58,a));
 ALBEDO=c;
 ALPHA=flame*.54*smoothstep(.0,.22,1.-y)*smoothstep(0.,.15,min(p.x,1.-p.x));
}
"""


func glow(p: Vector3, size: float, lum: float, c: Vector3):
	card(size, size, p, Vector3.ZERO, GLOW, {"lum": lum, "tint": c})


func dress(node: Node3D, panorama: Texture2D):
	stage = node
	var pane = card(
		9.5,
		4.62,
		Vector3(-5.751, 2.281, .31),
		Vector3(0, 90, 0),
		FOREST,
		{"sky": panorama}
	)
	pane.name = "WinterPane"
	for i in range(2):
		var f = card(
			1.07,
			.424 + i * .047,
			Vector3(.032 * i, .475, -3.468 - .093 * i),
			Vector3(0, 0, 0),
			FIRE,
			{"seed": 9. + i * 2.}
		)
		fires.append(f.mesh.material)
	glow(Vector3(.1, .57, -3.22), 2.31, .127, Vector3(1., .199, .035))
	for s in [-1., 1.]:
		for i in [-1., 0., 1.]:
			glow(Vector3(s * .886 + i * .159, 1.948 - abs(i) * .048, -3.56), .36, .405, Vector3(1., .456, .111))
	glow(Vector3(-3.723, 1.437, -1.32), 1.99, .289, Vector3(1., .606, .233))
	lamps.append(stage.get_child(-1))
	shade(3.35, .816, 3.955, 1.953, .709, .009, -41)

	shade(-1.923, -2.095, 3.81, 1.86, .77, .027, 22)
	shade(-3.505, .126, 1.86, 1.63, .726, .026, 82)
	shade(-1.866, -.476, 1.9, 1.9, .61)
	shade(4.838, -2.421, 1.41, .914, .81, .005)
	shade(3.262, -2.625, 1.99, .68, .56, .006)
	shade(1.969, -3.019, 1.311, 1.13, .9, .007)
	shade(-4.623, -3.04, 1.2, .98, .973, .007)
	shade(-4.737, -1.709, 1.01, 2.6, .648, .006)
	shade(.02, -3.57, 4.01, 1.12, .494, .006)
	for x in [-3.51, 3.51]:
		shade(x, -3.271, 4.76, 1.397, .61, .006)
