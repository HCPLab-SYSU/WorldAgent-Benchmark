extends RefCounted
## 全知放映按银幕时间变速，案件时钟只由 Transport 推进。
const Omniscient = preload("res://camera/omniscient.gd")
const REELS = Omniscient.REELS
const SUBJECTS = {
	"face": "detective", "study": "host", "settled": "merchant", "waiting": "merchant",
	"approach": "writer", "attack": "writer", "passage": "writer", "doorway": "writer",
	"death": "merchant", "return": "writer", "escape": "writer", "gate": "writer"
}
var index := 0
var elapsed := 0.
var dissolve := 0.
var caption := ""
var _length := 0.
var _before: Array[float] = []
var _time := 0.


func _init():
	for r in REELS:
		_before.append(_length)
		_length += r[2]


func select(t: float):
	_time = clampf(t, 0., REELS[-1][1] * 3600.)
	index = 0
	for i in REELS.size():
		if _time < REELS[i][0] * 3600.:
			break
		index = i
	var r = REELS[index]
	elapsed = r[2] * clampf(inverse_lerp(r[0], r[1], _time / 3600.), 0., 1.)
	dissolve = 0.
	caption = ""


func screen_time() -> float:
	return _before[index] + elapsed


func duration() -> float:
	return _length


func chapter() -> String:
	return Omniscient.chapter(REELS[index][0])


func focus() -> String:
	if _time >= REELS[-1][1] * 3600.:
		return ""
	var shot: String = REELS[index][3]
	return shot.substr(1) if shot.begins_with("@") else SUBJECTS.get(shot, "")


# 章节转场只用于换场。作家进门和商人倒地之间保持连续，便于逐帧查看。
func _fade(cut: int, distance: float) -> float:
	if cut <= 0 or cut >= REELS.size() or distance >= .4:
		return 0.
	if Omniscient.chapter(REELS[cut][0]) == Omniscient.chapter(REELS[cut - 1][0]):
		return 0.
	return .46 * (1. - smoothstep(0., .32, distance))


func advance(dt: float) -> float:
	if dt == 0.:
		return _time
	elapsed += dt
	while elapsed >= REELS[index][2] and index < REELS.size() - 1:
		elapsed -= REELS[index][2]
		index += 1
	while elapsed < 0. and index > 0:
		index -= 1
		elapsed += REELS[index][2]
	var reel = REELS[index]
	elapsed = clampf(elapsed, 0., reel[2])
	dissolve = maxf(_fade(index, elapsed), _fade(index + 1, reel[2] - elapsed))
	_time = lerpf(reel[0] * 3600., reel[1] * 3600., elapsed / reel[2])
	return _time


func rate() -> float:
	var r = REELS[index]
	return (r[1] - r[0]) * 3600. / r[2]


func _subtitle(reel: Array, time: float) -> String:
	if time >= REELS[-1][1] * 3600.:
		return "作家穿过大门，逃出了庄园。"
	if not reel[4] or elapsed >= reel[2] - .24:
		return ""
	var start := .36
	if reel.size() > 5 and reel[5] > 0.:
		start = maxf(start, (reel[5] - reel[0]) * 3600. / rate())
		if time < reel[5] * 3600.:
			return ""
	var hold := clampf(reel[4].length() * .22 + .9, 3.4, 5.9)
	return reel[4] if elapsed >= start and elapsed < start + hold else ""


func compose(rig, frame: Dictionary):
	var reel = REELS[index]
	var u: float = elapsed / reel[2]
	var q := smoothstep(0., 1., u)
	caption = _subtitle(reel, frame.time)
	var shot: String = reel[3]
	if shot.begins_with("@"):
		var move: Array = reel[6]
		rig.track(shot.substr(1), frame, lerpf(move[0], move[1], q), move[2], lerpf(move[3], move[4], q))
		if move.size() == 7:
			# 随作家沿侧廊倒退拍摄，保留窗、天花与两壁在画面里的透视。
			rig.radius = lerpf(move[5], move[6], q)
			rig.anchor.y = 1.02
		return
	match shot:
		"snow":
			rig.place("estates", Vector3(0, 4.16, 8.4), -33. + 15. * q, 20. - 4. * q, 44., 57. - 14. * q)
		"hall":
			rig.place("hall", Vector3(-.58 + .72 * q, 1.02, -.52), 33. + 10. * q, 31., 6.7 - .85 * q)
		"face":
			rig.place("hall", Vector3(-.29, 1.492, .62), 25. + 17. * q, 6., 23., 3.1 - .43 * q)
		"study":
			# 管家在主人身旁时，向南侧收住摇镜，留出地上躯干的轮廓。
			rig.place("study", Vector3(-14.72, .8, -2.6), 27. + 11. * q, 34., 5.76 - 1.22 * q)
		"kitchen":
			rig.place("kitchen", Vector3(13.55, .949, -1.66 + 1.65 * q), 32. + 11. * q, 31., 6.04 - .64 * q)
		"dinner":
			rig.place("dining", Vector3(14.3, .912, 6.12), 51. - 17. * q, 30.1, 5.16 + .63 * q)
		"doctor":
			rig.place("doctor", Vector3(13.54, .971, 17.47), 30. + 11. * q, 28., 5.24 - .69 * q)
		"engine":
			rig.place("generator", Vector3(-14.93, 1.13, 20.05), 22. + 18. * q, 26.4, 4.21 - .83 * q)
		"court":
			rig.place("courtyard", Vector3(-4., 1.2, -12.77), -122. - 18. * q, 28., 44., 23. - 3.4 * q)
		"salon":
			rig.place("salon", Vector3(-14.72, 4.93, -2.56), 28. + 12. * q, 28.5, 5.44 - .77 * q)
		"wheel", "still":
			# 停电前后用同一飞轮对切，轮轴来自发电机房里的实际网格。
			var pull: float = q if shot == "wheel" else 1. - q
			rig.place("generator", Vector3(-15.45, 1.216, 21.242), 21. - 9. * pull, 15., 2.86 - .65 * pull)
		"blackout":
			rig.place("hall", Vector3(-.78, 1.08, -.48), 39. - 10. * q, 27., 6.03 - .31 * q)
		"desk":
			rig.place("study", Vector3(-13.64 - .61 * q, .88, -1.06), 15. + 12. * q, 39., 5.96 - 1.15 * q)
		"settled":
			rig.place("merchant", Vector3(23.19, 1.04, 32.22), -9. - 19. * q, 22., 4.14 - 1.26 * q)
		"waiting":
			rig.place("merchant", Vector3(23.24, 1.03, 32.25), -39. + 14. * q, 18., 3.7 - .64 * q)
		"approach":
			rig.place("hall", Vector3(.51 - .28 * q, 1., .04), 26. + 8. * q, 31., 5.15 - 1.41 * q)
		"attack":
			# 机位落在两人连线的侧面，避开大厅南边的客人。
			rig.place("hall", Vector3(.094, 1.13, .3), 9. + 10. * q, 11., 33., 3.67 - .28 * q)
		"passage":
			rig.place("kitchen", Vector3(12.1 + 5.2 * q, .97, -.38), 16. + 11. * q, 39., 5.5)
			rig.context = true
		"doorway":
			# 过门时让视线越过南墙前的陈设。倒地触地帧沿用上一镜的收尾机位。
			rig.place("merchant", Vector3(21.75 + .96 * q, .94, 29.54 + 2.47 * q), 22. - 14. * q, 40. - 6. * q, 6.4 - 2.22 * q)
			rig.context = true
		"death":
			rig.place("merchant", Vector3(22.71 + .21 * q, .94 - .19 * q, 32.01 + .09 * q),
				8. + 13. * q, 34. + 8. * q, 4.18 - .53 * q)
		"return":
			rig.place("hall", Vector3(.38 + .45 * q, .98, 2.25 - 2.45 * q), -35. - 8. * q, 31., 5.52 - 1.36 * q)
		"thaw":
			rig.place("estates", Vector3(0, 4.31, 8.2), -31. + 17. * q, 19. - 2. * q, 45., 49. - 6. * q)
		"escape":
			rig.track("writer", frame, -24. + 16. * q, 26. + 6. * q, 4.72 + 1.64 * q)
		"gate":
			# 结局帧继续留在同一处，演员是否离场由记录决定。
			rig.place("gate", Vector3(0., 1.2, 13.37), -13. + 7. * q, 10., 35., 8.4 + 1.2 * q)
