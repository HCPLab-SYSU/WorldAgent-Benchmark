extends SceneTree
## 隔离 APPDATA、LOCALAPPDATA 后用 --headless --audio-driver Dummy --path game --script <本文件绝对路径> 运行。
const Piano = preload("res://cinema/episodes/piano_memory.gd")
const Keys = preload("res://cinema/episodes/keys/keyboard.gd")
var failures := 0
var performance: Piano
var rig
var game
var film
var first_frame: int


func _initialize():
	call_deferred("_run")


func check(condition: bool, reason: String):
	if not condition:
		if failures < 8:
			printerr("FAIL ", reason)
		failures += 1


func _inspect(frame: int) -> Array:
	var seconds := (first_frame + frame) / 30.
	film.seek(seconds)
	var playing: bool = film.picture.episodes.current == "piano"
	check(playing and performance.visible and not performance._keyboard.concert.visible, "双琴或缺琴")
	check(is_zero_approx(performance._keyboard._keys[Keys.SHARP].rotation.x), "科尔不应触动升 C 键")
	var sample := [rig.lens.global_transform, rig.lens.fov, performance._hand.transform]
	var hand := performance._hand
	for i in 4:
		var amount := hand.skin.get_blend_shape_value(i)
		sample.append(amount)
		var tip := hand.tips[i] - Vector3.UP * amount * .026
		var p := hand.transform * tip
		if i == 1:
			check(p.y > Keys.TOP + .003, "第四个音不应落键")
			if frame == 151:
				check(absf(p.x - Keys.C5) < .002 and p.y < Keys.TOP + .005, "食指未停在 C5 上")
			continue
		var slot := Piano.DIGITS.find(i)
		var key := performance._keyboard._keys[slot]
		var key_point := key.transform.affine_inverse() * p
		sample.append(key.transform)
		if key.rotation.x > .0001:
			check(absf(key_point.x - Keys.POSITIONS[slot]) < .002, "手指偏离琴键 %d" % frame)
			check(absf(key_point.y - Keys.TOP) < .0002, "指尖离键或穿键 %d" % frame)
			check(key_point.z > .655 and key_point.z < .761, "碰黑键或悬空")
			check(rig.lens.is_position_in_frustum(hand.to_global(tip)), "琴键出画")
		if frame == Piano.ONSETS[slot]:
			var pixel: Vector2 = rig.lens.unproject_position(hand.to_global(tip))
			var uv: Vector2 = pixel / root.get_visible_rect().size
			check(uv.y > .15 and uv.y < .75 and uv.x > .15 and uv.x < .85, "落点超出画幅")
			check(is_equal_approx(key.rotation.x, Keys.ANGLE), "强拍错位")
			print("触键 ", frame, " 指腹 ", key_point, " 画面 ", uv)
		if frame >= 130:
			check(is_zero_approx(key.rotation.x), "未回弹")
	return sample


func _same(a: Array, b: Array) -> bool:
	# 进出微距特写后相机分解再组合旋转有单精度舍入，手腕、关节和键位则逐值比较。
	return a[0].is_equal_approx(b[0]) and a.slice(1) == b.slice(1)


func _run():
	if DisplayServer.get_name() != "headless" or AudioServer.get_driver_name() != "Dummy":
		quit(2)
		return
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1400:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	film = game.feature
	film.clean = true
	film.silent = true
	first_frame = int(film.data.cuts[319].start)
	var count := int(film.data.cuts[321].start) - first_frame
	check(count >= 196, "科尔弹琴和悬指的镜头被截短")
	check(film.data.cuts[319].duration == Piano.WRITER_FRAMES, "第一句时长与琴键表演不一致")
	film.begin(film.data.cuts[320].start / 30.)
	rig = film.picture.rig
	performance = film.picture.episodes.piano
	var direct := _inspect(int(film.data.cuts[320].start) - first_frame)
	var poses := []
	for f in count:
		poses.append(_inspect(f))
	check(_same(direct, poses[int(film.data.cuts[320].start) - first_frame]), "直接进入第二句时错位")
	for i in [318, 321, 377, 317]:
		var seconds: float = film.data.cuts[i].start / 30.
		film.seek(seconds)
		check(film.picture.episodes.current != "piano", "抢了别的镜头")
		check(not performance.visible and performance._keyboard.concert.visible, "未恢复原琴")
		var frame: int = (i * 59) % count
		check(_same(poses[frame], _inspect(frame)), "跳时姿势不一致")
	for f in range(count - 1, -1, -1):
		check(_same(poses[f], _inspect(f)), "逆放不一致 %d" % f)
	film.leave()
	check(performance._keyboard.concert.visible and not performance.visible, "退场残留")
	print("EBONY_PIANO frames=", poses.size(), " errors=", failures)
	game.queue_free()
	await process_frame
	quit(int(failures != 0))
