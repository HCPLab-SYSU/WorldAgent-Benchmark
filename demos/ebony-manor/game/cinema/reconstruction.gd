extends RefCounted
## 演出只叠在 Cast.frame_at 刚取好的观察帧上，不改采样结果、地点或案件时钟。
const Acting = preload("res://cinema/performance.gd")
const Eyes = preload("res://actors/attention.gd")
const Routes = preload("res://world/routes.gd")
const Fall = preload("res://cinema/acting/fall.gd")

# 观察场景没有对白。复用电影的出手、受击和倒地动作，不需要改装口型网格。
class SilentPerformance extends Acting:
	func _prepare(id: String) -> void:
		var actor: Node3D = _cast.nodes[id]
		_gestures[id] = Gesture.new(actor, id)
		if id == "writer":
			_writer = Body.new(id, actor.get_child(0))


# 保存本帧现场的原姿势，渐入渐出时逐骨混合，退出时可直接还原。
class BasePose:
	var actor: Node3D
	var skeleton: Skeleton3D
	var face
	var shadow
	var transform: Transform3D
	var model: Transform3D
	var prone: bool
	var rotations: Array[Quaternion] = []
	var offsets := PackedVector3Array()
	var expression := PackedFloat32Array()

	func _init(cast, id: String):
		actor = cast.nodes[id]
		skeleton = cast.attention[id]._sk
		face = cast.faces[id]
		shadow = cast.silhouettes[id]
		rotations.resize(skeleton.get_bone_count())
		offsets.resize(rotations.size())

	func capture() -> void:
		transform = actor.transform
		model = actor.get_child(0).transform
		prone = shadow.prone
		expression = face._mix.duplicate()
		for i in rotations.size():
			rotations[i] = skeleton.get_bone_pose_rotation(i)
			offsets[i] = skeleton.get_bone_pose_position(i)

	func recover(weight: float) -> void:
		if weight <= 0.:
			return
		if weight >= 1.:
			actor.transform = transform
			actor.get_child(0).transform = model
		for i in rotations.size():
			var rot := rotations[i]
			var pos := offsets[i]
			if weight < 1.:
				rot = skeleton.get_bone_pose_rotation(i).slerp(rot, weight)
				pos = skeleton.get_bone_pose_position(i).lerp(pos, weight)
			skeleton.set_bone_pose_rotation(i, rot)
			skeleton.set_bone_pose_position(i, pos)
		for i in expression.size():
			face._mix[i] = lerpf(face._mix[i], expression[i], weight)
		face._commit()
		shadow.place(prone, false)


var active := false
var _play: SilentPerformance
var _poses := {}
var _last := {}


func reset(cast) -> void:
	for id in _last:
		if is_same(cast._posed.get(id), _last[id]):
			_poses[id].recover(1.)
			cast.attention[id].reset()
			cast._posed.erase(id)
	_last.clear()
	active = false


func apply(cast, state: Dictionary, time: float) -> void:
	active = false
	var attack: float = cast._events.get("writer_attack", -INF)
	var death: float = cast._events.get("merchant_death_unseen", -INF)
	var hall := time >= attack - 120. and time < attack + 570.
	var room := time >= death - 720. and time < death + 396.
	if not hall and not room:
		if not _last.is_empty():
			reset(cast)
		return
	var victim := "detective" if hall else "merchant"
	var delta := time - (attack if hall else death)
	# 大厅出手的瞬间就是扣血点。卧房倒地的触地帧对齐商人身亡时刻。
	var age := delta / 67. if hall else delta / 32. + Fall.CONTACT
	var strength := _window(delta, -120., -64., 342., 570.) if hall else _window(delta, -720., -480., 135., 396.)
	for id in ["writer", victim]:
		if not cast.nodes[id].visible:
			continue
		active = true
		if is_same(_last.get(id), state) and is_same(cast._posed.get(id), state):
			continue
		if not _play:
			_play = SilentPerformance.new(cast)
		if not _poses.has(id):
			_poses[id] = BasePose.new(cast, id)
		var base: BasePose = _poses[id]
		base.capture()
		_perform(base.actor, state.poses, id, victim, age, strength)
		base.recover(1. - strength)
		# 暂停时复用整帧，换时间、退出或切换镜头后再按需采样。
		cast._posed[id] = state
		_last[id] = state


static func _window(t: float, start: float, rise: float, hold: float, stop: float) -> float:
	return smoothstep(start, rise, t) * (1. - smoothstep(hold, stop, t))


func _perform(actor: Node3D, poses: Dictionary, id: String, victim: String, age: float, strength: float) -> void:
	var hall := victim == "detective"
	var writer := id == "writer"
	var other := victim if writer else "writer"
	var p: Dictionary = poses[id]
	var q: Dictionary = poses[other]
	var toward := Vector2(q.x - p.x, q.z - p.z)
	var aim := atan2(toward.x, toward.y)
	var reach := 0.
	var eye_height: float = Eyes.EYES[other].x
	if not hall:
		# 门边最后半步。推撞后作家收手，目光随对方下落，身体再转向出口。
		if writer:
			var press := _window(age, -1.09, -.07, .19, 1.43)
			reach = clampf(toward.length() - .96, 0., .48) * press
			var step := toward.normalized() * reach
			actor.position += Vector3(step.x, 0., step.y)
			actor.rotation.y = lerp_angle(p.yaw, aim, strength)
			eye_height = lerpf(eye_height, .19, smoothstep(.27, 1.23, age))
		else:
			# 商人先转身，脚下失衡时肩胯依次回到现场的仰卧朝向。
			var pivot := _window(age, -9., -3.6, .06, .86)
			actor.rotation.y = lerp_angle(p.yaw, aim, .66 * pivot)
	var action := "strike" if hall else "shove"
	if not writer:
		action = "stagger" if hall else "fall"
	var local := age if action == "fall" else age + Acting.CONTACT
	var gait: Vector2 = Routes.GAIT[id]
	var distance: float = (p.phase - gait.x) * gait.y / TAU + reach
	var step_weight := _window(age, -1.16, -.7, -.35, -.02) if writer and not hall else 0.
	_play.apply(id, {
		"action": action, "local": local, "seconds": 30. + age, "duration": 4.,
		"target": Vector3(q.x, eye_height + .018, q.z),
		"walk": maxf(p.walk, step_weight * .47), "turn": p.turn / 1.35, "distance": distance,
		"mood": "firm" if writer else "shock", "speech": 0., "mouth": 0.,
		"status": "active" if action == "fall" else p.status
	})
