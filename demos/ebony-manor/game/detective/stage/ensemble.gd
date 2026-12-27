extends RefCounted
## Use the same body rigs, foot solvers, facial channels and soft eye lights
## as the screening. This layer never advances the recorded first-stage reel.
const Acting = preload("res://cinema/performance.gd")
const Carry = preload("res://cinema/blocking/carry.gd")
const Handwork = preload("handwork.gd")
const Light = preload("res://cinema/stage_light.gd")
const Blocking = preload("blocking.gd")
const MOODS := {
	"neutral":"calm", "urgent":"firm", "soft":"warm", "sad":"sad",
	"guarded":"low", "angry":"sharp", "relieved":"warm",
}
const MOVES := {
	"none":"speak", "point":"point", "read":"fold", "offer":"offer", "refuse":"deny",
	"think":"look", "nod":"nod", "turn":"turn", "inspect":"lean",
	"write":"fold", "hold":"fold", "startle":"flinch",
}
var _acting: Acting
var _costumes := Carry.new()
var _eyes: Light
var hand: Handwork
var _cast
var _saved_transform: Transform3D
var _main := ""
var _secondary := ""
var _accent := .0
var _rests := PackedFloat32Array()
var _review_at := -1.
var _review_beat := false
var _line_count := 0


func setup(parent: Node3D, cast) -> void:
	_cast = cast
	_acting = Acting.new(cast)
	_eyes = Light.new()
	hand = Handwork.new()
	parent.add_child(_eyes)
	parent.add_child(hand)
	hand.setup(cast)


func enter() -> void:
	_saved_transform = _cast.transform
	_cast.transform = Transform3D.IDENTITY
	_cast._posed.clear()
	_cast.show()
	if _cast._trial:
		_cast._trial = false
		_cast._tea.hide()
	_costumes.prepare(_cast)


func leave() -> void:
	_eyes.conceal()
	hand.release()
	_costumes.reset()
	_acting.reset()
	_cast._posed.clear()
	_cast.transform = _saved_transform
	_cast.hide()


func observe(frame: Dictionary) -> void:
	# Only the public, committed review can add a cross-check gesture.
	# Missing, rejected and skipped steps keep the authored performance.
	_review_at = -1.
	_line_count = 0
	var history: Array = frame.get("history", [])
	if history.is_empty():
		return
	for procedure in history[-1].get("procedures", []):
		var decision: Dictionary = procedure.get("review", {})
		if decision.get("applied", false) and decision.get("then") == "compare_scope":
			_review_at = 1.11 if decision.get("actual", {}).get("verified", false) else .21
			return


func line(beat: Dictionary) -> void:
	_review_beat = _review_at >= 0. and _line_count == 0 and not beat.is_empty()
	if not beat.is_empty():
		_line_count += 1
	_main = MOVES.get(beat.get("gesture", "none"), "speak") if not beat.is_empty() else "still"
	_secondary = "still"
	if not beat.is_empty():
		_secondary = "look"
		if _main == "flinch":
			_secondary = "flinch"
		elif beat.get("mood", "") in ["urgent", "angry", "guarded"]:
			_secondary = "lean"
		elif _main == "offer" or beat.get("mood", "") in ["soft", "relieved"]:
			_secondary = "nod"
	_phrasing(beat.get("text", ""), maxf(.5, float(beat.get("duration", 3.8))) - .24)
	_accent = float(str(beat.get("text", "")).hash() % 83) * .277


# 台词中的停顿只安排表演节拍，不移动录音或案件时钟。
func _phrasing(text: String, speech: float) -> void:
	_rests.clear()
	for i in range(1, text.length() - 1):
		if text[i] not in "，。；？！：…、,;?!:":
			continue
		var t := speech * (i + .5) / text.length()
		if t > .55 and speech - t > .48 and (_rests.is_empty() or t - _rests[-1] > .95):
			_rests.append(t)


# 肩先松开，肘稍后回落，听者在换气后才回应。按绝对时间采样，跳转与回放一致。
func _phrases(local: float, speech: float) -> Vector3:
	var weight := Vector3.ZERO
	for rest in _rests:
		var t := local - rest
		if t < -.36 or t > .91:
			continue
		weight.x = maxf(weight.x, smoothstep(-.36, .0, t) * (1. - smoothstep(.06, .42, t)))
		weight.y = maxf(weight.y, smoothstep(-.26, .10, t) * (1. - smoothstep(.16, .55, t)))
		weight.z = maxf(weight.z, smoothstep(.12, .42, t) * (1. - smoothstep(.45, .91, t)))
	return weight * smoothstep(.0, .24, speech - local)


func _mouth(beat: Dictionary, local: float, speech: float) -> float:
	if local < .03 or local >= speech:
		return 0.
	var text: String = beat.get("text", "")
	if text.is_empty():
		return .0
	var syllable := clampf(local / speech, .0, .999999) * text.length()
	var index := int(syllable)
	if text[index] in "。；，、？！：…—— 《》“”「」()（）\n":
		return .0
	var vowel := .44 + .19 * sin(local * 17. + _accent) + .13 * cos(9.1 * local + _accent)
	var cycle := sin(fposmod(syllable, 1.) * PI)
	return clampf(vowel + .35 * cycle, .06, 1.) * smoothstep(.03, .16, local) * smoothstep(.0, .16, speech - local)


func frame(
	block: Blocking, beat: Dictionary, local: float,
	mouth: float, public_frame: Dictionary
) -> Dictionary:
	var poses := {}
	var now := block.seconds
	var mood: String = MOODS.get(beat.get("mood", "neutral"), "calm")
	if beat.get("gesture") == "think":
		mood = "think"
	elif beat.get("gesture") == "startle":
		mood = "shock"
	var duration := maxf(.5, float(beat.get("duration", 3.8)))
	var speech := duration - .24
	var phrasing := _phrases(local, speech)
	var voice := _mouth(beat, local, speech) if mouth < 0. else clampf(mouth, .0, 1.)
	for id in _cast.nodes:
		var node: Node3D = _cast.nodes[id]
		node.visible = block.tracks.has(id)
		if not node.visible:
			continue
		var actor: Blocking.Track = block.tracks[id]
		node.position = actor.pos()
		node.rotation.y = actor.yaw
		poses[id] = {"x":actor.point.x, "z":actor.point.y, "yaw":actor.yaw, "status":actor.status}
	for id in block.tracks:
		var actor: Blocking.Track = block.tracks[id]
		var talking: bool = id == block.speaker
		var listening: bool = id == block.partner or (id == "detective" and not beat.is_empty())
		var action := _main if talking else (_secondary if listening else "still")
		if block.speaker == "" and id == "detective" and not beat.is_empty():
			action = _main
		var feeling := mood if talking else "calm"
		if listening and not talking and mood in ["sharp", "sad", "low", "shock"]:
			feeling = "think" if mood == "sharp" else "low"
		var cue := {
			"seconds":now, "local":local, "duration":duration,
			"turn":actor.turn, "distance":actor.distance, "walk":actor.walk,
			"speech":speech if talking else .0, "mouth":voice if talking else .0,
			"status":actor.status, "target":block.aim(id, beat),
			"mood":feeling, "action":action,
		}
		if not block.speaker.is_empty() and (talking or listening) and action in ["speak", "look", "nod", "lean"]:
			cue.phrasing = phrasing
		if _review_beat and block.focus.is_finite() and id in ["detective", block.partner]:
			var elapsed := local - _review_at
			if elapsed >= .0 and elapsed < 2.17 and actor.walk < .65:
				var glance := smoothstep(.0, .31, elapsed) * smoothstep(0., .54, 2.17 - elapsed)
				cue.target = cue.target.lerp(block.focus, glance)
				cue.erase("phrasing")
				cue.action = "point" if id == "detective" else "look"
				if not talking:
					cue.local = elapsed
					cue.duration = 2.17
		_acting.apply(id, cue)
		# The long case describes the owner at his desk. His body must not
		# inherit the unrelated prone pose of the first-stage recording.
		if id == "host" and public_frame.get("campaign", false) and block.room == "S":
			_seated()
	# A serving tray is legitimate only in a scene about serving tea.
	# Default to the empty-handed costumes when answering questions.
	var cut := {
		"scene": 99, "id":"detective", "start":(now - local) * 30.,
		"lead":0, "duration":duration * 30., "speaker":block.speaker, "action":_main
	}
	_costumes.update(_cast, {"actors":block.tracks.keys()}, cut, now)
	hand.sample(beat, public_frame, local, now)
	return poses


func lights(camera: Camera3D, block: Blocking, powered: bool, close: bool) -> void:
	if not close or block.room in ["G", "Y"]:
		_eyes.conceal()
		return
	var actors := ["detective"]
	for role in [block.speaker, block.partner]:
		if role != "" and role not in actors and block.live(role):
			actors.append(role)
	_eyes.update(camera, {"place":"hall", "actors":actors}, _cast, {"powered":powered})


# Transform only the local rig. The next call to the ordinary driver restores
# its standing or prone pose from the original bind coordinates.
func _seated() -> void:
	var driver = _cast.drivers.host
	var sk: Skeleton3D = driver._sk
	driver._standing()
	sk.set_bone_pose_position(driver._pelvis, Vector3(.0, .591, .251))
	sk.set_bone_pose_rotation(driver._pelvis, Quaternion.IDENTITY)
	sk.set_bone_pose_rotation(driver._chest, Quaternion.from_euler(Vector3(.932, .071, .045)))
	sk.set_bone_pose_rotation(driver._head, Quaternion.from_euler(Vector3(.498, -.379, -.092)))
	for side in ["R", "L"]:
		var s := 1. if side == "L" else -1.
		sk.set_bone_pose_rotation(sk.find_bone("Thigh" + side), Quaternion.from_euler(Vector3(-1.362, s * .061, s * .022)))
		sk.set_bone_pose_rotation(sk.find_bone("Knee" + side), Quaternion(Vector3.RIGHT, 1.252))
		sk.set_bone_pose_rotation(sk.find_bone("Shoe" + side), Quaternion(Vector3.RIGHT, .105))
		sk.set_bone_pose_rotation(sk.find_bone("Hem" + side), Quaternion.IDENTITY)
	var upper := sk.find_bone("ArmL")
	var lower := sk.find_bone("ElbowL")
	sk.set_bone_pose_rotation(upper, Quaternion.from_euler(Vector3(-2.662, -.271, .077)))
	var parent := sk.get_bone_global_pose(upper).basis.get_rotation_quaternion()
	var axis := Vector3(-1., -.012, -.127).normalized()
	var cuff := Quaternion(axis, -.91) * Quaternion(Vector3.DOWN, axis)
	sk.set_bone_pose_rotation(lower, parent.inverse() * cuff)
	sk.set_bone_pose_rotation(sk.find_bone("ArmR"), Quaternion.from_euler(Vector3(-.671, .0, -.166)))
	sk.set_bone_pose_rotation(sk.find_bone("ElbowR"), Quaternion(Vector3.RIGHT, -.54))
	_cast.silhouettes.host.place(false, false)
