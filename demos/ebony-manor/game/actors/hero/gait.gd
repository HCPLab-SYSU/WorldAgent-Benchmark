extends RefCounted
## Native procedural animation for detective_rig.glb. One pose function handles
## both distance-driven free walking and reversible, deterministic replay poses.
const Leg = preload("leg.gd")
const Contact = preload("contact.gd")
const MODEL_SCALE := 1.823 / 1.917602
const STRIDE := 1.245
const REST_PHASE := .193
const STOP_END := .291
const RESUME_SPAN := .112
var _carrier: Node3D
var _contact: Contact
var _sk: Skeleton3D
var _pelvis: int
var _tail: int
var _spine: int
var _head: int
var _l_shoulder: int
var _r_shoulder: int
var _l_forearm: int
var _r_forearm: int
var _case: int
var _case_bind: Transform3D
var _root: Vector3
var _right: Leg
var _left: Leg
var _phase := REST_PHASE
var _walk := 0.
var _elapsed := 0.
var _turn := 0.
var _pivot_cycle := 0.
var _stopped := 1.
var _from_walk := 0.
var _yaw := 0.
var _launch_distance := 0.
var _carry := 0.
var _pace := 0.
var _surface := Callable()
# 会客室收步时，两只脚的承重与提脚进度不同。松键后马上重按需要分别接续。
var _last_step := Vector4.ZERO
var _last_release := 0.
var _resume_at := -1.
var _resume_step := Vector4.ZERO
var _resume_release := 0.

## Right heel strike on 0, left on PI. Only read while actually walking.
var phase: float:
	get:
		return _phase * TAU


func _init(model: Node3D):
	_carrier = model.get_parent() as Node3D
	_sk = model.find_child("*Skeleton*", true, false) as Skeleton3D
	if not _sk:
		var skeletons := model.find_children("*", "Skeleton3D", true, false)
		if not skeletons.is_empty():
			_sk = skeletons[0] as Skeleton3D
	if not _sk:
		push_error("The detective requires detective_rig.glb with its skeleton")
		return
	_pelvis = _sk.find_bone("Pelvis")
	_tail = _sk.find_bone("Tail")
	_spine = _sk.find_bone("Spine")
	_head = _sk.find_bone("Head")
	_l_shoulder = _sk.find_bone("LSleeve")
	_r_shoulder = _sk.find_bone("RSleeve")
	_l_forearm = _sk.find_bone("LCuff")
	_r_forearm = _sk.find_bone("RCuff")
	_case = _sk.find_bone("Case")
	_case_bind = _sk.get_bone_global_rest(_case)
	_root = _sk.get_bone_rest(_pelvis).origin
	_right = Leg.new(_sk, true)
	_left = Leg.new(_sk, false)
	reset()


func reset():
	if _contact:
		_contact.hide()
	_phase = REST_PHASE
	_walk = 0.
	_elapsed = 0.
	_turn = 0.
	_pivot_cycle = 0.
	_stopped = 1.
	_from_walk = 0.
	_launch_distance = 0.
	_carry = 0.
	_pace = 0.
	_last_step = Vector4.ZERO
	_last_release = 0.
	_resume_at = -1.
	_yaw = _carrier.rotation.y if _carrier else 0.
	if _sk:
		_pose(REST_PHASE, 0., 0., 0., 0., 0.)
		fit_coat()


func update(distance: float, speed: float, dt: float, surface := Callable(), defer_fit := false):
	# A menu sheet passes dt=0. Preserve the last pose, including fast lean.
	if not _sk or dt <= 0. or not is_finite(dt + distance + speed):
		return
	var delta := clampf(dt, 0., .1)
	_elapsed += delta
	var current := _carrier.rotation.y if _carrier else 0.
	var rotation_delta := angle_difference(_yaw, current)
	_yaw = current
	# A mode change can teleport the carrier to the salon entrance.
	if absf(rotation_delta) > 12. * dt + .005:
		rotation_delta = 0.
	var lean := clampf(rotation_delta * .143 / maxf(.001, delta), -1., 1.)
	_turn = lerpf(_turn, lean, 1. - exp(-delta * 15.))
	if absf(_turn) < .002:
		_pivot_cycle = 0.
	else:
		_pivot_cycle = fposmod(_pivot_cycle + rotation_delta * Leg.TURN_CYCLES, TAU)
	_phase = fposmod(_phase + maxf(0, distance) / (STRIDE * MODEL_SCALE), 1.)
	if distance > .000001:
		if _stopped > 0. and _stopped < STOP_END:
			_resume_step = _last_step
			_resume_release = _last_release
			_resume_at = _elapsed - delta
		_launch_distance += distance / MODEL_SCALE
		_walk = lerpf(_walk, 1., 1. - exp(-delta * 23.))
		_stopped = 0.
		_from_walk = _walk
	else:
		_stopped = minf(1., _stopped + delta)
		_walk = _from_walk * (1. - smoothstep(.028, STOP_END, _stopped))
		if _walk == 0:
			_phase = REST_PHASE
			_launch_distance = 0.
	# 速度突变时，先由腿部承重，再让上身和提箱手臂跟上。
	_pace = lerpf(_pace, clampf((speed - 1.45) / .5, 0., 1.), 1. - exp(-delta * 14.))
	_carry = lerpf(_carry, _walk, 1. - exp(-delta * 12.))
	_surface = surface
	_pose(_phase, _walk, _elapsed, _turn, _pace, 0., _stopped)
	_surface = Callable()
	if not defer_fit:
		fit_coat()

	# Only the controllable salon actor adds a contact layer to the cast's
	# shared, broader ground shadow. Keep it attached across repeated visits.
	if _carrier:
		if not _contact:
			_contact = Contact.new()
			_carrier.add_child(_contact)
		_contact.show()
		_contact.update(_left, _right)


static func reaction(seconds_since_strike: float) -> float:
	return smoothstep(54.,102.,seconds_since_strike)*(1.-smoothstep(142.,420.,seconds_since_strike))


func sample(
	phase: float, walk: float, world_seconds: float, impact: float = 0., since: float = -INF,
	turn: float = 0., accel: float = 0., yaw: float = 0., stride: float = STRIDE, defer_fit := false
):
	if _contact:
		_contact.hide()
	if _sk:
		_pose(
			fposmod(phase / TAU, 1.),
			clampf(walk, 0., 1.),
			world_seconds / 460.,
			clampf(turn / 1.35, -1., 1.),
			0.,
			clampf(impact, 0., 1.),
			0., since, true, clampf(accel, -1., 1.), yaw, stride
		)
		if not defer_fit:
			fit_coat()


func _case_space() -> Transform3D:
	return _case_bind * _sk.get_bone_global_pose(_case).affine_inverse()


# 手臂与脊柱手势会改变箱体位置。使用这些手势的入口在叠加完姿态后再求一次衣摆。
func fit_coat() -> void:
	if _sk:
		_right.fit_coat(_case_space() * _sk.get_bone_global_pose(_pelvis))


func _angle(bone: int, x: float, y: float, z: float):
	_sk.set_bone_pose_rotation(bone, Quaternion.from_euler(Vector3(x, y, z)))


func _salon_step(cycle: float, weight: float, turn: float, stopped: float):
	# 前两项是右、左脚步幅混合，后两项是对应离地高度。先收空中脚，再收支撑脚。
	var step := Vector4(weight, weight, 0., 0.)
	var release := 0.
	if stopped > 0. and stopped < STOP_END:
		var first := smoothstep(0., .149, stopped)
		var second := smoothstep(.149, STOP_END, stopped)
		var a := _from_walk * (1. - first)
		var b := _from_walk * (1. - second)
		var u := 4. * first * (1. - first) * .018 * _from_walk
		var v := 4. * second * (1. - second) * .053 * _from_walk
		step = Vector4(b, a, v, u) if cycle < .5 else Vector4(a, b, u, v)
		release = second if cycle < .5 else first
	# 只衔接收步的包络。脚下里程和脚步声继续读实际移动距离，不插入虚构的步长。
	var age := _elapsed - _resume_at
	if age < RESUME_SPAN:
		var t := smoothstep(0., RESUME_SPAN, age)
		step = _resume_step.lerp(step, t)
		release = lerpf(_resume_release, release, t)
	_last_step = step
	_last_release = release
	_right.place(cycle, STRIDE, step.x, step.z, turn)
	_left.place(fposmod(cycle + .5, 1.), STRIDE, step.y, step.w, turn)
	if _launch_distance > 0. and _launch_distance < Leg.LAUNCH_END:
		_right.launch(_launch_distance, release)


func _pose(
	cycle: float, weight: float, time: float, turn: float, fast: float, impact: float, stopped: float = 0.,
	since: float = -INF, replay: bool = false, accel: float = 0., yaw: float = 0.,
	stride: float = STRIDE
):
	var q := cycle * TAU
	var swing := cos(q) * weight
	var shift := sin(q - .408) * weight
	var breath := sin(time * 1.82)
	var carry := clampf(weight - .16 * accel, 0., 1.) if replay else _carry
	var drive := accel if replay else clampf(2.6 * (weight - carry), -1., 1.)
	var lean := (.042 + .016 * fast) * weight + .031 * drive
	# 先后仰，再收腹护住上身。左手最后放下，右手始终随箱柄。
	var guard := smoothstep(69., 139., since) * (1. - smoothstep(339., 734., since))
	var recover := smoothstep(173., 405., since) * (1. - smoothstep(468., 964., since))
	var rest := 0.
	if replay:
		var quiet := 1. - smoothstep(-530., -150., since) + smoothstep(629., 1135., since)
		rest = (1. - weight) * quiet * sin(.88 * time + .42 * sin(.53 * time))
	var offset_phase := fposmod(cycle + .5, 1.)
	if not replay:
		_salon_step(cycle, weight, turn, stopped)
	elif weight < 1.:
		# Reversible start/stop. Preserve loaded leg extension longer while
		# lifting the free shoe. Both corrections vanish at rest and full pace.
		var side := smoothstep(-.46, .46, sin(q - .119)) * 2. - 1.
		var transfer := weight * (1. - weight)
		var bias := transfer * .86 * side
		var pickup := .046 * transfer
		_right.place(cycle, stride, weight + bias, pickup * maxf(-side, 0.), turn)
		_left.place(offset_phase, stride, weight - bias, pickup * maxf(side, 0.), turn)
	else:
		_right.place(cycle, stride, weight, 0., turn)
		_left.place(offset_phase, stride, weight, 0., turn)
	# At zero travel the free foot still needs to clear the floor. Keep these
	# turns separate from the distance phase used by the footstep track.
	var pivot := smoothstep(0., .81, absf(turn)) * (1. - weight) * (1. - weight)
	# 整圈包含整数个换脚周期，回放跳过 ±π 时仍然连续。
	var swivel := Leg.TURN_CYCLES * yaw if replay else _pivot_cycle
	if pivot > .001:
		_left.pivot(swivel, pivot)
		_right.pivot(swivel, pivot)
	var support_shift := .02 * sin(swivel) * pivot
	# Periodic heel loading and lateral shift towards the supporting foot.
	var load_pulse := pow(.5 + .5 * cos(2. * q - .94), 4.) * weight
	var lateral := sin(q - .119) * weight
	var hips := (
		_root
		- Vector3(
			.0225 * shift + .006 * lateral + .021 * impact + support_shift,
			weight * (.043 + .022 * cos(q * 2. - .862)) + .006 * load_pulse + .037 * impact + .012 * pivot,
			.054 * impact
		)
	)
	var rot := Quaternion.from_euler(Vector3(0., .086 * swing, .026 * shift + .01 * lateral))
	_sk.set_bone_pose_position(_pelvis, hips)
	_sk.set_bone_pose_rotation(_pelvis, rot)
	_angle(
		_tail, (.182 + .027 * cos(2 * q + .42)) * weight,
		-.122 * weight + .079 * swing - .131 * turn, -.018 * shift
	)
	_angle(
		_spine,
		.006 * breath + lean - .273 * impact + .105 * recover + .021 * rest,
		-.126 * swing + .092 * turn - .167 * impact + .072 * recover + .039 * rest,
		-.013 * shift - .008 * lateral - .034 * turn + .057 * impact - .046 * recover - .029 * rest
	)
	_angle(
		_head,
		-.023 * weight - .018 * drive + .009 * breath - .085 * impact + .13 * recover,
		.023 * swing + .056 * sin(time * .85) + .286 * turn - .073 * impact,
		-.012 * shift
	)
	# Loaded arm keeps the grip near the hip; the free arm counter-swings.
	# MeLLO amplitudes and the measurement assumptions are in tools/hero.
	var pulse := sin(q * 2. - .365) * weight
	var free := cos(q - .31) * weight
	var elbow := .05 * carry + .024 * pulse - .017 * swing
	var shoulder := .173 * carry + .011 * swing + .032 * absf(turn)
	_angle(_r_shoulder, shoulder, 0., -.016 * weight)
	_angle(_r_forearm, elbow, 0., 0.)
	# 箱柄绑定在右手上。抵消上臂和肘部俯仰，箱体绕握点滞后摆动。
	var pendulum := .057 * sin(q + .517) * weight + .043 * drive
	var pitch := pendulum - shoulder - elbow - lean + .007 * weight
	_angle(_case, pitch, -.028 * turn, .018 * turn)
	_angle(_l_shoulder, -.095 * swing + .01 * weight - .179 * impact - .091 * guard - .044 * rest,
		-.163 * guard, .037 * weight + .356 * impact + .088 * guard)
	_angle(_l_forearm, -.101 * weight - .109 * free - .86 * impact - .43 * guard - .056 * rest, 0, 0)
	var pelvis := Transform3D(Basis(rot), hips)
	var blend := maxf(maxf(weight, impact), pivot)
	# A sudden reversal can overlap a braking step and a pivot. Keep the
	# lower shoe planted even if those actions request opposite supports.
	var support := minf(_left.clearance, _right.clearance)
	if not replay and _carrier and _surface.is_valid():
		# 先按鞋位分别选取支撑面，再解两条腿；地毯高度不参与迈步与换重相位。
		_right.fit_floor(_carrier.transform, MODEL_SCALE, _surface)
		_left.fit_floor(_carrier.transform, MODEL_SCALE, _surface)
	_right.solve(pelvis, blend, support, _case_space())
	_left.solve(pelvis, blend, support)
