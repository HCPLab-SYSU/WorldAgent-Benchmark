extends RefCounted
## 对话中的走位。0 是交谈点，1 是同一条通路尽头的候场点。
## 每人先写起点，再列 [哪一句、走到哪里、何时起步、行走多久]。未写的时间沿用上个落点。
## 所有点都在已量过净距的原通路内。按绝对片时取样，跨句、停留和后退均不需要补走。
const Marks = preload("res://cinema/blocking/marks.gd")
const ROUTES := {
	# 马丁不愿讲下去，罗伊靠近听。露西先跟厨师说话，再被走来的罗伊问住。
	4:{0:[.42, [50, 0., .21, 1.05], [55, .39, .44, 1.04], [61, 0., .31, 1.09]]},
	5:{0:[.83, [62, 0., .05, 1.66]], 2:[.64, [65, 0., .12, 1.37]]},
	6:{0:[.87, [70, 0., .76, 1.77]], 1:[.56, [72, 0., .35, 1.28]],
		2:[.94, [74, .39, 1.56, 1.15], [76, 0., .19, .95]]},
	7:{0:[.93, [82, 0., .46, 1.88]], 2:[0., [86, .69, .46, 1.51]]},
	# 北院的三个人循声聚拢。餐厅里护士上前接话，琴边的人开始躲开罗伊。
	8:{2:[.76, [100, 0., .17, 1.3]]},
	9:{0:[.96, [103, 0., .38, 1.87]], 1:[.63, [103, 0., .91, 1.24]],
		2:[.98, [103, .43, 1.46, 1.27], [108, 0., .15, 1.03]]},
	10:{1:[.63, [113, 0., .51, 1.32]], 2:[.54, [116, 0., .08, 1.09]]},
	11:{0:[.47, [127, 0., .19, 1.14]], 2:[.46, [129, 0., .12, 1.1], [136, .58, .42, 1.32]]},
	# 灯灭前费恩把话压低。到楼上后先后绕进房间，两人又退到西廊密谈。
	12:{1:[.62, [144, 0., .14, 1.47]], 0:[.42, [147, 0., .09, .97]]},
	13:{1:[.75, [158, 0., .02, 1.65]], 2:[.6, [162, 0., .59, 1.26]]},
	14:{0:[.93, [165, 0., 1.4, 1.94]], 1:[.96, [165, 0., .17, 1.86]],
		2:[.62, [167, 0., .21, 1.25]]},
	15:{0:[.57, [182, 0., .13, 1.19], [186, .42, .42, 1.14], [190, 0., .38, 1.09]],
		1:[0., [196, .48, .42, 1.2], [199, .98, .56, 1.16]]},
	# 早饭时伸手递唱片的露西被喝止。医生被厨房叫走，管家去取药箱。
	16:{2:[.71, [204, 0., .08, 1.41], [206, .4, .09, .89], [210, 0., .21, 1.11]]},
	17:{2:[.83, [219, 0., .03, 1.26], [221, .92, .19, 1.79]],
		1:[0., [221, .92, .65, 1.84]]},
	19:{1:[.51, [241, 0., .23, 1.33]], 2:[.68, [242, 0., .54, 1.42]]},
	# 暂避马丁拿外套的手。诊室里医生听到锁舌的细节才走近。
	20:{2:[.69, [257, 0., .26, 1.35]], 1:[0., [258, .44, .14, 1.05], [262, .98, .33, 1.34]]},
	22:{0:[.83, [272, 0., .07, 1.56]], 2:[.66, [274, 0., .14, 1.39]]},
	23:{0:[.81, [283, 0., .17, 1.34]], 2:[.63, [286, 0., .06, 1.3], [290, .79, 1.72, 1.45]]},
	24:{1:[.53, [293, 0., .37, 1.14]]},
	25:{0:[.61, [298, 0., .64, 1.56]], 1:[0., [303, .69, 1.32, 1.82]]},
	# 琴边告别。罗伊让两只杯子分开，后来独自在壁炉旁等。
	26:{2:[.64, [307, 0., .04, 1.4]], 1:[.46, [309, 0., 1.06, 1.28]]},
	27:{0:[0., [325, .4, .35, 1.23]], 1:[0., [328, .84, .39, 1.68]]},
	28:{0:[.48, [330, 0., .49, 1.23]], 2:[.66, [331, 0., .04, 1.26]]},
	29:{0:[.95, [342, .34, .81, 1.52], [346, 0., .26, 1.13]]},
	# 念信时众人克制不动。直到被激怒的人自己走近，才把画面交给他。
	30:{0:[.67, [354, 0., .27, 1.53]], 2:[.56, [360, 0., .02, 1.1]]},
	31:{0:[.85, [372, 0., .26, 1.75]]},
	33:{0:[.62, [393, 0., .08, 1.23]]},
	34:{2:[.73, [401, 0., .04, 1.03]]},
	35:{1:[.92, [405, 0., .04, 1.26], [407, .97, .18, 1.78]],
		0:[0., [407, .84, 1., 1.72]]},
	37:{1:[.69, [411, 0., .12, 1.4]]}
}


static func planned(cut: Dictionary, index: int) -> bool:
	var group: Dictionary = ROUTES.get(int(cut.scene), {})
	for path in group.values():
		for n in range(1, path.size()):
			if path[n][0] == index:
				return true
	return false


static func travel(setup: Dictionary, cut: Dictionary, index: int, actor: Node3D, i: int, local: float, duration: float) -> Dictionary:
	var plan: Array = ROUTES.get(int(cut.scene), {}).get(i, [])
	if not actor.visible or plan.is_empty() or cut.action in ["strike", "shove", "flee"] or (
			cut.shot == "enter" and cut.speaker == String(actor.name)):
		return Marks.travel(setup, cut, actor, i, local, duration)
	var home: Vector3 = setup.slots[i]
	var mark: Vector3 = setup.marks[i]
	var start := home.lerp(mark, plan[0])
	for n in range(1, plan.size()):
		var change: Array = plan[n]
		if index < int(change[0]):
			break
		var end := home.lerp(mark, change[1])
		if index == int(change[0]):
			var span := minf(change[3], duration - .04)
			var delay := minf(change[2], duration - span - .02)
			var t := (local - delay) / span
			var path := {"slots":[end], "marks":[start]}
			var align := {"action":"look", "shot":"enter", "speaker":String(actor.name)}
			var step := Marks.travel(path, align, actor, 0, t * .54, .76)
			step.business = true
			step.away = end.distance_to(mark) < start.distance_to(mark)
			if actor.name == &"detective":
				step.distance = step.length * step.progress
			return step
		start = end
	actor.position = start
	return {"walk":0., "distance":0., "turn":0.}


# 目光先行，肩膀跟上。短退一步不转身。起点和终点沿用原来的对话视线。
static func face(actor: Node3D, motion: Dictionary, target: Vector3, opening: bool) -> Vector3:
	if not motion.has("business"):
		return target
	var u: float = motion.u
	var rest := actor.rotation.y
	var step: float = angle_difference(rest, motion.heading)
	var arrive := 1. - smoothstep(.48, 1., u)
	var depart := 1. if opening else smoothstep(0., .42, u)
	var stride := depart * arrive
	# 移动方向越过背后时不能在正负 π 两侧跳变。正对来路后退一步时保持肩线。
	var short: bool = motion.length < 1.13 and motion.away
	var weight := .2 if short else lerpf(.87, .19, smoothstep(1.57, 2.78, absf(step)))
	var amount := sin(step) * stride * weight
	motion.start_yaw = rest + (amount if opening else 0.)
	motion.end_yaw = rest
	actor.rotation.y = rest + amount
	motion.turn += .31 * amount * (1. - 2. * u)
	var forward := actor.position + actor.basis.z * actor.position.distance_to(target)
	forward.y = target.y - .117
	return target.lerp(forward, stride * (.23 if short else .57))
