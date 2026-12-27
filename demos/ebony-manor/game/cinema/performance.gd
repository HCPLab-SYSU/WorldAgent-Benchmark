extends RefCounted
## 放映专用。根节点由调度员摆放，骨骼和表情仅取决于当前句与影片时刻。
const Gait = preload("res://actors/hero/gait.gd")
const Body = preload("res://actors/company/player.gd")
const Routes = preload("res://world/routes.gd")
const Eyes = preload("res://actors/attention.gd")
const Speech = preload("acting/speech.gd")
const Gesture = preload("acting/gesture.gd")
const Fall = preload("acting/fall.gd")
const CONTACT := .58
const AFFECT := {
	"calm": "normal", "low": "worried", "warm": "warm", "sharp": "curious",
	"afraid": "worried", "sad": "worried", "think": "curious", "firm": "normal",
	"shock": "worried"
}
var _cast
var _gestures := {}
var _mouths := {}
var _falls := {}
var _writer: Body


func _init(cast) -> void:
	_cast = cast


func _prepare(id: String) -> void:
	var actor: Node3D = _cast.nodes[id]
	_gestures[id] = Gesture.new(actor, id)
	if id == "writer":
		# 原驱动的出手时间来自观察记录。电影用同一副骨架和独立的计时器。
		_writer = Body.new(id, actor.get_child(0))
	if id in Speech.LIPS:
		_mouths[id] = Speech.new(actor, id, _cast.faces[id])


# 对谈中句首沿用导演指定的动作，长句中段让肩和腕错开收势。
# 用片段相对秒数直接求值，倒放、逐句跳转都不需要上一帧的姿势。
static func _dialogue_phrase(id: String, action: String, local: float, length: float, speech: float) -> Vector3:
	var listener := action == "listen" and speech <= 0.
	if not listener and (speech <= 0. or action not in ["lean", "look", "nod", "turn", "speak"]):
		return Vector3.ZERO
	var span := length if listener else minf(length, speech)
	if span <= 2.8 or local <= 0. or local >= span:
		return Vector3.ZERO
	var delay: float = Gesture.STYLE[id].z if listener else 0.
	var weight := smoothstep(2.8, 3.8, span) * smoothstep(0., .39, span - local)
	var phrasing := Vector3.ZERO
	# 长证词在前后两处换气。听者按各自反应时差侧耳，避免同时点头。
	for index in 2:
		var amount := weight
		if index == 1:
			amount *= .72 * smoothstep(5.5, 7., span)
		var t := local - span * (.44 if index == 0 else .76) - delay
		if listener:
			phrasing.y += amount * smoothstep(-.22, .04, t) * (1. - smoothstep(.11, .48, t))
			phrasing.z += amount * smoothstep(-.07, .31, t) * (1. - smoothstep(.4, .89, t))
		else:
			phrasing.x += amount * smoothstep(-.36, 0., t) * (1. - smoothstep(.08, .47, t))
			phrasing.y += amount * smoothstep(-.24, .12, t) * (1. - smoothstep(.18, .56, t))
	return phrasing


# 连续弧度相位。侦探篇在同一标尺上数每个半周期的落脚，不能在这里取模。
static func walk_phase(id: String, distance: float) -> float:
	if id == "detective":
		return TAU * (Gait.REST_PHASE + distance / (Gait.STRIDE * Gait.MODEL_SCALE))
	var gait: Vector2 = Routes.GAIT[id]
	return gait.x + TAU * distance / gait.y


func apply(id: String, cue: Dictionary) -> void:
	if not _gestures.has(id):
		_prepare(id)
	var actor: Node3D = _cast.nodes[id]
	var seconds := float(cue.seconds)
	var local := float(cue.local)
	var action: String = cue.action
	var falling := action == "fall" and id in ["host", "merchant"]
	if falling and not _falls.has(id):
		_falls[id] = Fall.new(_cast.drivers[id])
	var length := maxf(.001, cue.duration)
	var speech := float(cue.speech)
	var dead: bool = cue.status == "dead" or (falling and local >= Fall.END)
	var active := not dead and local >= 0. and local < speech
	var gain := clampf(cue.mouth, 0., 1.) if active else 0.
	var walk := clampf(cue.walk, 0., 1.) if not dead and not falling else 0.
	var turn := clampf(cue.turn, -1., 1.) if not dead and not falling else 0.
	var mood: String = cue.mood
	var phase := walk_phase(id, cue.distance)
	var strike := id == "writer" and action in ["strike", "shove"]
	var stagger := id == "detective" and action == "stagger"
	var age := local - CONTACT
	_cast._posed.erase(id)
	# 走过的米数决定迈步相位。动作采样器内部以原放映速度换算呼吸节拍。
	if id == "detective":
		var since := age * 460. + 54. if stagger else -INF
		_cast.gait.sample(phase, walk, seconds * 460., Gait.reaction(since), since,
			turn * 1.35, 0., actor.rotation.y, Gait.STRIDE, not dead)
	else:
		var driver: Body = _writer if id == "writer" else _cast.drivers[id]
		var clock := seconds * 470.
		if id == "writer":
			# 与侦探共用接触点，先蓄力，再向前伸展，收势后回到原片呼吸节拍。
			if strike:
				var elapsed := 68. + age * 200.
				# 推撞时臂肘前送后多停留一拍，随后慢慢松手。
				if action == "shove":
					elapsed = 68. + minf(age, 0.) * 143. + minf(maxf(age, 0.), .34) * 59. + maxf(age - .34, 0.) * 208.
				clock = maxf(clock, elapsed)
				driver.set_attack_time(clock - elapsed)
			else:
				driver.set_attack_time(-1.)
		driver.apply({
			"phase": phase, "walk": walk, "turn": turn * 1.35,
			"yaw": actor.rotation.y, "status": "dead" if dead else cue.status
		}, clock)
	var face = _cast.faces[id]
	var eyes: Eyes = _cast.attention[id]
	eyes.reset()
	if not dead:
		if action in ["strike", "stagger", "shove"] and not (strike or stagger):
			action = "flinch"
		var gesture: Gesture = _gestures[id]
		var phrasing: Vector3 = cue.get("phrasing", Vector3.ZERO)
		if not cue.has("phrasing") and not falling and cue.status == "active":
			phrasing = _dialogue_phrase(id, action, local, length, speech)
		gesture.pose(eyes, cue.target, seconds, local, length, speech, walk, mood, action, phrasing)
		if id == "detective" and not cue.get("defer_coat", false):
			_cast.gait.fit_coat()
		if falling:
			_falls[id].sample(local)
			eyes.closure = smoothstep(.66, Fall.CONTACT, local)
	if _mouths.has(id):
		_mouths[id].sample(local, gain, seconds, eyes, dead)
	if dead:
		face.update(0., 0., "dead")
	else:
		face.update(seconds, gain, AFFECT.get(mood, "normal"), eyes)
	_cast.silhouettes[id].place(dead or (falling and local >= .81), false)


func reset() -> void:
	# 下一次 frame_at 即便复用原缓存帧也必须重新摆姿，试走自行初始化步态和台词。
	for id in _gestures:
		if _mouths.has(id):
			_mouths[id].reset()
		_cast.attention[id].reset()
		_cast._posed.erase(id)
