extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/blackout/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Blackout = preload("res://cinema/episodes/blackout.gd")
const Walk = preload("res://explore/promenade.gd")
var cast := Cast.new()
var film: Dictionary
var shot := Blackout.new()
var photo := Photography.new()
var issues := {}
var frames := 0


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String):
	if not ok:
		issues[reason] = true


func _sample(index: int, f: float) -> bool:
	var cut: Dictionary = film.cuts[index]
	var scene: Dictionary = film.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	var ok := shot.compose(photo.rig, cast, photo.acting, scene, cut, index, seconds)
	if index in [226, 387]:
		photo._people(cast, scene, cut, index, seconds, f / 30., cut.duration / 30., f / cut.duration)
	if ok or index == 226:
		photo.carry.update(cast, scene, cut, seconds)
		photo.rig.apply()
	return ok


func _body(id: String) -> Array:
	var sk: Skeleton3D = cast.attention[id]._sk
	var result := [sk.global_transform, cast.attention[id].gaze, cast.attention[id].closure]
	for i in sk.get_bone_count():
		result.append(sk.get_bone_global_pose(i))
	return result


func _frame(id: String, joint: String, offset: Vector3) -> Vector2:
	var sk: Skeleton3D = cast.attention[id]._sk
	var camera: Camera3D = photo.rig.lens
	var point := sk.global_transform * sk.get_bone_global_pose(sk.find_bone(joint)) * offset
	var uv := camera.unproject_position(point) / root.get_visible_rect().size
	_check(not camera.is_position_behind(point) and uv.x > .06 and uv.x < .94 and uv.y > .07 and uv.y < .88, joint + " 出画")
	return uv


func _run():
	root.content_scale_size = Vector2i(1600, 900)
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	root.add_child(shot)
	_check(not shot.visible, "首次进入放映前应隐藏专场")
	for id in ["detective", "butler", "maid", "writer"]:
		cast.add_actor(id)
	photo.acting = Photography.Acting.new(cast)
	photo.rig = Photography.Operator.new(root, null)
	var file := FileAccess.open(Walk.DATA, FileAccess.READ)
	var ground := Walk.Field.new(file)
	file.close()
	var boundary := []
	var start := Vector3.ZERO
	var stop := Vector3.ZERO
	var far := Vector3.ZERO
	var first_gap := 0.
	var top_speed := 0.
	var last := Vector3.ZERO
	for index in [222, 223, 225]:
		var length := int(film.cuts[index].duration)
		var role := "maid" if index == 225 else "detective"
		for f in range(length + 1):
			_check(_sample(index, f) and shot.visible, "未接管")
			frames += 1
			for id in cast.nodes:
				_check(cast.nodes[id].visible == (id == role), "意外入镜 " + id)
			var eye: Vector3 = photo.rig.lens.position
			var actor: Node3D = cast.nodes[role]
			_check(ground.sample(Vector2(eye.x, eye.z)) > .12, "镜头穿过布景")
			_check(ground.sample(Vector2(actor.position.x, actor.position.z)) > .29, "演员穿过布景")
			if index == 222:
				if f == 0:
					start = actor.position
				else:
					top_speed = maxf(top_speed, 30. * actor.position.distance_to(last))
				last = actor.position
				if f < 60:
					_frame(role, "Case", Vector3(0., -.21, 0.))
				if f >= 112:
					_frame(role, "Head", Vector3(0., .149, .116))
				if f == length:
					stop = actor.position
					boundary = [_body(role), photo.rig.lens.transform]
					_check(actor.basis.z.x < -.8, "罗伊未转身")
			elif index == 223 and f == 0:
				_check(boundary == [_body(role), photo.rig.lens.transform], "黑场前跳帧")
			elif index == 225:
				if f == 0:
					far = eye
					first_gap = photo.rig.anchor.distance_to(actor.position + Vector3.UP * 1.4)
					_check(photo.rig.radius < 1.25, "苏醒时已合焦")
				if f > length * .48:
					_frame(role, "Neck", Vector3(0., .14, .088))
				if f == length:
					var gap: float = photo.rig.anchor.distance_to(actor.position + Vector3.UP * 1.4)
					_check(eye.y > far.y + .65 and first_gap > .65 and gap < .25, "未抬眼合焦")
					boundary = _body(role)
	_check(start.distance_to(stop) > 3. and top_speed < 1.5, "提箱步幅")
	_check(not _sample(226, 0.) and boundary == _body("maid"), "露西和 05_020 不衔接")
	_check(not _sample(387, 0.) and stop.is_equal_approx(cast.nodes.detective.position), "与 08_026 地点不符")
	_check(not _sample(224, 0.) and not shot.visible, "抢占箱子特写")
	_check(Blackout.fade(223, 0.) == 0. and Blackout.fade(223, 1.) == 1., "暗场")
	_check(Blackout.fade(225, 0.) == 1. and Blackout.fade(225, 1.) == 0., "睁眼")
	_sample(225, film.cuts[225].duration)
	_check(boundary == _body("maid"), "跳时复现")
	print("大厅遇袭 %d 帧，提箱走过 %.3f 米，最高速度 %.3f 米每秒，异常 " % [
		frames, start.distance_to(stop), top_speed], issues.keys())
	photo.carry.reset()
	photo.acting.reset()
	cast.free()
	shot.free()
	quit(int(not issues.is_empty()))
