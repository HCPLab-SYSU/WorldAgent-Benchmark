extends SceneTree
## 独立 APPDATA 下使用 --headless --audio-driver Dummy --path game --script <检查脚本绝对路径>。
const Spill = preload("res://cinema/episodes/spill.gd")
const Table = preload("res://cinema/evidence.gd")
var table := Table.new()
var camera := Camera3D.new()
var cast := Node3D.new()
var shot := Spill.new(table)
var failures := 0


func _initialize():
	call_deferred("_run")


func check(ok: bool, why: String):
	if not ok:
		if failures < 12:
			printerr(why)
		failures += 1


func _sample(t: float) -> Array:
	check(shot.compose({"lens":camera},cast,null,{},{"start":300},36,10.+t),"未接管晚宴")
	check(not cast.visible and shot.visible and not table._set.draft.visible,"与人物或证物重叠")
	var point := Spill._lip(t)
	var projected := camera.unproject_position(shot.to_global(point))
	var size := camera.get_viewport().get_visible_rect().size
	var uv := (projected-size*.5) / size.x
	check(absf(uv.x)<.485 and absf(uv.y)<.228,"杯口出遮幅 %.3f %s" % [t,uv])
	var glass := shot._cup
	var h := glass.position.y - Spill.Crystal.support(Spill._tilt(t))
	check(h > -.00001 and (t<1.16 or h<.00001),"杯脚穿桌或悬空")
	var red := shot._crystal._wine
	if t < 1.51:
		check(red.visible and red.mesh.get_surface_count() == 1,"杯中缺酒")
	if t > 1.81:
		check(not red.visible and shot._place._shirt.get_shader_parameter("soak") > .72,"红酒没有落在白袖口上")
	return [glass.transform,shot._crystal._body.transform,shot._grip._wrist.transform,
		shot._place._fenn.transform,camera.transform,shot._place._runner.get_shader_parameter("soak"),
		red.visible,shot._pour._jet.visible,shot._pour._beads[8].visible]


func _run():
	for node in [table,camera,cast,shot]:
		root.add_child(node)
	var original := camera.transform
	check(not Spill.active(35,1.) and not Spill.active(37,0.),"侵入邻镜")
	var poses := []
	for i in 126:
		poses.append(_sample(i/30.))
	var touch := Vector3(.428,1.22,0.)
	for t in [1.51,1.53,1.56,1.6]:
		_sample(t)
		var point: Vector3 = shot._cup.transform * touch
		check(absf(point.y)<.00001 if t==1.53 else point.y>.003,"杯肚触桌时刻错误")
		if t >= 1.53:
			var wet := false
			var sleeve := shot._place._fenn.get_node("ShirtCuff") as Node3D
			for vertex in shot._pour._ribbon:
				var p := sleeve.to_local(shot.to_global(vertex))
				if p.y > .01 and p.y < .329 and absf(p.z+.085)<.173:
					wet = wet or Vector2(p.x,p.z).length() < .349
			check(wet,"飞溅前缘没有触及白袖口")
	check(Spill._travel(2.15)>.27 and Spill._travel(3.32)>Spill._travel(3.92),"没有回滚")
	check(poses[118][0].is_equal_approx(poses[125][0]),"最后没有停定")
	for i in [125,81,48,46,44,35,14,0]:
		check(poses[i] == _sample(i/30.),"倒带不一致 %d" % i)
	check(not shot.compose({"lens":camera},cast,null,{},{"start":426},37,14.2),"没有归还镜头")
	check(not shot.visible and not table.visible and camera.transform == original,"未还原摄影台")
	print("Spill 126 frames, impact, rewind, conceal: ",failures," failures")
	quit(1 if failures else 0)
