extends RefCounted
## 餐厅的两次证词。曲线使用剪辑秒，停顿来自原声，跨句的反应以接话点为零。
## 玛莎的手、杖和衣裙都绑在骨盆上，只有头能动。格林的袖口和交叠的双手共用胸骨。
class Pose:
	var head := Vector3.ZERO
	var chest := Vector3.ZERO
	var eyes := Vector2.ZERO
	var focus := 0.
	var blink := 0.


static func _beat(t: float, start: float, rise: float, hold: float, end: float) -> float:
	return smoothstep(start, rise, t) * (1. - smoothstep(hold, end, t))


static func _martha(p: Pose, index: int, t: float, end: float) -> void:
	match index:
		113:
			# 请罗伊翻页，目光领向下一镜的书页。
			p.head = Vector3(.26, -.12, -.04) * _beat(t, 1.86, 2.73, 3.41, 4.13)
		115:
			p.head = Vector3(-.065, -.09, .105) * _beat(t, 1.82, 2.41, 2.83, 3.7)
		123, 124:
			# “为什么十年前……”低头避开罗伊，等到“我是见证人”才重新迎上去。
			var s := t - end if index == 123 else t
			p.head = Vector3(.305, -.24, -.068) * _beat(s, -2.23, -1.23, 1.42, 2.17)
			p.head.x += .109 * _beat(s, 2.53, 2.8, 2.89, 3.53)
		305, 306:
			var s := t - end if index == 305 else t
			p.head = Vector3(.228, -.153, .071) * _beat(s, -1.91, -.86, .41, 1.56)
		307, 308:
			var s := t - end if index == 307 else t
			p.head = Vector3(.185, -.23, -.05) * _beat(s, -1.01, -.24, 1.28, 2.51)
			# 数到孩子时顿住，留下后半句的重量。
			if index == 308:
				p.head += Vector3(.219, -.105, .073) * _beat(t, 6.14, 6.96, 7.71, end)
		310:
			p.head.x = -.111 * _beat(t, 3.09, 3.59, 4.29, 4.88)
			p.head.x += .14 * _beat(t, 4.72, 5.04, 5.16, 5.83)
		312, 313:
			var s := t - end if index == 312 else t
			p.head = Vector3(.201, -.158, -.057) * _beat(s, -1.74, -.87, .34, 1.28)


static func _green(p: Pose, index: int, t: float, end: float) -> void:
	# “就是我”压在句末，交握的手跨过接话点再回落，不打断下一次转头。
	if index in [314, 315]:
		var s := t - end if index == 314 else t
		p.chest = Vector3(.117, .252, .054) * _beat(s, -.84, -.20, .10, .68)
		p.head.x = .092 * _beat(s, -.29, -.03, .04, .62)
	match index:
		306, 307:
			# 格林说完“自己的债”仍前倾，等罗伊接话再收肩。
			var s := t - end if index == 306 else t
			var press := _beat(s, -1.54, -.86, -.43, .4)
			p.chest = Vector3(.124, -.203, -.035) * press
			p.head.x = -.086 * press
		309:
			# 走完最后一步才收肩；“稿子给我”时双手随肩收回来，再把话交给罗伊。
			var draw := _beat(t, 2.48, 3.24, 3.74, 4.56)
			p.chest = Vector3(-.132, -.213, .041) * draw
			p.head = Vector3(.19, -.22, .04) * _beat(t, 2.64, 3.19, 3.7, 4.43)
			p.eyes = Vector2(-.139, -.306)
			p.focus = _beat(t, 2.47, 2.69, 3.48, 3.95)
			p.chest += Vector3(.083, .132, 0.) * _beat(t, 4.22, 4.81, 5.04, 5.68)
		311:
			# 无对白的听者近景。视线先落，闭目停一拍，先睁眼再抬头。
			p.eyes = Vector2(.062, -.328)
			p.focus = _beat(t, .32, .51, 1.84, 2.23)
			p.blink = .95 * _beat(t, .76, .89, 1.04, 1.31)
			p.head = Vector3(.262, .199, -.083) * _beat(t, .51, 1.23, 1.85, 2.81)
			p.chest = Vector3(.09, .162, -.044) * _beat(t, .74, 1.49, 1.89, 3.07)
		315, 316:
			var s := t - end if index == 315 else t
			p.chest += Vector3(-.085, -.131, 0.) * _beat(s, -.89, -.21, .27, .92)
			p.head.x += -.079 * _beat(s, -.83, -.32, .26, .85)
			# “那个把病房让出来的女人”说完才转开，越过原声的一秒停顿。
			p.eyes = Vector2(-.193, -.102)
			p.focus = _beat(s, 2.64, 2.86, 3.78, 4.26)
			p.head += Vector3(.153, -.363, .066) * _beat(s, 2.78, 3.4, 4.02, 5.19)
			p.chest += Vector3(.055, -.259, .042) * _beat(s, 2.97, 3.65, 4.28, 5.57)


static func apply(cast, acting, id: String, cue: Dictionary, cut: Dictionary,
		index: int, local: float, duration: float) -> void:
	if id not in ["old_lady", "doctor"] or int(cut.scene) not in [10, 26]:
		return
	var p := Pose.new()
	if id == "old_lady":
		_martha(p, index, local, duration)
	else:
		_green(p, index, local, duration)
	if p.head == Vector3.ZERO and p.chest == Vector3.ZERO and p.focus == 0. and p.blink == 0.:
		return
	var body = cast.drivers[id]
	var rig: Skeleton3D = body._sk
	var eyes = cast.attention[id]
	# 只在本帧的 cue 中暂存基础姿态。同帧重采样不会叠加，跳句无需读上一帧。
	if not cue.has("testimony") or cue.testimony.seconds != cue.seconds or cue.testimony.id != id:
		cue.testimony = {
			"seconds":cue.seconds, "id":id,
			"chest":rig.get_bone_pose_rotation(body._chest), "neck":rig.get_bone_pose_rotation(body._head),
			"gaze":eyes.gaze, "closure":eyes.closure
		}
	var base: Dictionary = cue.testimony
	var still := 1. - smoothstep(0., .75, cue.walk)
	var turn := Quaternion.from_euler(p.chest * still)
	# 颈部抵消肩线转角，保持视线与肩膀各自的节奏。原步态、手杖、口型不参与叠加。
	var neck: Quaternion = turn.inverse() * Quaternion.from_euler(p.head * still) * base.neck
	var angles := neck.get_euler().clamp(Vector3(-.39, -.81, -.21), Vector3(.53, .81, .21))
	rig.set_bone_pose_rotation(body._head, Quaternion.from_euler(angles))
	if id == "doctor":
		rig.set_bone_pose_rotation(body._chest, base.chest * turn)
		eyes.gaze = base.gaze.lerp(p.eyes, p.focus * still)
		eyes.closure = maxf(base.closure, p.blink * still)
		cast.faces[id].update(cue.seconds, cue.mouth, acting.AFFECT.get(cue.mood, "normal"), eyes)
