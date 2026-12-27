extends SceneTree
## Godot --headless --path game --script ../checks/cinema/evidence/check.gd
const Evidence = preload("res://cinema/evidence.gd")
const IDS := ["disc","scratch","tea","packet","menu","book","draft","weight","case"]
var failures := 0


func _initialize():
	call_deferred("_run")


func _check(ok: bool, message: String):
	if not ok:
		failures += 1
		push_error(message)


func _run():
	var camera := Camera3D.new()
	root.add_child(camera)
	camera.environment = Environment.new()
	camera.attributes = CameraAttributesPractical.new()
	camera.set_orthogonal(8.5,.625,170.)
	camera.position = Vector3(1.5,3.,5.6)
	camera.look_at(Vector3.ZERO)
	var original := camera.transform
	var atmosphere := camera.environment
	var glass := camera.attributes
	var rig := {"lens":camera}
	var evidence := Evidence.new()
	root.add_child(evidence)
	var snapshots := {}
	for pass_index in 2:
		var ids := IDS.duplicate()
		if pass_index:
			ids.reverse()
		for id in ids:
			var times := [0.,.33,.53,.614,1.]
			if pass_index:
				times.reverse()
			for u in times:
				evidence.show_insert(id,u,102.72+u*7.4,rig)
				var label := "%s / %.3f" % [id,u]
				var tag: String = "disc" if id == "scratch" else id
				for key in evidence._set:
					_check(evidence._set[key].is_visible_in_tree() == (key == tag),label+" 陈设切换错误")
				_check(camera.projection == Camera3D.PROJECTION_PERSPECTIVE,label+" 非透视镜头")
				_check(camera.environment == evidence._world and camera.attributes == evidence._glass,label+" 环境错误")
				var aim: Vector3 = evidence.to_global(Evidence.MARKS[id][0].lerp(Evidence.MARKS[id][1], smoothstep(0.,1.,u)))
				_check(camera.global_position.distance_to(aim) < 8.,label+" 距离错误")
				_check(camera.global_position.y > aim.y and aim.distance_to(Vector3.ZERO)>80.,label+" 未隔离布景")
				_check(-camera.global_basis.z.dot(camera.global_position.direction_to(aim)) > .9999,label+" 画心偏移")
				_framing(evidence,camera,id,label)
				var state := [camera.transform,camera.fov,evidence._glass.dof_blur_near_distance]
				if tag == "disc":
					state.append_array([evidence._props.arm.transform,evidence._props.platter.transform])
					_check(evidence._props.scratch.is_visible_in_tree() == (id=="scratch"),label+" 划痕状态错误")
				if pass_index:
					_check(state == snapshots[label],label+" 倒放结果不同")
				else:
					snapshots[label] = state
			_check(snapshots["%s / 0.000" % id][0] != snapshots["%s / 1.000" % id][0],id+" 机位未移动")
		evidence.conceal()
		_check(not evidence.visible and camera.transform == original,"未收起特写")
		_check(camera.attributes == glass and camera.environment == atmosphere,"相机资源未恢复")
		_check(camera.projection == Camera3D.PROJECTION_ORTHOGONAL and camera.near == .625 and camera.far == 170.,"投影未恢复")
	_check(snapshots["scratch / 0.614"][3] != snapshots["scratch / 0.530"][3],"未跳针")
	_check(snapshots["disc / 0.330"][4] != snapshots["disc / 0.530"][4],"唱盘未旋转")
	_geometry(evidence,rig)
	evidence.show_insert("menu",.54,1715.,rig)
	_check(evidence.get_node("menu/Dinner/Whale").is_visible_in_tree(),"纸鲸鱼丢失")
	evidence.show_insert("unknown",0.,0.,rig)
	_check(not evidence.visible and camera.transform == original,"无效镜头泄漏")
	evidence.show_insert("book",.5,100.,rig)
	evidence.free()
	_check(camera.transform == original and camera.environment == atmosphere,"销毁时未归还镜头")
	camera.free()
	print("EVIDENCE samples=",snapshots.size()*2," ids=",IDS.size()," failures=",failures)
	quit(1 if failures else 0)


func _film_point(camera: Camera3D, world: Vector3) -> Vector2:
	var frame := camera.get_viewport().get_visible_rect().size
	var width := minf(frame.x,frame.y*Evidence.ASPECT)
	var image := (camera.unproject_position(world)-frame*.5)/Vector2(width,width/Evidence.ASPECT)
	return image+Vector2(.5,.5)


func _framing(node, camera: Camera3D, id: String, label: String):
	var legible := {
		"packet":["XIII"],"book":["Winter Garden","Cole"],"draft":["Winter Garden","Vera"],"menu":["Dinner Menu"]
	}
	if id in legible:
		var texts: Array = legible[id].duplicate()
		for title in node.get_node(id).find_children("*","Label3D",true,false):
			if texts.has(title.text):
				var p := _film_point(camera,title.global_position)
				_check(p.x>.2 and p.x<.8 and p.y>.1 and p.y<.78,label+" 署名或标题出框")
				_check(title.font.has_char(title.text.unicode_at(0)),label+" 缺字 "+title.text)
				texts.erase(title.text)
		_check(texts.is_empty(),label+" 缺少标题或署名")
	if id == "menu":
		var whale: Node3D = node.get_node("menu/Dinner/Whale")
		var fin: Node3D = whale.get_node("Fold")
		_check(fin.get_child_count() == 1,label+" 鳍面缺失")
		for pt in [Vector3(-.859,.018,.021),Vector3(.975,.018,-.463),Vector3(-.604,.021,.031)]:
			var p := _film_point(camera,whale.to_global(pt))
			_check(p.x>.2 and p.x<.8 and p.y>.2 and p.y<.8,label+" 眼或尾鳍超出安全范围")
	if id == "scratch":
		var tip := _film_point(camera,node.to_global(Evidence.Objects.NEEDLE))
		_check(tip.x>.2 and tip.x<.8 and tip.y>.2 and tip.y<.8,label+" 针尖出框")


func _geometry(evidence, rig):
	var handles: Array = evidence.get_node("tea").find_children("Handle","Node3D",true,false)
	_check(handles.size()==2,"必须有两个杯把")
	var margin := 1.
	for handle in handles:
		for item in handle.get_children():
			var verts: PackedVector3Array = item.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
			for p in verts:
				# 逐个顶点和杯内壁的旋转剖面对照。
				var inner := lerpf(.269,.39,inverse_lerp(.207,.324,p.y))
				if p.y > .324:
					inner = lerpf(.39,.428,inverse_lerp(.324,.53,p.y))
				if p.y > .53:
					inner = lerpf(.428,.44,inverse_lerp(.53,.655,p.y))
				if p.y > .655:
					inner = lerpf(.44,.465,inverse_lerp(.655,.729,p.y))
				margin = minf(margin,Vector2(p.x,p.z).length()-inner)
	_check(margin > .001,"杯把穿入内壁")
	evidence.show_insert("scratch",.53,15.,rig)
	var stylus: MeshInstance3D = evidence.get_node("disc/Pivot/Stylus")
	var tip := stylus.to_global(Vector3.DOWN*stylus.mesh.height*.5)
	var contact: Vector3 = evidence.to_global(Evidence.Objects.NEEDLE)
	_check(tip.distance_to(contact)<.0001,"针尖未接触盘面")
	evidence.show_insert("scratch",.608,15.1,rig)
	var lift := stylus.to_global(Vector3.DOWN*stylus.mesh.height*.5).y-contact.y
	_check(lift>.02 and lift<.045,"跳针高度不符")
	print("EVIDENCE cup wall clearance %.3f mm, needle lift %.2f mm" % [margin*100.,lift*100.])
