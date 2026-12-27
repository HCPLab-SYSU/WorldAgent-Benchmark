extends MeshInstance3D
## 取最终骨骼姿态，贴近地面的鞋边才产生窄而深的接触影。
const SOURCE := """
shader_type spatial;
render_mode unshaded, cull_disabled, blend_mix, depth_draw_never;
instance uniform vec3 a;
instance uniform vec3 b;
instance uniform vec3 c;
instance uniform vec3 d;
instance uniform vec3 hip;
instance uniform vec3 neck;
instance uniform int pose;
varying vec2 p;
varying vec2 center;

// 支撑重心在影面四个角计算，与鞋底同一组最终姿态。双脚离地时平滑退回髋下。
vec3 support(vec3 heel, vec3 toe) {
	vec2 pressure = 1. - smoothstep(vec2(.004), vec2(.065), vec2(heel.y, toe.y));
	return vec3(heel.xz * pressure.x + toe.xz * pressure.y, pressure.x + pressure.y);
}

void vertex() {
	p = VERTEX.xz;
	center = hip.xz;
	if (pose == 0) {
		vec3 feet = support(a, b) + support(c, d);
		center += .36 * (feet.xy - hip.xz * feet.z) / max(1., feet.z);
	}
}

float blend_along(vec2 u, vec2 v) {
	vec2 span = v - u;
	return clamp(dot(p - u, span) / max(.0001, dot(span, span)), 0., 1.);
}

float contact(vec3 heel, vec3 toe) {
	float t = blend_along(heel.xz, toe.xz);
	vec3 sole = mix(heel, toe, t);
	float lift = max(0., sole.y - .004);
	vec2 offset = p - sole.xz;
	// 鞋跟和前掌承重，足弓略收。离地后锐利接触影先消失，宽软影随高度衰减。
	float arch = smoothstep(.13, .4, t) * (1. - smoothstep(.4, .67, t));
	float width = .051 + .012 * smoothstep(.38, .81, t) - .009 * arch + .32 * min(lift, .15);
	float q = dot(offset, offset) / (width * width);
	float edge = (.56 - .19 * arch) * exp(-q - lift * 52.);
	float diffuse = .235 * exp(-.28 * q - lift * 15.);
	return edge + diffuse;
}

float body(vec3 u, vec3 v, float width) {
	vec3 limb = mix(u, v, blend_along(u.xz, v.xz));
	vec2 delta = (p - limb.xz) / width;
	return exp(-dot(delta, delta)) * exp(-max(0., limb.y - width) * 5.);
}

void fragment() {
	float opacity;
	if (pose == 2) {
		float trunk = body(hip, neck, .211);
		float legs = max(body(hip, a, .115), body(hip, b, .115));
		float arms = max(body(neck, c, .107), body(neck, d, .107));
		opacity = .67 * max(trunk, max(legs, arms)) + .16 * body(hip, neck, .34);
	} else {
		vec2 delta = (p - center) / vec2(.404, .348);
		float ambient = .34 * exp(-dot(delta, delta));
		// 会客室可控侦探的鞋底由行走解算器直接投影，只补环境遮蔽。
		float left = 0.;
		float right = 0.;
		if (pose == 0) {
			left = contact(a, b);
			right = contact(c, d);
		}
		opacity = 1. - (1. - ambient) * (1. - left) * (1. - right);
	}
	float edge = 1. - smoothstep(.77, 1., max(abs(UV.x-.5), abs(UV.y-.5)) * 2.);
	ALBEDO = vec3(.006, .004, .005);
	ALPHA = opacity * edge;
}
"""
var prone := false
var _hero: bool
var _sk: Skeleton3D
var _pelvis: int
var _shoes: PackedInt32Array
var _fallen: PackedInt32Array
var _markers: PackedInt32Array
const KEYS := [&"a", &"b", &"c", &"d", &"neck"]


static func shared() -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = Shader.new()
	mat.shader.code = SOURCE
	return mat


func _init(actor: Node3D, hero: bool, mat: ShaderMaterial) -> void:
	name = "ContactShadow"
	_hero = hero
	mesh = PlaneMesh.new()
	mesh.size = Vector2(1.46, 1.75)
	material_override = mat
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_sk = actor.find_children("*", "Skeleton3D", true, false)[0]
	_pelvis = _sk.find_bone("Pelvis")
	if _hero:
		_shoes = [_sk.find_bone("LShoe"), _sk.find_bone("RShoe")]
	else:
		for mark in ["HeelL", "ToeL", "HeelR", "ToeR"]:
			_markers.append(_sk.find_bone(mark))
		for mark in ["ShoeL", "ShoeR", "ElbowL", "ElbowR", "Neck"]:
			_fallen.append(_sk.find_bone(mark))


func place(down: bool, salon: bool) -> void:
	if prone != down:
		prone = down
		mesh.size = Vector2(1.8, 2.87) if down else Vector2(1.46, 1.75)
	position.y = .009 if salon else .013
	var xf := (get_parent() as Node3D).global_transform.affine_inverse() * _sk.global_transform
	var hips := xf * _sk.get_bone_global_pose(_pelvis).origin
	set_instance_shader_parameter(&"hip", hips)
	set_instance_shader_parameter(&"pose", 2 if down else int(salon and _hero))
	if _hero:
		if not salon:
			_shoe(xf, 0, 1.)
			_shoe(xf, 1, -1.)
		return
	var bones := _fallen if down else _markers
	for i in bones.size():
		set_instance_shader_parameter(KEYS[i], xf * _sk.get_bone_global_pose(bones[i]).origin)


func _shoe(xf: Transform3D, i: int, side: float) -> void:
	var shoe := xf * _sk.get_bone_global_pose(_shoes[i])
	var heel := shoe * Vector3(-.007, -.102, -.048)
	var toe := shoe * Vector3(.053 * side, -.1, .233 if side < 0. else .211)
	set_instance_shader_parameter(KEYS[2*i], heel)
	set_instance_shader_parameter(KEYS[2*i+1], toe)
