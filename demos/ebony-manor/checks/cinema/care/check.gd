extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/care/check.gd
const Cast = preload("res://actors/cast.gd")
const Photography = preload("res://cinema/photography.gd")
const Care = preload("res://cinema/blocking/care.gd")
const Blackout = preload("res://cinema/episodes/blackout.gd")
var cast := Cast.new()
var photo := Photography.new()
var shot := Blackout.new()
var film: Dictionary
var issues := {}


func _initialize():
	_run.call_deferred()


func _check(ok: bool, reason: String, frame: int):
	if not ok and not issues.has(reason):
		issues[reason] = frame


func _sample(index: int, f: int):
	var cut: Dictionary = film.cuts[index]
	var scene: Dictionary = film.scenes[cut.scene]
	var seconds: float = (cut.start + f) / 30.
	if not shot.compose(photo.rig, cast, photo.acting, scene, cut, index, seconds):
		photo._people(cast, scene, cut, index, seconds, f / 30., cut.duration / 30., f / cut.duration)
	photo.carry.update(cast, scene, cut, seconds)
	photo.rig.apply()


func _run():
	root.content_scale_size = Vector2i(1600, 900)
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	root.add_child(cast)
	root.add_child(shot)
	for id in ["detective", "butler", "maid"]:
		cast.add_actor(id)
	photo.rig = Photography.Operator.new(root, null)
	photo.acting = Photography.Acting.new(cast)
	photo._previous[227] = film.cuts[226]
	photo._previous[228] = film.cuts[227]
	var sk: Skeleton3D = cast.drivers.maid._sk
	var hero: Skeleton3D = cast.gait._sk
	var lens: Camera3D = photo.rig.lens
	var last := Vector3.ZERO
	var nearest := INF
	var farthest := 0.
	var frames := 0
	var snapshot := []
	var elbow := sk.find_bone("ElbowL")
	for index in [225, 226, 227, 228]:
		var length := int(film.cuts[index].duration)
		for f in length:
			_sample(index, f)
			var arm := sk.global_transform * sk.get_bone_global_pose(elbow)
			var palm := arm * Vector3(-.011, -.286, .046)
			var tip := arm * Vector3(-.032, -.383, .054)
			var screen := lens.unproject_position(palm) / root.get_visible_rect().size
			var offset: float = cast.nodes.maid.position.distance_to(cast.nodes.detective.position)
			if frames > 0:
				_check(last.distance_to(palm) < .105, "跨帧手掌跳变", frames)
			if index == 225 and f == length - 1 or index == 226 or index == 227 and f < 38:
				_check(not lens.is_position_behind(palm) and Rect2(.2, .17, .6, .57).has_point(screen),
					"手掌在画心外", frames)
				_check(offset > .85 and offset < 1., "没有靠近", frames)
			if index == 226 or index == 227 and f < 26:
				var eyes := hero.global_transform * hero.get_bone_global_pose(cast.gait._head) * Vector3(0., .149, .116)
				nearest = minf(nearest, tip.distance_to(eyes))
				farthest = maxf(farthest, palm.distance_to(eyes))
				_check(tip.distance_to(eyes) > .065 and palm.distance_to(eyes) < .29, "手与眼镜距离", frames)
			if index == 227 and f >= 18 and f <= 40:
				var forearm := hero.global_transform * hero.get_bone_global_pose(cast.gait._l_forearm)
				var finger := forearm * (Care.FINGER - hero.get_bone_global_rest(cast.gait._l_forearm).origin)
				var axis := forearm.origin.direction_to(finger)
				_check(axis.dot(finger.direction_to(Care.DOOR)) > .995, "手势没指向门", frames)
				_check(lens.is_position_in_frustum(finger), "指门出画", frames)
			if index == 227 and f == 29:
				var face := sk.global_transform * sk.get_bone_global_pose(cast.drivers.maid._head)
				_check(face.basis.z.normalized().dot(face.origin.direction_to(Care.DOOR)) > .76, "没看门", frames)
				_check(palm.y > 1.24, "转头前已收手", frames)
			if index == 227 and f == 17:
				snapshot = [arm, lens.global_transform, lens.fov]
			if index == 227 and f == 44:
				_check(palm.y < .99 and offset < 1., "退步前未收手", frames)
			if index == 228:
				_check(offset > 2.6 and palm.y < 1., "没有退回原位", frames)
			last = palm
			frames += 1
	_sample(227, 17)
	_check(snapshot == [sk.global_transform * sk.get_bone_global_pose(elbow), lens.global_transform, lens.fov],
		"跳时不能复现", 17)
	print("露西收手 %d 帧，指尖最近 %.3f 米，停手期间掌心最远 %.3f 米，异常 " % [
		frames, nearest, farthest], issues)
	photo.carry.reset()
	photo.acting.reset()
	cast.free()
	shot.free()
	quit(int(not issues.is_empty()))
