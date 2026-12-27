extends Node3D
## 第六章「回来的人」。从大厅切到门柱间，走向信箱，跟着老乔的手看鞋印，
## 等众人看过信箱外的雪，再回到人脸。全场含末尾停顿都沿用场次秒数。
const Drift = preload("snow/drift.gd")
const Mailbox = preload("snow/mailbox.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const Lunge = preload("res://cinema/blocking/lunge.gd")
const Eyes = preload("res://actors/attention.gd")
const ROY := "detective"
const HART := "hunter"
const JOE := "gardener"
# 走在脚印两侧。罗伊带箱，走西侧，给弯腰时的箱子留出空间。
const WALK := {
	"marks": [Vector3(-.83, .072, 15.93), Vector3(-.36, .072, 15.41), Vector3(1.07, .072, 17.11)],
	"slots": [Vector3(-.94, .072, 20.91), Vector3(-.275, .072, 19.48), Vector3(1.026, .072, 20.47)]
}
const DELAY := [.98, 1.78, .47]
const STEP_IN := {"marks":[Vector3(-.275, .072, 19.48)], "slots":[Vector3(-.24, .072, 20.08)]}
var _snow: Drift


func _ready():
	hide()
	_snow = Drift.new()
	add_child(_snow)
	add_child(Mailbox.new())


func conceal() -> void:
	hide()


func compose(rig, cast, acting, scene: Dictionary, cut: Dictionary, _index: int, seconds: float) -> bool:
	if scene.place != "arch" or cut.chapter != 5:
		return false
	if not _snow.material_override and rig.stage:
		_snow.material_override = rig.stage.materials.finish({"kind":"land"})
	show()
	cast.show()
	for id in cast.nodes:
		cast.nodes[id].visible = id in scene.actors
	var t: float = seconds - scene.start / 30.
	var moves := {}
	for n in scene.actors.size():
		var id: String = scene.actors[n]
		var actor: Node3D = cast.nodes[id]
		var enter := {"shot":"enter", "action":"look", "speaker":id}
		if id == HART and t >= 22.62:
			moves[id] = Marks.travel(STEP_IN, enter, actor, 0, t - 22.62, 1.2)
		else:
			moves[id] = Marks.travel(WALK, enter, actor, n, (t - DELAY[n]) / 1.18, 5.45)
	var local: float = seconds - (cut.start + cut.lead) / 30.
	var mouth := _mouth(cut.mouth, local)
	var crouch := _beat(t, 6.72, 8.18, 13.73, 15.67)
	for id in scene.actors:
		var actor: Node3D = cast.nodes[id]
		var move: Dictionary = moves[id]
		var speaker: bool = id == cut.speaker
		var target := _look(cast, id, t)
		var dir := target - actor.position
		var angle := atan2(dir.x, dir.z)
		var base := 1.05 if id == ROY else (-1.03 if id == JOE else .0)
		# 先转眼睛，最后一步落地时转肩。第二次向前一步时哈特已面对雪道。
		var pivot := smoothstep(.66, .99, move.u)
		var face := base + clampf(angle_difference(base, angle), -.74, .74) * .68
		if id == HART and t >= 22.62:
			pivot = 1.
		actor.rotation.y = lerp_angle(move.heading, face, pivot)
		move.end_yaw = face
		var cue := {
			"seconds":seconds, "local":local, "duration":(cut.duration - cut.lead) / 30.,
			"status":"active", "action":cut.action if speaker else "listen",
			"mood":cut.mood if speaker else "think", "speech":cut.length / 30. if speaker else 0.,
			"mouth":mouth if speaker else 0., "target":target,
			"turn":angle_difference(move.heading, face) * pivot * (1. - pivot),
			"walk":move.walk, "distance":move.length * move.progress if id == ROY else move.distance,
			"defer_coat":id == ROY and crouch > 0.
		}
		acting.apply(id, cue)
		if id != ROY:
			Lunge.plant(cast.drivers[id], move)
			if id == JOE and cut.id == "06_001":
				_point(cast.drivers[id], _beat(local, .15, .52, 1.45, 2.12))
		else:
			_study(cast, crouch)
	_camera(rig, t, detail(cut, t))
	return true


static func _mouth(curve: String, time: float) -> float:
	var k := floori(time * 30.)
	if k < 0 or k >= curve.length():
		return 0.
	var a := curve.unicode_at(k) - 48
	var b := curve.unicode_at(mini(k + 1, curve.length() - 1)) - 48
	return lerpf(a, b, fposmod(time * 30., 1.)) / 9.


static func _beat(t: float, rise: float, peak: float, hold: float, end: float) -> float:
	return smoothstep(rise, peak, t) * (1. - smoothstep(hold, end, t))


func _look(cast, id: String, t: float) -> Vector3:
	var roy: Vector3 = cast.nodes[ROY].position + Vector3.UP * Eyes.EYES[ROY].x
	var hart: Vector3 = cast.nodes[HART].position + Vector3.UP * Eyes.EYES[HART].x
	var joe: Vector3 = cast.nodes[JOE].position + Vector3.UP * Eyes.EYES[JOE].x
	var beyond := Vector3(.37, .42, 26.8)
	var shoe := Drift.center(1)
	var aim: Vector3
	match id:
		ROY:
			aim = joe.lerp(shoe, _beat(t, 6.43, 7.04, 13.8, 14.94))
			aim = aim.lerp(beyond, _beat(t, 18.76, 20.15, 22.62, 23.73))
			aim = aim.lerp(hart, _beat(t, 22.85, 23.66, 30.98, 31.88))
			aim = aim.lerp(beyond, smoothstep(36.5, 38.29, t))
		JOE:
			aim = roy.lerp(shoe, _beat(t, 5.82, 6.32, 7.65, 8.32))
			aim = aim.lerp(beyond, _beat(t, 17.75, 19.81, 22.55, 23.42))
			aim = aim.lerp(hart, _beat(t, 22.95, 23.91, 27.89, 28.73))
			aim = aim.lerp(hart, _beat(t, 30.81, 31.43, 35.34, 36.11))
			aim = aim.lerp(Drift.FIRST, smoothstep(36.2, 37.38, t))
		_:
			aim = joe.lerp(Drift.FIRST, _beat(t, 6.17, 7.15, 11.43, 12.81))
			aim = aim.lerp(roy, _beat(t, 12.44, 13.17, 16.13, 16.94))
			aim = aim.lerp(beyond, _beat(t, 19.17, 20.13, 22.71, 23.38))
			aim = aim.lerp(roy, _beat(t, 22.91, 23.65, 31.74, 32.28))
			aim = aim.lerp(beyond, smoothstep(37.02, 38.51, t))
	return Drift.FIRST.lerp(aim, smoothstep(2.72, 4.13, t))


func _point(driver, weight: float):
	if weight <= 0.:
		return
	# 老乔手套与小臂共用肘骨。以手套末端在肘骨局部空间的位置校正指向。
	var sk: Skeleton3D = driver._sk
	var arm: int = driver._forearm[0]
	var elbow := sk.global_transform * sk.get_bone_global_pose(arm)
	var toward := (elbow.affine_inverse() * Drift.center(1)).normalized()
	var correction := Quaternion(Vector3(-.105, -.418, -.012).normalized(), toward)
	var delta := Quaternion.IDENTITY.slerp(correction, weight)
	sk.set_bone_pose_rotation(arm, sk.get_bone_pose_rotation(arm) * delta)


func _study(cast, weight: float):
	if weight <= 0.:
		return
	var gait = cast.gait
	var sk: Skeleton3D = gait._sk
	var pelvis := sk.get_bone_global_pose(gait._pelvis)
	pelvis.origin += Vector3(0., -.112, -.073) * weight
	sk.set_bone_pose_position(gait._pelvis, pelvis.origin)
	# 向鞋尖俯身，右肩反转，手提箱仍然垂直。视线已在脚下，颈部只需补一部分俯角。
	var bend := Quaternion(Vector3.RIGHT, .49 * weight)
	sk.set_bone_pose_rotation(gait._spine, sk.get_bone_pose_rotation(gait._spine) * bend)
	sk.set_bone_pose_rotation(gait._r_shoulder, bend.inverse() * sk.get_bone_pose_rotation(gait._r_shoulder))
	# 俯身会改变提箱与右膝的相对位置，先落稳右肩，再让膝盖与衣角避开箱侧。
	gait._left.solve(pelvis, weight, gait._left.clearance)
	gait._right.solve(pelvis, weight, gait._right.clearance, gait._case_space())
	gait.fit_coat()
	sk.set_bone_pose_rotation(gait._head, Quaternion(Vector3.RIGHT, -.136 * weight) * sk.get_bone_pose_rotation(gait._head))
	cast.silhouettes[ROY].place(false, false)


# 拉远后保留信箱和第一枚脚印，等乔说完才切回哈特。立绘与机位共用同一切点。
static func detail(cut: Dictionary, t: float) -> bool:
	return (cut.id == "06_001" and t >= 11.78) or cut.id in ["06_002", "06_003"]


func _camera(rig, t: float, footprints: bool):
	var eye: Vector3
	var aim: Vector3
	var fov: float
	if t < 11.78:
		# 走到信箱停下；老乔抬手，视线顺势下移。
		var pull := smoothstep(.16, 5.62, t)
		var lean := smoothstep(6.44, 10.94, t)
		eye = Vector3(-.29, 1.19, 22.53).lerp(Vector3(-.69, 1.93, 25.56), pull)
		eye += Vector3(.31, .17, -.29) * lean
		aim = Vector3(0., 1.17, 17.16).lerp(Vector3(.091, .747, 20.71), pull)
		aim.y -= .047 * lean
		fov = 34.
	elif footprints:
		# 看清前掌和后跟，再沿脚印退到起点。信箱立柱与第一枚鞋印同框，
		# 信箱之外留一大块没被踩过的雪，给「一片白」留出停顿。
		var reveal := smoothstep(15.77, 21.74, t)
		var drift := smoothstep(11.78, 15.83, t)
		eye = Vector3(.139, 1.42, 21.83 + .32 * drift).lerp(Vector3(-1.965, 3.45, 23.39), reveal)
		aim = Vector3(.335, .051, 20.887 + .39 * drift).lerp(Vector3(.75, .412, 21.94), reveal)
		fov = lerpf(29., 37., reveal)
	else:
		# 哈特上前一步，罗伊抬头回应。最后一句说完回到三人的远景。
		var retreat := smoothstep(35.85, 41.98, t)
		var advance := smoothstep(22.5, 29.9, t)
		eye = Vector3(-.063, 1.47, 24.91 - .32 * advance).lerp(Vector3(-1.51, 2.59, 26.28), retreat)
		aim = Vector3(-.025, 1.327, 20.56).lerp(Vector3(.1, .92, 20.91), retreat)
		fov = lerpf(29., 33., retreat)
	var back := eye - aim
	var frame: Vector2 = rig.lens.get_viewport().get_visible_rect().size
	var span := tan(deg_to_rad(fov * .5)) * maxf(1., (16. / 9.) * frame.y / frame.x)
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	rig.place("gate", aim, rad_to_deg(atan2(back.x, back.z)), rad_to_deg(asin(back.normalized().y)),
		rad_to_deg(2. * atan(span)), back.length())
