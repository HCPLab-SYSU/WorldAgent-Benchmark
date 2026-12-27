extends SceneTree
## Godot --headless --audio-driver Dummy --path game --script ../checks/cinema/cup_test/check.gd
const Evidence = preload("res://cinema/evidence.gd")
const Test = preload("res://cinema/evidence/cup_test.gd")
var failures := 0
var table := Evidence.new()
var camera := Camera3D.new()
var rig := {"lens":camera}
var cuts: Array
var samples := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, detail: String):
	if not ok:
		failures += 1
		if failures < 10:
			push_error(detail)


func _point(p: Vector3) -> Vector2:
	var size := root.get_visible_rect().size
	var width := minf(size.x,size.y*Evidence.ASPECT)
	return (camera.unproject_position(p)-size*.5)/Vector2(width,width/Evidence.ASPECT)+Vector2(.5,.5)


func _sample(index: int, local: float) -> Array:
	var cut: Dictionary = cuts[index]
	table.show_insert("tea",local*30./cut.duration,cut.start/30.+local,rig,index)
	var cups = table._props.cups
	var active := index in [52,333]
	_check(cups.chipped.is_visible_in_tree() and not cups.whole.is_visible_in_tree(),"金边杯被替换")
	_check(cups.hands.is_visible_in_tree()==(index in [11,384]),"托盘手串镜")
	_check(cups.spoon.is_visible_in_tree()==(active and local<1.12),"勺子串镜")
	if not active:
		_check(cups.fill.visible==(index == 384 and local > .65),"特写灯提前或残留")
		for liquid in cups.liquids:
			_check(liquid.material_override == cups.still_water,"门里杯响时盘中的茶必须静止")
	var state := [camera.global_transform,cups.spoon.transform,cups.spoon.visible,cups.chipped.visible,
		cups.fill.light_energy,table._glass.dof_blur_near_distance,cups.hands.global_transform,
		cups.hands.visible,cups.liquids[0].global_transform,cups.liquids[1].global_transform]
	for wave in cups.waves:
		state.append_array([wave.get_shader_parameter("age"),wave.get_shader_parameter("strength")])
	samples += 1
	return state


func _strikes(index: int):
	var cups = table._props.cups
	_check(cuts[index].foley=="dull" and cuts[index].sfx=="" and cuts[index].offset==0,"试音声轨或偏移已改变")
	_check(cuts[index].duration == 78,"试音时长已改变")
	for n in 2:
		var t: float = Test.HITS[n]
		_sample(index,t)
		var p: Vector3 = cups.spoon.position
		_check(cups.contacts[n].distance_to(p)<.0001,"勺尖未落在杯沿")
		var center: Vector3 = cups.liquids[n].get_parent().position
		_check(absf(p.y-center.y-.739)<.0001 and absf(Vector2(p.x-center.x,p.z-center.z).length()-.479)<.0001,"落点不在真实口沿")
		var uv := _point(cups.spoon.global_position)
		_check(uv.x>.2 and uv.x<.8 and uv.y>.1 and uv.y<.8,"试音点在安全框外")
		var handle := _point(cups.spoon.get_node("Stem").to_global(Vector3(0,1.119,0)))
		_check(handle.y<0.,"勺柄在画面里悬空")
		_sample(index,roundf(t*30.)/30.)
		_check(cups.spoon.position.distance_to(p)<.012,"30 帧采样丢失碰杯动作")
		_sample(index,t+.055)
		_check(cups.liquids[n].material_override == cups.waves[n],"碰击后没有涟漪")
		_check(cups.spoon.position.y > p.y+.014,"碰击后未离开杯沿")
	_sample(index,.78)
	_check(cups.waves[0].get_shader_parameter("strength")>cups.waves[1].get_shader_parameter("strength"),"第二只茶杯余振应更短")
	_sample(index,1.54)
	_check(not cups.spoon.visible,"收勺后勺子残留")


func _foot(index: int, local: float, reveal: bool):
	_sample(index,local)
	var damaged: Node3D = table._props.cups.chipped
	var full: Node3D = table._props.cups.whole
	var trim: MeshInstance3D = damaged.get_child(1)
	_check(trim.mesh.get_faces().size()<full.get_child(1).mesh.get_faces().size(),"金线未截断")
	var ceramic: MeshInstance3D = damaged.get_child(0)
	var original: MeshInstance3D = full.get_child(0)
	var a: PackedVector3Array = ceramic.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var b: PackedVector3Array = original.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var marked := 0
	var clear := 0
	var max_lift := 0.
	for i in a.size():
		if a[i].distance_to(b[i])<.001:
			continue
		_check(b[i].y<.13,"杯足以外的形状被改变")
		max_lift = maxf(max_lift,a[i].y-b[i].y)
		var point := ceramic.to_global(a[i])
		var uv := _point(point)
		if reveal:
			_check(uv.x>.2 and uv.x<.8 and uv.y>.2 and uv.y<.8,"圈足断面出框")
		marked += 1
		if _clear(point,table.get_node("tea")):
			clear += 1
	_check(max_lift>.062 and marked>12,"缺口太小")
	if not reveal:
		_check(clear==0,"缺口提前入镜")
		return
	_check(clear>=6,"缺口被杯碟遮挡")
	print("CUP ",index," chip points=",marked," unoccluded=",clear," depth_mm=",snappedf(max_lift*100.,.01))


func _held(states: Dictionary):
	var base: Array = states[Vector2i(11,0)]
	for index in [11,384]:
		for n in int(cuts[index].duration):
			var current: Array = states[Vector2i(index,n)]
			if n <= 19 or index == 11:
				_check(current[0]==base[0],"两声杯响时镜头应停在双手")
			for i in [6,8,9]:
				_check(current[i]==base[i],"两手与茶杯须静止")
	_sample(11,0.)
	var hands: Node3D = table._props.cups.hands
	_check(hands.get_child_count()==2,"缺少托盘手")
	for palm in hands.get_children():
		var exposed := 0
		for i in range(2,6):
			var finger: MeshInstance3D = palm.get_child(i)
			var vertices: PackedVector3Array = finger.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
			var point := finger.to_global(vertices[vertices.size()-1])
			var uv := _point(point)
			if Rect2(.1,.1,.8,.8).has_point(uv) and _clear(point,table.get_node("tea")):
				exposed += 1
			_check(is_equal_approx(finger.get_aabb().end.z,0.),"指腹未贴合托盘")
		_check(exposed>=3,"门口特写看不到托盘下的手指")


func _clear(world: Vector3, scene: Node3D) -> bool:
	var end := world.move_toward(camera.global_position,.002)
	for mesh in scene.find_children("*","MeshInstance3D",true,false):
		if not mesh.is_visible_in_tree():
			continue
		var a: Vector3 = mesh.to_local(camera.global_position)
		var b: Vector3 = mesh.to_local(end)
		if mesh.get_aabb().intersects_segment(a,b)==null:
			continue
		var faces: PackedVector3Array = mesh.mesh.get_faces()
		for n in range(0,faces.size(),3):
			if Geometry3D.segment_intersects_triangle(a,b,faces[n],faces[n+1],faces[n+2])!=null:
				return false
	return true


func _run():
	root.add_child(camera)
	root.add_child(table)
	var edit: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	cuts = edit.cuts
	_check(edit.fps==30 and cuts[11].foley=="glass" and cuts[384].foley=="glass","回忆声轨检查")
	var states := {}
	for index in [11,52,333,384]:
		_check(cuts[index].shot=="prop:tea","剪辑表中的茶杯镜号已改变")
		for n in int(cuts[index].duration):
			states[Vector2i(index,n)] = _sample(index,n/30.)
	for index in [52,333]:
		_strikes(index)
	_held(states)
	_foot(11,0.,false)
	_foot(384,.6,false)
	for t in [0.,.48,1.3,2.56]:
		_foot(52,t,false)
	_foot(333,2.4,true)
	_foot(384,2.15,true)
	table.conceal()
	for index in [333,52,11,384]:
		for n in range(int(cuts[index].duration)-1,-1,-1):
			_check(states[Vector2i(index,n)]==_sample(index,n/30.),"倒放结果不同")
	_sample(333,2.4)
	table.show_insert("tea",.2,0.,rig)
	_check(not table._props.cups.spoon.visible and not table._props.cups.chipped.visible,"旧调用方式泄露道具")
	table.free()
	camera.free()
	print("CUP samples=",samples," failures=",failures)
	quit(1 if failures else 0)
