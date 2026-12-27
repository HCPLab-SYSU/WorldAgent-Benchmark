extends RefCounted
## World-independent, two bone analytic IK. Distances are measured in the
## original workshop mesh, which faces +Z and has asymmetric bind-position feet.

# Lower convex edges of each measured sole in (ankle-relative z, ground y).
# The two shoes have different toe lengths and curved heels.
const RIGHT_SOLE := [
	Vector2(-.06434, .00367),
	Vector2(-.04910, .00114),
	Vector2(-.02348, .00078),
	Vector2(.18061, 0.),
	Vector2(.18712, .00012),
	Vector2(.22091, .00177),
	Vector2(.23885, .00563),
	Vector2(.25232, .01175)
]
const LEFT_SOLE := [
	Vector2(-.06551, .00392),
	Vector2(-.05689, .00205),
	Vector2(-.04464, .00094),
	Vector2(-.02512, .00039),
	Vector2(.17117, .00017),
	Vector2(.18416, .00059),
	Vector2(.20298, .00153),
	Vector2(.21244, .00351),
	Vector2(.23285, .01102),
	Vector2(.23824, .01540)
]
# 起步后直到右脚离地，一直以静立鞋位为起点。
const LAUNCH_END := .748
const TURN_CYCLES := 3.
# RCoat 右侧轮廓，取 detective_rig.glb 绑姿的膝侧、前襟外缘和腰线。
# 保留有代表性的截点，运行时不读取或遍历网格。
const COAT_EDGE := [
	Vector3(-.221, .451, .095), Vector3(-.241, .450, .156), Vector3(-.245, .457, .190),
	Vector3(-.238, .528, .162), Vector3(-.232, .600, .171), Vector3(-.230, .635, .154),
	Vector3(-.208, .687, .085), Vector3(-.225, .692, .174), Vector3(-.224, .728, .165),
	Vector3(-.222, .778, .145), Vector3(-.220, .832, .135)
]
# 箱板内表面约为 -224.5 mm，包角与皮带伸到 -214 mm，另留 4 mm 衣料余量。
const INNER_WALL := -.210
const FOLD_CENTER := Vector3(0., .13, 0.)
var clearance := 0.
var ground_offset := 0.
var heel: Vector3
var tip: Vector3
var _sole: Array
var _tread: Array[Vector4] = []
var _sk: Skeleton3D
var _side: float
var _thigh: int
var _shin: int
var _shoe: int
var _skirt: int
var _skirt_origin: Vector3
var _skirt_bind: Vector3
var _drape := Quaternion.IDENTITY
var _hip_offset: Vector3
var _knee0: Vector3
var _ankle0: Vector3
var _thigh_axis: Vector3
var _shin_axis: Vector3
var _upper: float
var _lower: float
var _foot: Vector3
var _pitch: float
var _lift_advance: float
var _toe_yaw: float
var _knee_turn := 0.


func _init(sk: Skeleton3D, right: bool):
	_sk = sk
	_sole = RIGHT_SOLE if right else LEFT_SOLE
	_side = -1.0 if right else 1.0
	var prefix: String = "R" if right else "L"
	_thigh = sk.find_bone(prefix + "Thigh")
	_shin = sk.find_bone(prefix + "Shin")
	_shoe = sk.find_bone(prefix + "Shoe")
	_skirt = sk.find_bone(prefix + "Coat")
	_skirt_origin = sk.get_bone_rest(_skirt).origin
	_skirt_bind = sk.get_bone_global_rest(_skirt).origin
	_hip_offset = sk.get_bone_rest(_thigh).origin
	_knee0 = sk.get_bone_global_rest(_shin).origin
	_ankle0 = sk.get_bone_global_rest(_shoe).origin
	# 用实测前掌、足弓与后跟的横向宽度包住鞋底。第四项为该截面的半宽。
	# 平地只用原有的凸边；接触两种地面时需要额外覆盖足弓下方的地毯角。
	for p: Vector2 in _sole + [Vector2(.05, .001), Vector2(.11, .001), Vector2(.145, .001)]:
		var front := smoothstep(.0, .157, p.x)
		var center := lerpf(0. if right else -.009, .049 * _side, front)
		var width := .056 + .017 * front - .036 * smoothstep(.192, .249, p.x)
		_tread.append(Vector4(center, p.y - _ankle0.y, p.x, width))
	_thigh_axis = sk.get_bone_rest(_shin).origin
	_shin_axis = sk.get_bone_rest(_shoe).origin
	_upper = _thigh_axis.length()
	_lower = _shin_axis.length()
	_thigh_axis = _thigh_axis.normalized()
	_shin_axis = _shin_axis.normalized()


func place(phase: float, stride: float, blend: float, pickup: float, turn: float):
	# On the stance interval the shoe moves backwards exactly as far as its
	# parent moves forwards. The swing begins and ends at that same velocity.
	const SUPPORT := .538
	var fly := clampf((phase - SUPPORT) / (1. - SUPPORT), 0., 1.)
	var travel := stride * fly * fly * (3. - 2. * fly)
	var advance := stride * (SUPPORT * .5 - phase) + travel
	var lift := sin(PI * fly)
	# 蹬伸、脚尖离地、摆腿末端勾脚、脚跟承重。落地前先收回一部分仰角。
	var toe := .934 * smoothstep(.415, .646, phase) * (1. - smoothstep(.655, .861, phase))
	var heel_angle := .316 * (1. - smoothstep(0., .102, phase))
	heel_angle += .495 * smoothstep(.821, .937, phase) - .179 * smoothstep(.937, 1., phase)
	_pitch = (toe - heel_angle) * blend
	var s := sin(_pitch)
	var c := cos(_pitch)
	var support := -INF
	for point: Vector2 in _sole:
		support = maxf(support, point.x * s - point.y * c)
	var dy := support - _ankle0.y * (1. - c)
	var rocker := (.245 if _side < 0 else .226) if _pitch > 0 else -.058
	var dz := .102 * s + rocker * (1. - c)
	_lift_advance = dz + travel
	var pivot := smoothstep(.0, .132, phase) * (1. - smoothstep(.36, .57, phase))
	var counter := turn * pivot * .247
	_toe_yaw = blend * (-_side * .156 - counter)
	_knee_turn = 0.
	ground_offset = 0.
	clearance = .064 * lift * lift * (1. + .26 * cos(PI * fly)) * blend + pickup
	_foot = Vector3(
		lerpf(_ankle0.x, _side * .091 - advance * counter, blend),
		_ankle0.y + dy,
		lerpf(_ankle0.z, -.056 + advance, blend) + dz
	)


# 迈出第一步时，右鞋已经承重。直接按走过的距离回收鞋跟，随后再过渡到常规步幅。
func launch(distance: float, settle: float) -> void:
	var release := lerpf(smoothstep(.430, LAUNCH_END, distance), 1., settle)
	_foot.z = lerpf(_ankle0.z - distance + _lift_advance, _foot.z, release)
	_foot.x = lerpf(_ankle0.x, _foot.x, release)
	_toe_yaw *= release


func pivot(cycle: float, amount: float) -> void:
	# 支撑时把根节点转过的角度逐度抵消，抬起后再换到下一个支点。
	# 半周边界处角速度连续。鞋尖略向外，避免交替转脚时两鞋内侧相撞。
	var phase := fposmod(cycle / TAU + (.5 if _side > 0. else 0.), 1.)
	var swivel := (.25 - phase + smoothstep(.5, 1., phase)) * (TAU / TURN_CYCLES) * amount
	var lift := maxf(0., _side * sin(cycle))
	_foot = _foot.rotated(Vector3.UP, swivel)
	clearance += .037 * lift * lift * amount
	var toe_turn := swivel + _side * .108 * amount
	_toe_yaw += toe_turn
	_knee_turn = .55 * toe_turn


func fit_floor(carrier: Transform3D, scale: float, surface: Callable):
	# 鞋的朝向同时包括脚尖俯仰、转身与内外八。水平投影按截面宽度扩展，
	# 使斜跨毯边时鞋的外侧也参与接触。只补足接地高度，空中脚仍保留原抬脚量。
	var sole := carrier * Transform3D(Basis.from_euler(Vector3(_pitch, _toe_yaw, 0.)), _foot)
	var side := Vector2(sole.basis.x.x, sole.basis.x.z).abs()
	var needed := -INF
	for p in _tread:
		var point := sole * Vector3(p.x, p.y, p.z)
		var height: float = surface.call(Vector2(point.x, point.z), side * p.w)
		needed = maxf(needed, height - point.y)
	ground_offset = needed / scale
	_foot.y += ground_offset


# 右腿转身抬膝时，鞋仍锁在原落点。沿两段骨长决定的膝盖圆弧转动屈膝平面，
# 让膝外侧与箱板留出裤料空间，不靠拉伸骨长或挪动手腕避让。
func _clear_knee(box: Transform3D, center: Vector3, axis: Vector3, radius: float, bend: Vector3) -> Vector3:
	if radius < .001:
		return bend
	var knee := box * (center + radius * bend)
	var need := INNER_WALL + .091 - knee.x
	if need <= 0.:
		return bend
	var overlap := smoothstep(-.175, -.067, knee.z) * (1. - smoothstep(.43, .55, knee.z))
	if overlap <= 0.:
		return bend
	var inward := Vector3(box.basis.x.x, box.basis.y.x, box.basis.z.x).slide(axis)
	var span := inward.length()
	if span < .01:
		return bend
	inward /= span
	var along := bend.dot(inward)
	var limit := minf(.52, along + overlap * need / (radius * span))
	if limit <= along:
		return bend
	return inward * limit + bend.slide(inward).normalized() * sqrt(1. - limit * limit)


func fit_coat(pelvis_in_case: Transform3D) -> void:
	# 取本帧未受挤压的衣片，换算到随手臂摆动的箱体坐标系。绕腰线轻收衣角，
	# 只要衣摆离开箱壁便放回膝部给出的垂坠。倒放或重新投影时不会重复累积。
	var cloth := pelvis_in_case * Transform3D(Basis(_drape), _skirt_origin)
	var pull := 0.
	for p: Vector3 in COAT_EDGE:
		var local := p - _skirt_bind
		var hit := cloth * local
		var need := INNER_WALL - hit.x
		if need <= 0.:
			continue
		var fade := smoothstep(.323, .39, hit.y) * (1. - smoothstep(.744, .821, hit.y))
		fade *= smoothstep(-.124, -.055, hit.z) * (1. - smoothstep(.423, .49, hit.z))
		var leverage := cloth.basis.x.x * (FOLD_CENTER.y - local.y) + cloth.basis.y.x * local.x
		pull = maxf(pull, fade * need / maxf(.14, leverage))
	var fold := Quaternion(Vector3.BACK, minf(.205, pull))
	_sk.set_bone_pose_rotation(_skirt, _drape * fold)
	_sk.set_bone_pose_position(_skirt, _skirt_origin + _drape * (FOLD_CENTER - fold * FOLD_CENTER))


func solve(pelvis: Transform3D, blend: float, support_height: float, box: Variant = null):
	_foot.y += clearance - support_height
	var hip := pelvis * _hip_offset
	var distance := hip.distance_to(_foot)
	var reach := minf(distance, _upper + _lower - .0002)
	var dir := hip.direction_to(_foot)
	var along := (_upper * _upper - _lower * _lower + reach * reach) / (2. * reach)
	var height := sqrt(maxf(0., _upper * _upper - along * along))
	var bend := Vector3(.113 * _side, 0., 1.)
	if _knee_turn != 0.:
		bend = bend.rotated(Vector3.UP, _knee_turn)
	bend = bend.slide(dir).normalized()
	var center := hip + dir * along
	# 伤后验箱时，箱子已经落到地上，重解双腿应保留自然衣摆与膝盖方向。
	if _side < 0. and box is Transform3D:
		bend = _clear_knee(box, center, dir, height, bend)
	var knee := center + bend * height
	var shank := knee.direction_to(_foot)
	var thigh_q := Quaternion(_thigh_axis, hip.direction_to(knee))
	var shin_q := Quaternion(_shin_axis, shank)
	var shoe_q := Quaternion.from_euler(Vector3(_pitch, _toe_yaw, 0))
	heel = _foot + shoe_q * Vector3(-.007, -.102, -.048)
	tip = _foot + shoe_q * Vector3(.053 * _side, -.1, .233 if _side < 0 else .211)
	# The front panels follow actual knee clearance; the rear drape is shared.
	var advance := knee.z - _knee0.z
	var swing := -1.52 * maxf(0, advance) - .42 * minf(0, advance) - .035 * blend
	var parent := pelvis.basis.get_rotation_quaternion()
	var local_thigh := parent.inverse() * thigh_q
	# 抬膝时，水平前移量不能反映前襟需要让开的角度。按髋关节实际屈曲补足余量。
	var flex := -local_thigh.get_euler().x
	swing -= .125 * smoothstep(.32, .76, flex)
	var cloth_q := Quaternion.from_euler(Vector3(swing, 0, _side * .004 * blend))
	var t := smoothstep(.0, .08, blend)
	var thigh_pose := Quaternion.IDENTITY.slerp(local_thigh, t)
	var shin_pose := Quaternion.IDENTITY.slerp(thigh_q.inverse() * shin_q, t)
	_sk.set_bone_pose_rotation(_thigh, thigh_pose)
	_sk.set_bone_pose_rotation(_shin, shin_pose)
	_drape = Quaternion.IDENTITY.slerp(cloth_q, t)
	_sk.set_bone_pose_rotation(_skirt, _drape)
	_sk.set_bone_pose_position(_skirt, _skirt_origin)
	# Preserve the sole constraint while easing in/out of the asymmetric
	# rest pose or at the straight-knee reach limit.
	var femur := parent * thigh_pose
	var tibia := femur * shin_pose
	var joint := hip + femur * (_thigh_axis * _upper)
	_sk.set_bone_pose_rotation(_shoe, tibia.inverse() * shoe_q)
	_sk.set_bone_pose_position(_shoe, tibia.inverse() * (_foot - joint))
