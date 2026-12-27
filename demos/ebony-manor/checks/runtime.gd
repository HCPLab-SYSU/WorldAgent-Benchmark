extends "capture.gd"
var instance
var output: String = OS.get_environment("EBONY_WORK")
var start: int


func take(id: String, wait := 6):
	await advance(wait)
	var size := "simulation"
	if not logic_only:
		var im := photo()
		size = str(im.get_size())
		if im.save_png(output.path_join(id + ".png")) != OK:
			push_error("无法保存截图 " + id)
	var story: bool = instance.screen == "story"
	print(
		id,
		" ",
		size,
		" ",
		Time.get_ticks_msec() - start,
		" ms  ",
		instance.screen,
		" ",
		instance.feature.scene.place if story else instance.rig.room,
		" ",
		instance.feature.seconds if story else instance.reel.position
	)


func run():
	start = Time.get_ticks_msec()
	instance = load("res://main/game.tscn").instantiate()
	root.add_child(instance)
	while instance.screen == "loading":
		await process_frame
	var list = JSON.parse_string(FileAccess.get_file_as_string(output + "/runtime.json"))
	for s in list:
		for cmd: String in s[1]:
			if cmd.begins_with("hour="):
				instance.seek(cmd.split("=")[1].to_float() * 3600.)
			elif cmd == "arrive":
				var target: String = instance.practice.approach
				var ticks = 0
				while not instance.practice.current and ticks < 480:
					await advance(1)
					ticks += 1
				if not instance.practice.current or (target and target != instance.practice.current):
					push_error("未能走到指定目标 " + target)
					instance.finish()
					await drain_audio()
					return
				print("Stopped at ", instance.practice.current, " after ", ticks)
			elif cmd.begins_with("wait="):
				await advance(int(cmd.split("=")[1]))
			elif cmd.begins_with("cursor="):
				var xy = cmd.split("=")[1].split(",")
				var hover := InputEventMouseMotion.new()
				hover.position = Vector2(xy[0].to_float(), xy[1].to_float())
				root.push_input(hover, true)
			elif cmd.begins_with("eye="):
				var coords = cmd.split("=")[1].split(",")
				instance.rig._eye = Vector3(float(coords[0]), float(coords[1]), float(coords[2]))
				instance.rig.yaw = deg_to_rad(float(coords[3]))
				instance.rig.tilt = deg_to_rad(float(coords[4]))
				instance.rig._fly()
			elif cmd.begins_with("move="):
				var args = cmd.split("=")[1].split(",")
				instance.practice.go(Vector2(float(args[0]), float(args[1])))
			elif cmd.begins_with("pan="):
				var a = cmd.split("=")[1].split(",")
				instance.rig.rotate(Vector2(float(a[0]), float(a[1])))
			else:
				instance.act(cmd)
		if s[0] != "":
			await take(s[0], s[2] if s.size() > 2 else 16)
	await advance(2)
	print("EBONY_RUNTIME ", "simulation" if logic_only else "window", " steps=", list.size())
	instance.finish()
	await drain_audio()
