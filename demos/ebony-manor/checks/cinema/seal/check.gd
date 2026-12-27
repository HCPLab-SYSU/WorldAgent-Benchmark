extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/seal/check.gd
const Evidence = preload("res://cinema/evidence.gd")
const Reading = preload("res://cinema/episodes/reading.gd")
var table := Evidence.new()
var camera := Camera3D.new()
var rig := {"lens":camera}
var cuts: Array = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json")).cuts
var errors := {}
var samples := {}


func _initialize():
	call_deferred("_run")


func _check(ok: bool, detail: String):
	if not ok:
		errors[detail] = errors.get(detail,0)+1


func _frame(point: Vector3) -> Vector2:
	var size := root.get_visible_rect().size
	var width := minf(size.x,size.y*Evidence.ASPECT)
	return (camera.unproject_position(point)-size*.5)/Vector2(width,width/Evidence.ASPECT)+Vector2(.5,.5)


func _sample(index: int, frame: int):
	var cut: Dictionary = cuts[index]
	table.show_insert("packet",frame/float(cut.duration),(cut.start+frame)/30.,rig,index)
	var stamp := table.get_node("packet/Clock/Stamp")
	var shard := table.get_node("packet/Clock/Shard")
	var wax := table.get_node("packet/Cinders/Remnant")
	var ash := table.get_node("packet/Cinders/Ash")
	var recovered := index == 344
	for node in [stamp,shard]:
		_check(node.is_visible_in_tree() == not recovered,"带编号断蜡串镜")
	for node in [wax,ash]:
		_check(node.is_visible_in_tree() == recovered,"碎蜡或灰烬串镜")
	var visible: Array = []
	for label in table.get_node("packet").find_children("*","Label3D",true,false):
		if label.is_visible_in_tree():
			visible.append(label.text)
			var p := _frame(label.global_position)
			_check(p.x>.3 and p.x<.7 and p.y>.18 and p.y<.68,"编号超出画心")
	_check(visible == ([] if recovered else ["XIII"]),"封套编号错误")
	var subject: Node3D = wax if recovered else stamp
	var a := _frame(subject.to_global(Vector3(-.43,.012,.212) if recovered else Vector3(-.2,.091,-.03)))
	var b := _frame(subject.to_global(Vector3(-.27,.014,-.125) if recovered else Vector3(.2,.091,-.03)))
	for tip in [a,b]:
		_check(tip.x>.12 and tip.x<.88 and tip.y>.1 and tip.y<.87,"残蜡或编号出框")
	if not recovered:
		var top := _frame(stamp.to_global(Vector3(0,.085,.1)))
		var bottom := _frame(shard.to_global(Vector3(0,.085,.1)))
		_check(bottom.y-top.y>.04 and bottom.y<.86,"断面重叠或出框")
	var state := [camera.transform,camera.fov,a,b,visible]
	var key: int = cut.start+frame
	if samples.has(key):
		_check(samples[key] == state,"跳转或倒放后不一致")
	else:
		samples[key] = state


func _run():
	root.add_child(camera)
	root.add_child(table)
	var original := camera.transform
	var inserts := []
	for i in cuts.size():
		if cuts[i].shot == "prop:packet":
			inserts.append(i)
	_check(inserts == [97,344],"特写段号已改变")
	for i in inserts:
		for f in int(cuts[i].duration):
			_sample(i,f)
	table.conceal()
	_check(not table.visible and camera.transform == original,"摄影台或相机未还原")
	inserts.reverse()
	for i in inserts:
		for f in range(int(cuts[i].duration)-1,-1,-1):
			_sample(i,f)
	table.get_node("packet").hide()
	_sample(344,42)
	table.show_insert("menu",.5,0.,rig)
	_check(not table.get_node("packet").is_visible_in_tree(),"封套串进菜单特写")
	_sample(97,28)
	var reading := Reading.new()
	root.add_child(reading)
	reading._build()
	var ref_wax := reading._packet.get_node("Remnant")
	var closeup := table.get_node("packet/Cinders/Remnant")
	_check(not reading._packet.has_node("Seal") and not reading._packet.has_node("Dinner"),"大厅出现完整蜡印或纸片")
	_check(ref_wax.transform == closeup.transform and ref_wax.get_child_count() == closeup.get_child_count(),"宣读时残蜡位置或数量改变")
	for i in ref_wax.get_child_count():
		var a := ref_wax.get_child(i)
		var b := closeup.get_child(i)
		_check(a.transform == b.transform and a.mesh.get_faces() == b.mesh.get_faces(),"宣读时碎蜡形状改变")
	reading.free()
	table.free()
	camera.free()
	print("封套双向各 ",samples.size()," 帧，异常 ",errors)
	quit(0 if errors.is_empty() else 1)
