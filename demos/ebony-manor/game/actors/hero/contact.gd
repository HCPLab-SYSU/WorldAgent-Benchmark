extends MeshInstance3D
## One small transparent plane under the detective. Heel and toe height control
## how dark and sharp the contact is at either end of each shoe.

const Leg = preload("leg.gd")
const SOFT_SHADOW := """
shader_type spatial;
render_mode unshaded, blend_mix, depth_draw_never, cull_disabled;
uniform vec3 left_heel;
uniform vec3 left_toe;
uniform vec3 right_heel;
uniform vec3 right_toe;
varying vec2 local;

void vertex(){
	local = VERTEX.xz;
}

float contact(vec3 heel, vec3 toe){
	vec2 direction = toe.xz - heel.xz;
	float t = clamp(dot(local-heel.xz, direction) / max(.001, dot(direction,direction)), 0., 1.);
	vec3 sole = mix(heel, toe, t);
	float h = max(0., sole.y - .004);
	vec2 gap = sole.xz-local;
	float radius = .059 + .25 * min(.15, h);
	float q = dot(gap,gap)/(radius*radius);
	return exp(-h*22.) * (.56*exp(-q) + .31*exp(-.27*q));
}

void fragment(){
	float a = contact(right_heel, right_toe);
	float b = contact(left_heel, left_toe);
	ALBEDO = vec3(.006,.003,.001);
	ALPHA = 1.-(1.-a)*(1.-b);
}
"""
var _material := ShaderMaterial.new()


func _init() -> void:
	name = "ShoeContact"
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var plane := PlaneMesh.new()
	plane.size = Vector2(.99, 1.45)
	mesh = plane
	position.y = .006
	_material.shader = Shader.new()
	_material.shader.code = SOFT_SHADOW
	material_override = _material


func update(left: Leg, right: Leg) -> void:
	# 影面不能埋在地毯里，软硬度分别取每一只鞋距离自己所在表面的高度。
	position.y = .006 + maxf(left.ground_offset, right.ground_offset)
	var l := Vector3.UP * left.ground_offset
	var r := Vector3.UP * right.ground_offset
	_material.set_shader_parameter("left_heel", left.heel - l)
	_material.set_shader_parameter("left_toe", left.tip - l)
	_material.set_shader_parameter("right_heel", right.heel - r)
	_material.set_shader_parameter("right_toe", right.tip - r)
