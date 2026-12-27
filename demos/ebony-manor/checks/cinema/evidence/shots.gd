extends SceneTree
## 独立摄影台的实机检查。使用 --disable-render-loop --fixed-fps 30，单帧间隔 400 毫秒。
const Evidence = preload("res://cinema/evidence.gd")


func _initialize():
	call_deferred("_run")


func _run():
	var path := OS.get_environment("EBONY_WORK")
	if path.is_empty():
		push_error("请设置 EBONY_WORK 为临时工作目录")
		quit(1)
		return
	path = path.path_join("evidence-shots")
	if DirAccess.make_dir_recursive_absolute(path) != OK:
		push_error("无法创建截图目录")
		quit(1)
		return
	var camera := Camera3D.new()
	root.add_child(camera)
	camera.current = true
	var rig := {"lens":camera}
	var evidence := Evidence.new()
	root.add_child(evidence)
	var count := 0
	for id in Evidence.MARKS:
		var poses := [.53]
		if id in ["menu","scratch"]:
			poses.append(.88 if id == "menu" else .608)
		for u in poses:
			evidence.show_insert(id,u,10.,rig)
			await process_frame
			await process_frame
			if count == 0:
				RenderingServer.force_draw(true,1./30.)
				OS.delay_msec(400)
			RenderingServer.force_draw(true,1./30.)
			var picture := root.get_texture().get_image()
			var size := picture.get_size()
			var width := mini(size.x,roundi(size.y*Evidence.ASPECT))
			var crop := Vector2i(width,roundi(width/Evidence.ASPECT))
			var frame := picture.get_region(Rect2i((size-crop)/2,crop))
			var filename := "%s-%.3f.png" % [id,u]
			if frame.save_png(path.path_join(filename)) != OK:
				push_error("存储失败 " + filename)
				quit(1)
				return
			count += 1
			OS.delay_msec(400)
	print("EVIDENCE photos=",count," path=",path)
	evidence.free()
	camera.free()
	quit()
