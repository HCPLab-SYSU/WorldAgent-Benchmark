extends SceneTree
## 使用独立 APPDATA、LOCALAPPDATA，Godot --headless --audio-driver Dummy --path game --script <本文件绝对路径>
const Testimony = preload("res://cinema/blocking/testimony.gd")
const Acting = preload("res://cinema/performance.gd")
const Cast = preload("res://actors/cast.gd")
const Business = preload("res://cinema/blocking/business.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
const Lunge = preload("res://cinema/blocking/lunge.gd")
const Sets = preload("res://cinema/sets.gd")
var cast := Cast.new()
var acting := Acting.new(cast)
var story: Dictionary
var issues := {}
var count := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, what: String, where) -> void:
	if not ok and not issues.has(what):
		issues[what] = where


func _sample(index: int, f: int, id: String) -> Array:
	var cut: Dictionary = story.cuts[index]
	var scene: Dictionary = story.scenes[cut.scene]
	var t := f / 30.
	var duration: float = cut.duration / 30.
	var setup: Dictionary = Sets.SETS[scene.place]
	var nodes := []
	var motion := []
	for j in scene.actors.size():
		var actor: Node3D = cast.nodes[scene.actors[j]]
		actor.visible = cut.start + f >= scene.get("arrivals", {}).get(actor.name, 0.)
		nodes.append(actor)
		motion.append(Business.travel(setup, cut, index, actor, j, t, duration))
	var i: int = scene.actors.find(id)
	var previous := index - 1
	while story.cuts[previous].speaker == "":
		previous -= 1
	var last: Dictionary = story.cuts[previous] if story.cuts[previous].scene == cut.scene else {}
	var target := Marks.face(scene, setup, cut, last, nodes, i, motion[i], t)
	target = Business.face(nodes[i], motion[i], target, last.is_empty())
	var talk := int(f - cut.lead)
	var speaking := i == maxi(0, scene.actors.find(cut.speaker))
	var lips := 0.
	if speaking and talk >= 0 and talk < cut.mouth.length():
		lips = (cut.mouth.unicode_at(talk) - 48) / 9.
	var mood: String = cut.mood if speaking else "think"
	if not speaking and (cut.peer == id or (cut.peer == "" and i == 1)):
		if cut.mood in ["sharp", "shock"]:
			mood = "afraid"
		elif cut.mood in ["sad", "afraid"]:
			mood = "low"
		elif cut.mood == "warm":
			mood = "warm"
	elif not speaking and cut.mood not in ["shock", "sharp", "firm"]:
		mood = "calm"
	var cue := {
		"seconds": (cut.start + f) / 30., "local": talk / 30., "duration": duration - cut.lead / 30.,
		"status": "active", "action": cut.action if speaking else "listen", "mood": mood,
		"speech": cut.length / 30. if speaking else 0., "mouth": lips, "target":target,
		"walk":motion[i].walk, "distance":motion[i].distance, "turn":motion[i].turn
	}
	acting.apply(id, cue)
	var body = cast.drivers[id]
	if motion[i].has("steps"):
		Lunge.plant(body, motion[i])
	var sk: Skeleton3D = body._sk
	var mouth = acting._mouths[id]
	var before := []
	for bone in sk.get_bone_count():
		before.append(sk.get_bone_pose(bone))
	var jaw: float = mouth._part.get_blend_shape_value(mouth._start)
	var rounding: float = mouth._part.get_blend_shape_value(mouth._start + 1)
	var at := [id, index, f]
	var head := sk.get_bone_global_pose(body._head)
	var chest := sk.get_bone_global_pose(body._chest)
	var clasp := sk.get_bone_global_rest(body._chest).affine_inverse() * Vector3(0., 1.092, .22)
	Testimony.apply(cast, acting, id, cue, cut, index, t, duration)
	var neck := sk.get_bone_global_pose(body._head)
	var shoulder := sk.get_bone_global_pose(body._chest)
	var eyes = cast.attention[id]
	for bone in sk.get_bone_count():
		if bone != body._head and not (id == "doctor" and bone == body._chest):
			_check(before[bone] == sk.get_bone_pose(bone), "基础骨骼被改动", at + [bone])
	_check(jaw == mouth._part.get_blend_shape_value(mouth._start)
		and rounding == mouth._part.get_blend_shape_value(mouth._start + 1), "覆盖口型", at)
	if cue.walk > 0.:
		_check(head == neck and chest == shoulder, "行走时改姿", at)
	var gaze: Vector2 = eyes.gaze
	var shut: float = eyes.closure
	if id == "doctor":
		if index == 311 and f == 29:
			_check(cast.faces.doctor._mix[0] > .9 and gaze.y < -.28, "停顿时没有闭眼", at)
		elif index == 311 and f == 48:
			_check(cast.faces.doctor._mix[0] < .2 and gaze.y < -.28, "抬头前没有睁眼", at)
		elif index == 309 and f == 95:
			_check(gaze.y < -.26 and gaze.x < -.1, "交代稿件时没有垂眼", at)
		elif index == 316 and f == 108:
			_check(gaze.x < -.17 and gaze.y < -.085, "说完病房后没有转开目光", at)
	Testimony.apply(cast, acting, id, cue, cut, index, t, duration)
	_check(neck == sk.get_bone_global_pose(body._head) and shoulder == sk.get_bone_global_pose(body._chest)
		and eyes.gaze == gaze and eyes.closure == shut, "重复叠加", at)
	count += 1
	var delta := (neck.basis * head.basis.inverse()).get_euler()
	return [neck, shoulder, gaze, shut, delta, shoulder * clasp - chest * clasp, jaw, rounding]


func _run() -> void:
	root.add_child(cast)
	story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	for id in ["doctor", "old_lady"]:
		cast.add_actor(id)
	for id in ["detective", "pianist", "nurse"]:
		var stand_in := Node3D.new()
		stand_in.name = id
		cast.nodes[id] = stand_in
		cast.add_child(stand_in)
	for id in ["old_lady", "doctor"]:
		var jumps := {}
		for section in [range(113, 125), range(305, 317)]:
			if id == "doctor" and section[0] == 113:
				continue
			var previous := []
			for index in section:
				var head := 0.
				var hand := 0.
				var length := int(story.cuts[index].duration)
				for f in length:
					var pose := _sample(index, f, id)
					if not previous.is_empty():
						_check(pose[4].distance_to(previous[4]) < .046, "头部接缝", [id, index, f, previous[4], pose[4]])
						_check(pose[5].distance_to(previous[5]) < .011, "手势接缝", [id, index, f])
					previous = pose
					head = maxf(head, pose[4].length())
					hand = maxf(hand, pose[5].length())
					if f == floori(length * .5):
						jumps[index] = pose
				if id == "doctor" and index in [306, 309, 311, 314, 316]:
					_check(hand > .038 and hand < .07, "交握手势幅度", [index, hand])
				if id == "old_lady" and index in [113, 123, 124, 305, 308, 313]:
					_check(head > .23 and head < .41 and hand == 0., "玛莎低头幅度或支杖不稳", [index, head, hand])
				if id == "old_lady" and index == 124:
					_check(_sample(index, 16, id)[4].x > .26 and _sample(index, 67, id)[4].length() < .01,
						"见证人停顿与抬头", index)
		acting.reset()
		var keys := jumps.keys()
		keys.reverse()
		for index in keys:
			var repeat_pose := _sample(index, int(story.cuts[index].duration / 2.), id)
			_check(repeat_pose == jumps[index], "倒序跳转", [id, index])
	acting.reset()
	for id in ["doctor", "old_lady"]:
		var mouth = acting._mouths[id]
		_check(mouth._part.mesh == mouth._original and cast.attention[id].gaze == Vector2.ZERO, "退出复位", id)
	print("餐厅证词 ", count, " 次采样 ", issues)
	quit(0 if issues.is_empty() else 1)
