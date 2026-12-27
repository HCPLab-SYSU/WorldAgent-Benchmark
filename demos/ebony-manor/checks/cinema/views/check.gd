extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/views/check.gd
## 用实景网格相交检查空镜的九条视线。动画火焰、天空和雪花不参与遮挡。
const Estate = preload("res://manor/estate.gd")
const Rig = preload("res://camera/lens.gd")
const Views = preload("res://cinema/views.gd")
const Daylight = preload("res://cinema/views/daylight.gd")
const Timeline = preload("res://world/timeline.gd")
var timeline := Timeline.new()
var walk := preload("res://explore/promenade.gd").new()
const Supper = preload("res://cinema/blocking/opening/supper.gd")
const Episodes = preload("res://cinema/episodes.gd")
const ScreenClock = preload("res://cinema/episodes/screen_clock.gd")
var screen := ScreenClock.new()
var film: Dictionary
var stage := Estate.new()
var rig
var views := Views.new()
var cache := {}
var shapes := []
var nearest := ""
const SUBJECTS := {
	"clock": "grandfather_clock", "door": "/west/door_", "merchant": "/rear/door_",
	"keys": "/concert", "fire": "/hearth/", "study": "/01-bureau/",
	"kitchen": "/03-range/", "wheel": "/generator/fan_", "still": "/generator/fan_"
}
const RAYS := [
	Vector2.ZERO, Vector2(-.8, -.75), Vector2(.8, -.75), Vector2(-.8, .75), Vector2(.8, .75),
	Vector2(0., .65), Vector2(0., -.65), Vector2(-.44, 0.), Vector2(.44, 0.)
]
var errors := {}
var samples := 0
var closest := INF


func _initialize() -> void:
	call_deferred("_run")


func _scene() -> void:
	shapes.clear()
	for node: MeshInstance3D in stage.find_children("*", "MeshInstance3D", true, false):
		if not node.is_visible_in_tree() or not node.mesh or stage.weather.is_ancestor_of(node):
			continue
		if node.mesh is QuadMesh:
			continue
		if not cache.has(node.mesh):
			cache[node.mesh] = node.mesh.generate_triangle_mesh()
		if cache[node.mesh]:
			shapes.append([node.global_transform * node.mesh.get_aabb(), node.global_transform.affine_inverse(),
				cache[node.mesh], node.global_transform, String(node.get_path()).trim_prefix(String(stage.get_path()))])
	# 无界面渲染器不保留实例矩阵，从同一份建筑清单恢复树列。
	for forest: MultiMeshInstance3D in stage.sections.pine.find_children("*", "MultiMeshInstance3D", true, false):
		if not forest.is_visible_in_tree():
			continue
		var mesh := forest.multimesh.mesh
		if not cache.has(mesh):
			cache[mesh] = mesh.generate_triangle_mesh()
		for i in forest.multimesh.instance_count:
			var tree = stage.record.trees[i]
			var basis := Basis(Vector3.UP, tree[3]).scaled(Vector3.ONE * tree[2])
			var world := forest.global_transform * Transform3D(basis, Vector3(tree[0], 0., tree[1]))
			shapes.append([world * mesh.get_aabb(), world.affine_inverse(), cache[mesh], world, "/pine"])


func _trace(from: Vector3, to: Vector3) -> float:
	var end := to
	nearest = ""
	for shape in shapes:
		if shape[0].intersects_segment(from, end) == null:
			continue
		var hit: Dictionary = shape[2].intersect_segment(shape[1] * from, shape[1] * end)
		if hit:
			end = shape[3] * hit.position
			nearest = shape[4]
	return from.distance_to(end)


func _shot(shot: String, indices: Array, from_cut := false, space: Dictionary = {}) -> void:
	var on_target := 0
	var total := 0
	var recent := []
	for index in indices:
		for step in 11:
			var u := step / 10.
			var inside := true
			var cut: Dictionary = space if index == -1 else film.cuts[index]
			var scene: Dictionary = film.scenes[cut.scene]
			var seconds: float = (cut.start + u * cut.duration) / 30.
			if from_cut and index in [5, 41]:
				if not screen.compose(rig, stage, scene, cut, index, seconds):
					errors[index] = "借火钟面未接管"
					return
			else:
				inside = views.compose(rig, shot, u, index)
			var view: Dictionary = rig.apply()
			view.inside = inside
			var frame := {
				"storm": true, "time": 36000. + step * 135., "poses": {},
				"powered": shot not in ["still", "blackout"]
			}
			if from_cut:
				view.daylight = Daylight.sample(scene, cut, index, seconds)
				frame = timeline.at(cut.get("world_time", scene.time))
				frame.poses = {}
				if shot == "blackout":
					frame.powered = false
			stage.reveal(rig.lens, frame, view)
			if index == -1:
				var path := Views.path_for(shot)
				if rig.room != path[0] or inside != (rig.room not in Views.EXTERIOR):
					errors[shot] = "室内外或房间绑定错误"
				if step in [0, 10] and not rig.lens.global_position.is_equal_approx(path[1 if step == 0 else 2]):
					errors[shot] = ["轨道端点", step, rig.lens.global_position]
			elif from_cut and index == 291 and rig.room != "garden":
				errors[shot] = "暖房全景后未接暖房近景"
			if from_cut and shot == "clock":
				screen.settle(stage, scene, cut, index, seconds)
			if recent != stage.present.keys() or shot in ["clock", "wheel", "engine", "still"]:
				_scene()
				recent = stage.present.keys()
			var eye: Vector3 = rig.lens.global_position
			if shot == "salon_door":
				# 在二层回廊拍会客室门。按实景步行距离场检查净空，不能把机位移进屋内。
				walk.start(stage, eye, "landing")
				var foot := Vector2(eye.x, eye.z)
				if walk.area != "landing" or walk._gallery.sample(foot) < walk.RADIUS or absf(walk.eye.y - eye.y) > .18 or not stage.salon.visible:
					errors[shot] = ["会客室门外机位不可达", eye, walk.eye]
			elif inside and not stage.directory[rig.room].rect.grow(-.185).has_point(Vector2(eye.x, eye.z)):
				errors[shot] = ["机位越界", eye]
			var width: float = rig.radius * tan(deg_to_rad(rig.lens.fov * .5)) * 16. / 9.
			for off in RAYS:
				var point: Vector3 = rig.anchor + (rig.lens.global_basis.x * off.x + rig.lens.global_basis.y * off.y / 2.18) * width
				var length := _trace(eye, point.lerp(eye, -.5))
				if off == Vector2.ZERO:
					total += 1
					if SUBJECTS.has(shot) and nearest.contains(SUBJECTS[shot]):
						on_target += 1
				if length < .43 or (off == Vector2.ZERO and length < rig.radius * .695):
					errors[shot] = ["遮挡", nearest, length, index, step]
				closest = minf(closest, length)
			samples += 1
	# 飞轮有镂空，炉灶上有器皿。中心线偶尔穿过主体空隙，仍需大部分时刻打中主体。
	if SUBJECTS.has(shot) and on_target < .76 * total:
		errors[shot] = ["取景偏离", on_target, total]


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2560, 1440)
	root.add_child(viewport)
	viewport.add_child(stage)
	stage.begin()
	rig = Rig.new(viewport, stage)
	for block in stage.record.assets:
		stage.install(block)
	await process_frame
	film = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	viewport.add_child(screen)
	for shot in Views.Positions.SHOTS:
		_shot(shot, [0, 2, 6, 11, 15])
	# 保留五种视差测试，另按正片段号逐镜检查。发电机和十三席由各自专场接管。
	for i in film.cuts.size():
		var cut: Dictionary = film.cuts[i]
		if not cut.shot.begins_with("view:") or Episodes.part(i) != "":
			continue
		if i in [27, 94, 95, 143, 150, 151, 154, 155]:
			continue
		var shot: String = cut.shot.trim_prefix("view:")
		if Views.path_for(shot).is_empty():
			errors[i] = "未知空镜 " + shot
			continue
		_shot(shot, [i], true)
	# 环境镜头与演出共用真实布景。独立轨道没有原场记号，严禁用 -1 取最后一段。
	var found := {}
	var host := Node3D.new()
	for space in film.spaces:
		var key: String = space.space
		if found.has(key) or Views.path_for(key).is_empty():
			errors[key] = "重复或缺少空镜轨道"
			continue
		found[key] = true
		if key == "seat":
			Supper.dress(host, stage)
		_shot(key, [-1], true, space)
		Supper.reset(host)
	host.free()
	if found.size() != 40:
		errors["独立空镜数量"] = found.size()
	screen.restore()
	print("独立环境镜头 ", found.size(), "，原空镜 ", Views.Positions.SHOTS.size(), " 组，采样 ", samples, " 帧，视线 ", samples * RAYS.size(),
		" 条，最近命中 ", snappedf(closest, .001), " 米，异常 ", errors)
	quit(int(not errors.is_empty()))
