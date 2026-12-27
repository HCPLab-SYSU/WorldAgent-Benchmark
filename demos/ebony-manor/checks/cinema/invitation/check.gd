extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/invitation/check.gd
const Evidence = preload("res://cinema/evidence.gd")
const Invitation = preload("res://cinema/episodes/invitation.gd")
var table := Evidence.new()
var letter := Invitation.new()
var camera := Camera3D.new()
var story = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
var errors := {}
const KEY := 24
const LETTER := 25
const LOCK := 184


func _initialize() -> void:
	call_deferred("_run")


func _uv(point: Vector3) -> Vector2:
	var size := camera.get_viewport().get_visible_rect().size
	var uv := camera.unproject_position(point) / size
	uv.y = (uv.y - .5) * 2.18 * size.y / size.x + .5
	return uv


func _sample(index: int, f: int) -> Array:
	var cut: Dictionary = story.cuts[index]
	var time: float = (cut.start + f) / 30.
	if not letter.compose({"lens":camera}, null, null, story.scenes[cut.scene], cut, index, time, table):
		errors["未接管"] = index
	return [camera.global_transform, camera.fov, camera.attributes.dof_blur_far_distance]


func _run() -> void:
	var view := SubViewport.new()
	view.size = Vector2i(2560,1440)
	root.add_child(view)
	view.add_child(camera)
	view.add_child(table)
	view.add_child(letter)
	camera.set_orthogonal(8.5,.63,172.)
	camera.position = Vector3(.46,3.1,5.36)
	camera.look_at(Vector3.ZERO)
	var original := camera.transform
	var world := camera.environment
	var glass := camera.attributes
	await process_frame
	_sample(KEY,0)
	var ink := letter._post.get_node("Letter/Ink")
	await process_frame
	var words := ""
	var glyphs := PackedVector3Array()
	for c: Label3D in ink.get_children():
		words += (" " if not words.is_empty() else "") + c.text
		for i in c.text.length():
			if not c.font.has_char(c.text.unicode_at(i)):
				errors["缺字"] = c.text
		var box := c.get_aabb()
		for j in 4:
			glyphs.append(c.to_global(box.get_endpoint(j*2)))
	var english = JSON.parse_string(FileAccess.get_file_as_string("res://locale/en/lines/01.json"))
	if words != english["01_012"] or story.cuts[LETTER].text != "罗伊，来听听一个死人的声音。" \
			or story.cuts[KEY].text != "信里就一把小钥匙，还有这么一句话。" \
			or story.cuts[LETTER + 1].text != "今天是妈妈的忌日。整整十年了。":
		errors["钥匙、原信或忌日"] = words
	# 将纸和信封的真实曲面合为遮挡体，不把文字自身算进去。
	var faces := PackedVector3Array()
	for mesh in letter._post.find_children("*","MeshInstance3D",true,false):
		faces.append_array(mesh.global_transform * mesh.mesh.get_faces())
	var surface := TriangleMesh.new()
	surface.create_from_faces(faces)
	var loose := _points(letter._key,false)
	var key := letter._lock.get_node("Cylinder/CabinetKey")
	var fixed := _points(key,true)
	var records := {}
	var min_height := INF
	var last_eye := Vector3.INF
	for index in [KEY,LETTER,LOCK]:
		for f in int(story.cuts[index].duration):
			records[Vector2i(index,f)] = _sample(index,f)
			if not table.visible or not letter.visible or letter._post.visible != (index != LOCK) \
					or letter._lock.visible != (index == LOCK) or table._set.case.visible != (index == LOCK):
				errors["道具重叠"] = index
			if index in [KEY,LETTER]:
				if last_eye.is_finite() and last_eye.distance_to(camera.global_position) > .064:
					errors["读信跳切"] = [index,f]
				last_eye = camera.global_position
			if index == KEY and f < 74:
				_bounds(loose, Rect2(.055,.073,.89,.734), "钥匙")
				for point in glyphs:
					if _uv(point).y > .0:
						errors["过早露字"] = f
			if index == LETTER:
				_bounds(glyphs,Rect2(.057,.106,.886,.565),"信件")
				for c: Label3D in ink.get_children():
					var y := c.global_basis.y * (.5 * c.font_size * c.pixel_size)
					min_height = minf(min_height, camera.unproject_position(c.global_position + y).distance_to(
						camera.unproject_position(c.global_position - y)))
					if surface.intersect_segment(camera.global_position,c.global_position):
						errors["正文遮挡"] = [f,c.text]
			if index == LOCK:
				_bounds(fixed, Rect2(.18,.07,.64,.77),"箱内钥匙")
	if min_height < 76.:
		errors["正文过小"] = min_height
	var order := records.keys()
	order.reverse()
	for item in order:
		if records[item] != _sample(item.x,item.y):
			errors["跳时不一致"] = item
	letter.conceal()
	if table.visible or letter.visible or camera.transform != original or camera.environment != world \
			or camera.attributes != glass or camera.projection != Camera3D.PROJECTION_ORTHOGONAL:
		errors["未还原相机"] = true
	table.show_insert("case",.41,0.,{"lens":camera})
	if not table._set.case.is_visible_in_tree() or letter._lock.is_visible_in_tree():
		errors["锁具沿用到其他箱子镜头"] = true
	table.conceal()
	print("小钥匙与来信双向各 ",records.size()," 帧，正文 ",words," 字体 ",ink.get_child(0).font.get_font_name(),
		" 最小字高 ",snappedf(min_height,.1)," 像素，异常 ",errors)
	quit(int(not errors.is_empty()))


func _points(key: Node3D, fitted: bool) -> PackedVector3Array:
	var points := PackedVector3Array()
	for piece in key.find_children("*","MeshInstance3D",true,false):
		var vertex: PackedVector3Array = piece.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
		for p in piece.global_transform * vertex:
			if fitted:
				var at: Vector3 = key.get_parent().to_local(p)
				if at.y < 0.:
					if Vector2(at.x,at.z).length() > .021 and (absf(at.x) > .0095 or at.z > .089 or at.z < 0.):
						errors["钥匙与锁孔尺寸不符"] = at
					continue
			points.append(p)
	return points


func _bounds(points: PackedVector3Array, safe: Rect2, label: String) -> void:
	for p in points:
		if not safe.has_point(_uv(p)):
			errors[label + "出框"] = _uv(p)
			return
