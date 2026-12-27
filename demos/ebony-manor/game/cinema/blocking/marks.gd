extends RefCounted
## 各段只按当前场次、上一句的对象和绝对片时求值。没有依赖播放方向的上一帧。
const Routes = preload("res://world/routes.gd")
const Contact = preload("res://cinema/performance.gd")
const Eyes = preload("res://actors/attention.gd")


static func _receiver(scene: Dictionary, cue: Dictionary, i: int, frame: float) -> int:
	var who: Array = scene.actors
	var arrivals: Dictionary = scene.get("arrivals", {})
	var speaker := maxi(0, who.find(cue.get("speaker", "")))
	var other := who.find(cue.get("peer", ""))
	var chosen := other if speaker == i else speaker
	if chosen >= 0 and chosen != i and arrivals.get(who[chosen], 0.) <= frame:
		return chosen
	for k in who.size():
		if k != i and arrivals.get(who[k], 0.) <= frame:
			return k
	# 独自在场，朝来人的入口望去。
	return 1 if i == 0 else 0


static func _height(id: String) -> float:
	return Eyes.EYES.get(id, Vector3(1.62, 0., 0.)).x


static func _travel(t: float, duration: float) -> float:
	# 匀速段前后各以余弦起停。路程导数连续，且中段步频不因句子长度而加快。
	var u := clampf(t / duration, 0., 1.)
	var edge := .19
	var x := minf(u, 1. - u)
	var d := x - edge * .5 if x >= edge else .5 * (x - edge / PI * sin(PI * x / edge))
	d /= 1. - edge
	return d if u <= .5 else 1. - d


static func travel(setup: Dictionary, cut: Dictionary, actor: Node3D, i: int, local: float, duration: float) -> Dictionary:
	var slot: Vector3 = setup.slots[i]
	var start: Vector3 = setup.marks[i]
	var finish := slot
	var time := local
	var role := String(actor.name)
	var span := 0.
	var run: bool = cut.action == "flee"
	var close: bool = cut.action in ["strike", "shove"] and i == 0
	if run:
		# 两人分别沿门内两侧的雪道起跑，末步留在门槛内，猎人稍晚追上。
		start.z = 13.53 if i == 0 else 13.32
		finish = Vector3(-.65 if i == 0 else .38, 0., 17.48 if i == 0 else 17.16)
		time -= .23 + i * 1.19
		span = 2.38
	elif close:
		# 从对话站位直接迈出，触碰后手臂先松开，再把脚收回。
		var victim: Vector3 = setup.slots[1]
		start = slot
		finish = victim + victim.direction_to(slot) * .976
		span = Contact.CONTACT
		time = minf(local, span * (1. - (local - .97) / .92))
	elif cut.shot == "enter" and role == cut.speaker:
		var speed: float = Routes.GAIT[role].y * 1.23
		span = minf(duration - .22, slot.distance_to(start) / speed + .33)
	else:
		actor.position = slot if actor.visible else start
		return {"walk": 0., "distance": 0., "turn": 0.}
	var u := clampf(time / span, 0., 1.)
	var progress := _travel(time, span)
	var path := finish - start
	actor.position = start + path * progress
	var stride := smoothstep(0., .205, u) * (1. - smoothstep(.79, 1., u))
	# 首尾各迈半步，整段走过整数步。上身摆动和交替落脚共用同一个相位。
	var gait: Vector2 = Routes.GAIT[role]
	var steps := 2 if close else 1 + roundi(2. * path.length() / gait.y)
	var phase := progress * (steps - 1) + .5
	if phase < 1.:
		phase = 2. * phase - 1.
	elif phase > steps - 1:
		phase = 2. * phase - steps + 1.
	return {
		"walk": stride if not close else 0., "distance": (.5 * phase - gait.x / TAU) * gait.y,
		"progress":progress, "phase":phase, "steps":steps, "run":run,
		"heading": atan2(path.x, path.z), "turn": 0., "u": u, "length": path.length()
	}


static func face(scene: Dictionary, setup: Dictionary, cut: Dictionary, previous: Dictionary,
		actors: Array, i: int, motion: Dictionary, time: float) -> Vector3:
	var actor: Node3D = actors[i]
	var id := String(actor.name)
	if cut.action == "flee":
		actor.rotation.y = motion.heading
		return actor.position + actor.basis.z * 3. + Vector3.UP * 1.48
	# 停顿沿用上一句的目光。上一句只看当时在场的人，来人现身后再转过去。
	var current := previous if cut.shot == "hold" else cut
	var last := _receiver(scene, previous, i, cut.start - 1.)
	var next := _receiver(scene, current, i, cut.start)
	if cut.start == scene.start or cut.shot == "enter" and id == cut.speaker:
		last = next
	var before: Node3D = actors[last]
	var partner: Node3D = actors[next]
	var a := before.position - actor.position
	var b := partner.position - actor.position
	# 从镜头一侧转向另一翼。直接混合两点会在左右夹谈时穿过自己的头，或突然回头。
	var axis: Vector3 = setup.slots[1] - setup.slots[0]
	var front := axis.cross(Vector3.UP).normalized() * float(setup.side)
	var right := Vector3.UP.cross(front)
	var old_angle := atan2(a.dot(right), a.dot(front))
	var angle := atan2(b.dot(right), b.dot(front))
	var change := angle - old_angle
	var lag := .035 + float(id.hash() % 9) * .012
	var span := .36 + .17 * absf(change)
	var eyes := smoothstep(lag, lag + .78 * span, time)
	var body := smoothstep(lag + .07, lag + .07 + span, time)
	var facing := atan2(front.x, front.z)
	var base: Vector3 = (setup.slots[1 if i == 0 else 0] - setup.slots[i]) if i < 2 else (
		(setup.slots[0] + setup.slots[1]) * .5 - setup.slots[i])
	var rest := atan2(base.dot(right), base.dot(front)) * .77
	var source := clampf(rest, old_angle - .63, old_angle + .63)
	var dest := clampf(rest, angle - .63, angle + .63)
	var yaw := facing + lerpf(source, dest, body)
	var aim := facing + lerpf(old_angle, angle, eyes)
	var height := lerpf(a.y + _height(String(before.name)), b.y + _height(String(partner.name)), eyes)
	var reach := lerpf(a.length(), b.length(), eyes)
	motion.turn = clampf((dest - source) * body * (1. - body), -.85, .85)
	if cut.action in ["strike", "shove"]:
		if i == 0 and time < Contact.CONTACT:
			motion.start_yaw = yaw
		yaw = lerp_angle(yaw, aim, smoothstep(0., .31, time))
		if cut.action == "shove" and i == 0:
			height = lerpf(height, .20, smoothstep(.13, 1.12, time - Contact.CONTACT))
	elif cut.shot == "enter" and id == cut.speaker:
		# 最后一步换重时转肩，在这之前让脚沿步道迈出，头颈可以先找到听者。
		motion.end_yaw = yaw
		var pivot := smoothstep(.56, 1., motion.u)
		var sweep := angle_difference(motion.heading, yaw)
		motion.turn = sweep * pivot * (1. - pivot)
		yaw = motion.heading + sweep * pivot
		aim = lerp_angle(motion.heading, aim, smoothstep(.02, .63, motion.u))
	actor.rotation.y = yaw
	var look := yaw + clampf(angle_difference(yaw, aim), -1.08, 1.08)
	return actor.position + Vector3(sin(look) * reach, height, cos(look) * reach)
