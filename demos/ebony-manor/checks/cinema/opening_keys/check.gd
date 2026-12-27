extends SceneTree
## 隔离用户目录，--headless --audio-driver Dummy --path game --script <本文件绝对路径>。
const Piano = preload("res://cinema/episodes/piano_memory.gd")
const Hand = preload("res://cinema/episodes/keys/pianist.gd")
const Keys = preload("res://cinema/episodes/keys/keyboard.gd")
const PRELUDE := {"track":162, "avenue":168, "lantern":108, "chimney":138, "threshold":144, "fanlight":132, "lacquer":108}
const ONSETS := [30, 50, 71, 142, 162, 183]
const HOLD := [11, 12, 15, 10, 12, 17]
var piano: Piano
var film
var cabinet := TriangleMesh.new()
var rig
var errors := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String):
	if not ok:
		if errors < 8:
			printerr("FAIL ", reason)
		errors += 1


func _sample(frame: int) -> Array:
	film.seek((film.data.cuts[0].start + frame) / 30.)
	_check(film.index == 0, "片头段号 %d" % frame)
	var active := piano.visible
	var keys := piano._keyboard
	var hand := piano._pianist
	var glance := frame >= 90 and frame < 136
	_check(active != glance and piano.is_visible_in_tree() == active and keys.concert.visible == glance, "原琴交接 %d" % frame)
	if glance:
		return []
	var pose := [hand.transform, rig.lens.global_transform, rig.lens.fov]
	_check(hand.visible and (not piano._hand or not piano._hand.visible), "演员 %d" % frame)
	for i in 5:
		pose.append(hand.skin.get_blend_shape_value(i))
	_check(is_zero_approx(keys._keys[1].rotation.x), "艾琳不应按 D5")
	if frame == 216:
		var stop := hand.transform * (hand.tips[1] - Vector3.UP * Hand.TRAVEL * hand.skin.get_blend_shape_value(1))
		_check(absf(stop.x - Keys.C5) < .002 and stop.y > Keys.TOP + .003 and stop.y < Keys.TOP + .010, "食指应悬停在 C5 上")
	for n in 3:
		var digit: int = Hand.DIGITS[n]
		var slot: int = Hand.SLOTS[n]
		var key := keys._keys[slot]
		pose.append(key.transform)
		var tip := hand.tips[digit] - Vector3.UP * Hand.TRAVEL * hand.skin.get_blend_shape_value(digit)
		var contact := key.transform.affine_inverse() * (hand.transform * tip)
		var note := n + (3 if frame > 90 else 0)
		var onset: int = ONSETS[note]
		_check((key.rotation.x > .0001) == (frame >= onset - 2 and frame < onset + HOLD[note] + 3), "行程 %d" % frame)
		if key.rotation.x > .0001:
			var eye: Vector3 = piano.to_local(rig.lens.global_position)
			_check(not cabinet.intersect_segment(eye, hand.transform * tip + Vector3.UP * .003), "琴盖遮指 %d" % frame)
			_check(absf(contact.y - Keys.HEIGHTS[slot]) < .0002, "指腹与键面分离 %d" % frame)
			_check(absf(contact.x - Keys.POSITIONS[slot]) < .002, "错键 %d" % frame)
			_check(contact.z < .653 if slot == Keys.SHARP else contact.z > .655 and contact.z < .760, "指腹深度 %d" % frame)
		if frame == onset:
			var uv: Vector2 = rig.lens.unproject_position(hand.to_global(tip)) / root.get_visible_rect().size
			print("落键 ", frame, " 位置 ", contact, " 构图 ", uv)
			_check(Rect2(.12, .12, .76, .76).has_point(uv), "触键出画")
			_check(is_equal_approx(key.rotation.x, Keys.ANGLES[slot]), "强拍 %d" % frame)
	return pose


func _prelude():
	# 按放映时钟逐帧跨过七段空镜，保留累加误差，再与按绝对帧跳转的结果对照。
	for name in PRELUDE:
		for f in PRELUDE[name]:
			_check(film.index == -1 and film.cut.get("space") == name, "空镜 %s 第 %d 帧" % [name, f])
			_check(not piano.visible, "琴键提前出现 %s" % name)
			film.advance(1. / 30.)
	_check(film.index == 0 and film.cut.start == 960, "第 960 帧接琴键")


func _run():
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	var game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1400:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	film = game.feature
	film.clean = true
	film.silent = true
	film.begin(0.)
	rig = film.picture.rig
	piano = film.picture.episodes.piano
	_prelude()
	if not piano._keyboard or film.cut.duration != 240:
		printerr("FAIL 片头八秒琴键未接入")
		quit(1)
		return
	cabinet.create_from_faces(piano._keyboard.get_child(-1).mesh.get_faces())
	for f in 240:
		var glance := f >= 90 and f < 136
		_check(film.index == 0 and piano.visible != glance and piano._keyboard.concert.visible == glance, "连播交接 %d" % f)
		film.advance(1. / 30.)
	_check(film.index == 1, "琴声结束后接门内对白")
	var poses := []
	for f in 240:
		poses.append(_sample(f))
	_sample(50)
	var keys := piano._keyboard
	var start: float = film.data.cuts[319].start
	for n in 3:
		film.seek((start + Piano.ONSETS[n]) / 30.)
		_check(piano._hand.visible and not piano._pianist.visible, "科尔换手")
		_check(is_zero_approx(keys._keys[Keys.SHARP].rotation.x), "跨场黑键未回弹")
		_check(is_equal_approx(keys._keys[n].rotation.x, Keys.ANGLE), "科尔白键 %d" % n)
	film.seek((start + 151.) / 30.)
	for key in keys._keys:
		_check(is_zero_approx(key.rotation.x), "不能补弹末音")
	for f in range(239, -1, -1):
		_check(poses[f] == _sample(f), "倒放 %d" % f)
	film.seek((film.data.cuts[0].start - 1.) / 30.)
	_check(film.index == -1 and film.cut.space == "lacquer" and keys.concert.visible and not piano.visible, "退回琴漆空镜")
	_check(poses[0] == _sample(0), "空镜后复位")
	film.leave()
	_check(keys.concert.visible and not piano.visible, "退出后未归还原琴")
	print("EBONY_OPENING_KEYS frames=240 reverse=240 prelude=960 errors=", errors)
	game.queue_free()
	await process_frame
	quit(int(errors != 0))
