extends RefCounted
## 按记录的沿途距离求双腿逆运动学，鞋跟与裙摆定位无需保留上一帧。
const TURN_CYCLES := 3.
var _sk: Skeleton3D
var _sign: float
var _thigh: int
var _knee: int
var _shoe: int
var _hem: int
var _thigh_axis: Vector3
var _calf_axis: Vector3
var _upper: float
var _lower: float
var _hip_offset: Vector3
var _shoe_offset: Vector3
var _ankle: Vector3
var _knee_rest: Vector3
var _height: float
var _stride: float
var _short: bool
var _gown: bool
var _coat: bool
var _center: Vector3
var _axis: Vector3
var _widen: float
var _heel: Vector3
var _toe: Vector3
var _toe_roll: float
var _heel_roll: float


func _init(skeleton: Skeleton3D, side: String, height: float, length: float,
		gown: bool, short_hem: bool, tailcoat: bool) -> void:
	_sk = skeleton
	_sign = -1.0 if side == "R" else 1.0
	_height = height
	_stride = length
	_short = short_hem
	_gown = gown
	_coat = tailcoat
	_thigh = _sk.find_bone("Thigh" + side)
	_knee = _sk.find_bone("Knee" + side)
	_shoe = _sk.find_bone("Shoe" + side)
	_hem = _sk.find_bone("Hem" + side)
	_hip_offset = _sk.get_bone_rest(_thigh).origin
	_shoe_offset = _sk.get_bone_rest(_shoe).origin
	_calf_axis = _shoe_offset.normalized()
	_lower = _shoe_offset.length()
	var upper := _sk.get_bone_rest(_knee).origin
	_thigh_axis = upper.normalized()
	_upper = upper.length()
	_ankle = _sk.get_bone_global_rest(_shoe).origin
	_knee_rest = _sk.get_bone_global_rest(_knee).origin
	var rear := _sk.find_bone("Heel"+side)
	var tip := _sk.find_bone("Toe"+side)
	_heel = _sk.get_bone_rest(rear).origin if rear >= 0 else Vector3(0.,-.055,-.045)*height
	_toe = _sk.get_bone_rest(tip).origin if tip >= 0 else Vector3(0.,-.055,.094)*height
	# 把斜面接触点投到鞋底平面，旋转角度与 tools/company/suit.py 的支点一致。
	_toe_roll = _toe.z - (_height*.055 + _toe.y)/tan(.294)
	_heel_roll = _heel.z - (_height*.055 + _heel.y)/tan(-.087)
	# 角色绕骨盆正下方的站位点转动。有些模型左右脚中心与站位点相差几厘米。
	_axis = _sk.get_bone_global_rest(_sk.find_bone("Pelvis")).origin
	_widen = maxf(0., .053 * height - absf(_ankle.x - _axis.x))
	_center = _axis
	_center.z = (_sk.get_bone_global_rest(_sk.find_bone("ShoeL")).origin.z
		+ _sk.get_bone_global_rest(_sk.find_bone("ShoeR")).origin.z) * .5


func moving(pelvis: Transform3D, cycle: float, weight: float, turn: float = 0.,
		accel: float = 0., pivot_cycle: float = 0., pivot_weight: float = 0.) -> void:
	var phase := fposmod(cycle + (.5 if _sign < 0 else 0.), 1.)
	var swing := maxf(0., 2.*phase - 1.)
	var step := _stride * (.25 - phase + swing*swing*(3. - 2.*swing))
	var toe := .343*smoothstep(.383, .525, phase)*(1. - smoothstep(.562, .853, phase))
	var heel := .112*(1. - smoothstep(0., .097, phase) + smoothstep(.779, .987, phase))
	# 正向和倒放都取当前绝对朝向。前半周抵消根节点旋转，后半周抬脚换向。
	# 走动和转身可能请求相反的支撑脚，先合并有符号的抬脚量，保证至少一只鞋着地。
	var swivel := 0.
	var pivot_lift := 0.
	if pivot_weight > 0.:
		var local := fposmod(pivot_cycle + (.5 if _sign < 0. else 0.), 1.)
		swivel = (.25 - local + smoothstep(.5, 1., local)) * (TAU / TURN_CYCLES) * pivot_weight
		var rocking := -sin(TAU * local)
		pivot_lift = rocking * absf(rocking) * pivot_weight
	var pitch := .123 * maxf(0., pivot_lift) + weight*(.76 if _gown else 1.)*(toe - heel)
	var pivot := _toe if pitch > 0 else _heel
	var sole_depth := _height*.055
	var roll := _toe_roll if pitch > 0. else _heel_roll
	var roll_angle := .147 if pitch > 0. else .0435
	var line := cos(pitch)*sole_depth + sin(pitch)*roll
	var tangent := -cos(pitch)*pivot.y + sin(pitch)*pivot.z
	var vertical := lerpf(line, tangent, .425*smoothstep(0.,roll_angle,absf(pitch)))
	var arc := -sin(TAU * phase)
	var lift := (.019 if _gown else .041) * weight * arc * absf(arc)
	lift += (.013 if _gown else .021) * pivot_lift
	var foot := Vector3(
		lerpf(_ankle.x, _center.x + _height*_sign*(.036 if _gown else .051), weight),
		_ankle.y + _height * maxf(0., lift) + vertical - sole_depth,
		lerpf(_ankle.z, _center.z + step, weight) - pivot.y*sin(pitch) + pivot.z*(1. - cos(pitch)))
	if pivot_weight > 0.:
		# 并腿站立的裙装角色转身时稍微分脚，为另一只鞋的前掌留出空间。
		foot.x += _sign * _widen * pivot_weight
		foot = _axis + (foot - _axis).rotated(Vector3.UP, swivel)
	var hip := pelvis * _hip_offset
	var distance := hip.distance_to(foot)
	var reach := clampf(distance, .01, _upper + _lower - .00012)
	var axis := hip.direction_to(foot)
	var along := (_upper*_upper - _lower*_lower + reach*reach)/(2.*reach)
	var high := sqrt(maxf(0., _upper*_upper - along*along))
	# 转身时屈膝方向部分跟随鞋尖，避免支撑脚向外而膝盖仍只向正前方折。
	var toe_turn := swivel + _sign * .245 * pivot_weight
	var bend := Vector3(_sign * .095, 0., 1.)
	if pivot_weight > 0.:
		bend = bend.rotated(Vector3.UP, .55 * toe_turn)
	bend = bend.slide(axis).normalized()
	var knee := hip + axis*along + bend*high
	var shank := knee.direction_to(foot)
	var u := Quaternion(_thigh_axis, hip.direction_to(knee))
	var v := Quaternion(_calf_axis, shank)
	var foot_yaw := toe_turn + _sign * .014 * weight
	var sole := Quaternion.from_euler(Vector3(pitch, foot_yaw, 0.))
	# 直接求解腿部的全局朝向，再转换为各父骨的局部旋转。静止换重或作家突进时
	# 踝点仍是原来的绝对落点，不随骨盆横移。仅在触及腿长极限时补偿踝点位置。
	_sk.set_bone_pose_rotation(_thigh, pelvis.basis.get_rotation_quaternion().inverse() * u)
	_sk.set_bone_pose_rotation(_knee, u.inverse() * v)
	_sk.set_bone_pose_rotation(_shoe, v.inverse() * sole)
	_sk.set_bone_pose_position(_shoe, v.inverse() * (foot - knee))
	var drape := 0.
	if _short:
		# 膝盖向前时顺势牵动及膝裙装。
		drape = (.11 if _gown else .151) + .045*pow(sin(TAU*phase), 2.) + .167*cos(TAU*phase-.24)
	elif _coat:
		drape = -.097 + .082*cos(TAU*phase-.27)
	elif _gown:
		drape = .171*cos(TAU*phase-.17)
	var trail := .061 * accel + .039 * turn * _sign
	if _short and pivot_weight > 0.:
		# 围裙下摆跟随实际前移的膝盖；不把同一转身角套在长裙和燕尾服上。
		trail -= pivot_weight * clampf((knee.z - _knee_rest.z) / (.24 * _height), 0., .165)
	_sk.set_bone_pose_rotation(_hem, Quaternion(Vector3.RIGHT, -weight * drape + trail))


func fallen(merchant: bool) -> void:
	# 仰卧时屈膝侧外翻。四组角度按各自鞋后跟和靴筒的实测高度拟合。
	var bent := (_sign > 0.) == merchant
	var flex: float
	var thigh: Vector3
	var sole: Vector3
	if merchant:
		flex = .528 if bent else .084
		thigh = Vector3(-.2857, .49, .188) if bent else Vector3(.023, -.097, -.021)
		sole = Vector3(.12, .25, 0.) if bent else Vector3(.118, -.19, 0.)
	else:
		flex = .238 if bent else .071
		thigh = Vector3(-.0852, -.442, -.139) if bent else Vector3(.0362, .138, .013)
		sole = Vector3(.098, -.32, 0.) if bent else Vector3(.102, .147, 0.)
	_sk.set_bone_pose_rotation(_thigh, Quaternion.from_euler(thigh))
	_sk.set_bone_pose_rotation(_knee, Quaternion(Vector3.RIGHT, flex))
	_sk.set_bone_pose_position(_shoe, _shoe_offset)
	_sk.set_bone_pose_rotation(_shoe, Quaternion.from_euler(sole))
	_sk.set_bone_pose_rotation(_hem, Quaternion.IDENTITY)
