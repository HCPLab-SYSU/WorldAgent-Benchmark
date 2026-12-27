extends RefCounted
## 形态键以原演员自身的中性脸为基准。只采样传入时刻，跳转无需补帧。

const FULL := [&"blink", &"gazeX", &"gazeY", &"arch", &"concern", &"warm",
	&"press", &"open", &"wide", &"round", &"soft"]
# 起始相位、眨眼节奏、说话力度、眉眼动作幅度。
const MANNER := {
	"detective": Vector4(.53, .97, .974, .91),
	"pianist": Vector4(2.12, 1.09, 1., 1.12),
	"butler": Vector4(1.26, .883, .917, .80),
}
# 每组的起音、收束不同，试演的标点停顿仍由外部控制。
const PHRASES := [
	[6, 7, 8, 10, 9, 6, 8], [10, 8, 6, 9, 7, 10, 6],
	[8, 6, 7, 9, 10, 8, 6], [6, 9, 10, 8, 6, 7, 10],
]
const APERTURE := [.96, .565, .729, .809, .683]
const BLINK_CUES := [.55, 4.462, 7.294, 11.732, 12.057, 17.082]
const PERIOD := 20.16

var _mesh: MeshInstance3D
var _slots := PackedInt32Array()
var _mix := PackedFloat32Array()
var _prev := PackedFloat32Array()
var _style: Vector4
var _closed := .949
var _seed: int


func _init(model: Node3D, id: String):
	for node in model.find_children("*", "MeshInstance3D", true, false):
		var part := node as MeshInstance3D
		if not part.mesh or part.find_blend_shape_by_name(&"blink") < 0:
			continue
		_mesh = part
		break
	if not is_instance_valid(_mesh):
		return
	for name in FULL:
		var slot := _mesh.find_blend_shape_by_name(name)
		if slot < 0:
			break
		_slots.append(slot)
	_mix.resize(FULL.size())
	_prev.resize(FULL.size())
	_prev.fill(-5.)
	_seed = id.hash() % 97
	_style = MANNER.get(id, Vector4(.031 * (id.hash() % 591), .895 + .017 * (_seed % 13), 1., 1.))
	if _blink(_style.x) > 0.:
		_style.x += .62
	_closed = .977 if id == "pianist" else .949
	update(0., 0.)


func _blink(time: float) -> float:
	var cycle := floorf(time / PERIOD)
	var local := fposmod(time, PERIOD)
	for i in BLINK_CUES.size():
		# 相邻两次短眨沿用同一偏移，防止次序倒置。端点预留足够的开眼时间。
		var seed := _seed + cycle * 3.79 + (3 if i == 4 else i) * 1.73
		var dt: float = local - BLINK_CUES[i] - .41 * sin(seed)
		if dt < 0. or dt >= .25:
			continue
		var end := .182 + .036 * sin(seed * 2.7)
		var extent := 1.
		if i == 4:
			end *= .84
			extent = .60 + .39 * cos(seed * 1.31)
		return extent * (smoothstep(0., end * .292, dt) - smoothstep(end * .433, end, dt))
	return 0.


# 剧情只提供每帧的语音包络，侦探篇也可传入文本节拍。两种头部共用
# 相邻口型的过渡，声量控制开合，不从振幅猜测语言或真实音素。
static func speech_beat(t: float, seed: int, line: int) -> float:
	var phase := .37 * seed + .73 * posmod(line, 31)
	return (t - .171) / .137 + .116 * sin(4.13 * t + phase)


static func speech_slot(n: int, seed: int, line: int) -> int:
	var group := floori(n / 7.)
	var phrase := posmod(group + seed + line + floori(group * .419), PHRASES.size())
	return PHRASES[phrase][posmod(n, 7)]


func _speech(t: float, gain: float, line: int) -> void:
	_mix[6] = _closed * (1. - gain)
	if gain <= 0.:
		return
	# 以试走的每字 137 毫秒为节拍，张口略早于音节中心。
	var beat := speech_beat(t, _seed, line)
	var base := floori(beat)
	var f := smoothstep(.024, .979, beat - base)
	for j in 2:
		var n := base + j
		var slot := speech_slot(n, _seed, line)
		var weight := f if j else 1. - f
		# PP 来自节拍表，并非实际辅音标注。连续强音上避免整拍闭嘴；
		# 先松开双唇再进入 CH，分摊同一份权重，防止两套口型叠加过量。
		if slot == 6:
			var release := .79 * smoothstep(.28, .87, gain)
			_mix[6] += weight * APERTURE[0] * gain * (1. - release)
			weight *= release
			slot = 10
		var pressure := _style.z * (.925 + .075 * cos(n * 1.37))
		_mix[slot] += weight * APERTURE[slot - 6] * gain * pressure


## 有目标时，短扫视围绕对方的眼睛与下半张脸。独立试装时保留自然游移。
func _eyes(t: float, attention, feeling: String) -> void:
	var lid := _blink(t)
	var step := 1.14 * t + .255 * sin(1.52 * t) + .083 * sin(3.66 * t)
	var k := floorf(step)
	var phase := step - k
	# 小幅扫视比横跨视野的扫视更短。落点稍过冲再回正，注视期保留极轻的漂移。
	# 以每次扫视的相位采样，前后段端点一致，倒放和直接跳转不需要历史帧。
	var origin := Vector2(sin(k * 2.41 + _seed), cos(k * 1.79))
	var target := Vector2(sin((k + 1.) * 2.41 + _seed), cos((k + 1.) * 1.79))
	var travel := .046 + .019 * origin.distance_to(target)
	var move := smoothstep(0., travel, phase)
	var settle := move - smoothstep(travel, travel + .09, phase)
	var point := origin.lerp(target, move + .032 * settle)
	var drift := smoothstep(.18, .51, phase) - smoothstep(.64, 1., phase)
	var x := point.x + .042 * drift * sin(k * 3.77 + _seed)
	var y := point.y + .027 * drift * cos(k * 2.53 + _seed)
	var gaze := Vector2(.183 * x, .144 * y)
	var strength := 1.
	if attention:
		strength = clampf(attention.strength, 0., 1.)
		# 听者在对方的眼睛和口型之间短暂换焦。重拍时收窄游移，
		# 侧视时为目标本身留足行程，避免眼球在左右极限上停住。
		var hold := clampf(attention.accent, 0., 1.)
		var glance := smoothstep(-.55, .66, -y) * float(attention.listening)
		var fixation := Vector2(.034 * x, .064 * y - .087 * glance) * (1. - .64 * hold)
		var aim: Vector2 = attention.gaze
		var offset := gaze.lerp(fixation, attention.focus)
		offset.x *= 1. - .83 * smoothstep(.24, .43, absf(aim.x))
		gaze = aim + offset
		lid = maxf(lid, attention.closure)
	# 八位配角仅有眼睑和眼球通道。微笑也能收眼，专注时缩小游移，
	# 已指定的注视目标和强制闭眼仍有优先权。
	if feeling == "warm":
		# 眼角比嘴角晚一点放松，保持笑容时仍有呼吸起伏。
		var smile := .071 + .014 * sin((t - .09) * 1.34 + .31 * sin((t - .09) * .84))
		lid += (1. - lid) * smile * strength
	elif feeling == "curious" and attention:
		gaze = gaze.lerp(attention.gaze, .42 * strength)
	# 上眼睑随下视略降，不让眼球形变穿出闭合的眼皮。
	lid = maxf(lid, smoothstep(.155, .4, -gaze.y) * .124)
	_mix[0] = lid
	_mix[1] = clampf(gaze.x, -.466, .466) * (1. - lid)
	_mix[2] = clampf(gaze.y, -.419, .419) * (1. - lid)


func update(seconds: float, talking: float, feeling: String = "normal", attention = null) -> void:
	if not is_instance_valid(_mesh) or (_mesh.is_inside_tree() and not _mesh.is_visible_in_tree()):
		return
	_mix.fill(0.)
	if feeling == "dead":
		_mix[0] = 1.
		_commit()
		return
	var t := seconds * _style.y + _style.x
	var gain := clampf(talking, 0., 1.)
	_eyes(t, attention, feeling)
	if _slots.size() == FULL.size():
		var beat := .5 + .5 * sin(t * 1.34 + .31 * sin(t * .84))
		var accent := gain * pow(.5 + .5 * sin(t * 5.03), 3.)
		var strength := 1.
		var speech_time := seconds
		var line := 0
		if attention:
			accent = attention.accent
			strength = attention.strength
			if attention.dialogue >= 0.:
				speech_time = attention.dialogue
				# 两个时钟同步推进，差值为该句的固定起点，换句后重新选择整组口型。
				line = roundi((seconds - speech_time) * 10.)
		_mix[3] = .035 + .049 * beat + .221 * accent * _style.w
		var emotion := (.461 + .155 * beat + .088 * accent) * strength
		match feeling:
			"curious":
				_mix[3] = minf(1., _mix[3] + emotion * _style.w)
			"worried":
				_mix[4] = emotion
			"warm":
				_mix[5] = emotion * _style.w
		_speech(speech_time, gain, line)
	_commit()


func _commit() -> void:
	for i in _slots.size():
		if _prev[i] != _mix[i]:
			_mesh.set_blend_shape_value(_slots[i], _mix[i])
			_prev[i] = _mix[i]

func dispose() -> void:
	if is_instance_valid(_mesh):
		for slot in _slots:
			_mesh.set_blend_shape_value(slot, 0.)
	_mesh = null
