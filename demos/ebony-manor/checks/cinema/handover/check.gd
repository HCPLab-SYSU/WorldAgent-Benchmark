extends SceneTree
## 用临时 APPDATA 和 LOCALAPPDATA 启动 Godot --headless --audio-driver Dummy --path game --script <本文件绝对路径>
const Pass = preload("res://cinema/episodes/handover.gd")
const SHOTS := [411, 413, 414, 416, 417]
var game
var film
var hand: Pass
var errors := {}
var samples := 0
var max_gap := 0.


func _initialize():
	_run.call_deferred()


func _check(ok: bool, label: String):
	if not ok:
		errors[label] = true


func _grip(sk: Skeleton3D, bone: int, bind: Vector3) -> Vector3:
	var deform := sk.get_bone_global_pose(bone) * sk.get_bone_global_rest(bone).affine_inverse()
	return sk.to_global(deform * bind)


func _sample(index: int, frame: int) -> Array:
	film.seek((film.data.cuts[index].start + frame) / 30.)
	_check(film.index == index and hand.is_visible_in_tree(), "交接段不可见")
	var camera: Camera3D = film.picture.rig.lens
	var page := hand._sheet.global_transform
	var axes := page.basis.orthonormalized()
	var ink := ""
	for text: Label3D in hand._sheet.find_children("*", "Label3D", true, false):
		if text.is_visible_in_tree():
			ink += text.text
	_check(ink == ("Winter GardenByVeraLast line byCole" if index >= 416 else "Winter GardenByVera"), "署名提前或缺失")
	var roy = game.cast.gait
	var pianist = game.cast.drivers.pianist
	var a := _grip(pianist._sk, pianist._forearm[1], hand._costume.grip)
	var b := _grip(roy._sk, roy._l_forearm, Pass.ROY)
	if index == 411 or index == 413 and frame <= 3:
		max_gap = maxf(max_gap, a.distance_to(page.origin + axes * Pass.HEADER))
	if index != 411 or frame >= 123:
		max_gap = maxf(max_gap, b.distance_to(page.origin + axes * Pass.FOOT))
	if index == 413 and frame > 45:
		_check(a.distance_to(page.origin) > .34, "松手")
	var uv := camera.unproject_position(page.origin) / camera.get_viewport().get_visible_rect().size
	_check(Rect2(.19, .3, .62, .46).has_point(uv), "稿纸被裁切")
	_check(axes.y.dot(page.origin.direction_to(camera.global_position)) > .065, "纸面侧翻")
	samples += 1
	return [page, a, b, camera.global_transform, camera.fov]


func _run():
	if DisplayServer.get_name() != "headless" or FileAccess.file_exists("user://screening-v1.cfg"):
		printerr("请在独立空白用户目录内运行。")
		quit(2)
		return
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1000:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	var body: MeshInstance3D = game.cast.nodes.pianist.find_child("Tailoring", true, false)
	var original := body.mesh
	var fabric := body.get_active_material(0)
	var cuff: MeshInstance3D = game.cast.nodes.pianist.find_child("cuffs_l_velvet", true, false)
	var velvet := cuff.mesh
	game.act("story")
	film = game.feature
	hand = film.picture.episodes.handover
	var poses := {}
	for index in SHOTS:
		var previous := []
		for frame in int(film.data.cuts[index].duration):
			var pose := _sample(index, frame)
			if frame == 0:
				poses[index] = pose
			if previous:
				_check(previous[0].origin.distance_to(pose[0].origin) < .046, "纸面跳变")
				_check(previous[1].distance_to(pose[1]) < .056, "艾琳手部跳变")
				_check(previous[2].distance_to(pose[2]) < .09, "罗伊手部跳变")
			if index != 417:
				_check(poses[411][3].is_equal_approx(pose[3]) and poses[411][4] == pose[4], "固定机位漂移")
			previous = pose
		_check(body.mesh != original and body.get_active_material(0) == fabric, "保留衣料")
		_check(body.mesh.get_surface_count() == 2 and body.get_active_material(1) != null, "左袖缺失")
		_check(cuff.mesh != velvet, "袖箍未绑定")
		if index in [411, 414, 417]:
			film.seek(film.data.cuts[index + 1].start / 30.)
			_check(body.mesh == original and cuff.mesh == velvet and not hand.visible, "切出未复原")
			_check(film.picture.inserts.byline.visible == (index != 417), "微距切换")
	for index in [417, 411, 416, 414, 413]:
		_check(_sample(index, 0) == poses[index], "倒放不一致")
	# 先经历片头望门、挡琴的右袖换装，再回到片尾。只看交接首帧会错过下一帧的换装冲突。
	var left_sleeve := body.mesh
	for opening in [0, 8]:
		film.seek((film.data.cuts[opening].start + (104 if opening == 0 else 23)) / 30.)
		_check(not hand.visible and body.mesh != original and body.mesh != left_sleeve, "右袖换装")
		for index in SHOTS:
			for frame in [0, 1, int(film.data.cuts[index].duration) - 1]:
				_sample(index, frame)
				_check(body.mesh == left_sleeve and cuff.mesh != velvet, "片头换装后交稿左袖丢失")
	game.act("menu")
	_check(game.cast.nodes.detective.position == Pass.Sets.SETS.piano.slots[0], "罗伊站位未还原")
	_check(not hand.visible and body.mesh == original and cuff.mesh == velvet, "退出未复原")
	_check(max_gap < .001, "虎口离开纸角")
	print("EBONY_HANDOVER samples=", samples, " max_gap_m=", max_gap, " errors=", errors.keys())
	quit(int(not errors.is_empty()))
