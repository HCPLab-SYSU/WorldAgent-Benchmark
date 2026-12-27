extends SceneTree
## Actual title-first player with --story. Validate the displayed sources
## without forcing _portrait() to fill missing entries in the draw call.
var faults := 0
var high_water := 0
var checks := 0


func _initialize():
	call_deferred("_run")


func expect(ok: bool, why: String):
	if not ok:
		faults += 1
		if faults < 12:
			printerr("FAIL ", why)


func _run():
	var out := OS.get_environment("EBONY_WORK").replace("\\", "/").to_lower()
	if not out.is_absolute_path() or not OS.get_user_data_dir().replace("\\", "/").to_lower().begins_with(out + "/") \
			or AudioServer.get_driver_name() != "Dummy" or DisplayServer.get_name() != "headless" \
			or not "--story" in OS.get_cmdline_user_args():
		quit(2)
		return
	var app = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(app)
	app.set_process(false)
	while app.screen == "loading":
		await process_frame
	var film = app.feature
	var faces = film.titles.dialogue
	if app.screen != "story" or not faces.streaming:
		printerr("No streaming player")
		quit(1)
		return
	var order := range(film.data.cuts.size())
	for direction in 2:
		if direction:
			order.reverse()
		for i in order:
			var cue: Dictionary = film.data.cuts[i]
			film.seek((float(cue.start) + .5) / film.FPS)
			expect(film.index == i, "seek %d" % i)
			var line: Dictionary = film.ui()
			for side in ["left", "right"]:
				var actor: String = line[side]
				if actor.is_empty():
					continue
				var free: bool = line[side + "_free"] and actor in ["butler", "maid"]
				var prefix := "free/" if free else ""
				var key: String = prefix + line[side + "_mood"] + "/" + actor
				if not line[side + "_mood"] or not FileAccess.file_exists("res://cinema/portraits/" + key + ".png"):
					key = prefix + actor
				expect(faces.portraits.has(key), "cut %d missing %s" % [i, key])
				checks += 1
			for j in 6:
				faces.anticipate(film.data.cuts, i)
			high_water = maxi(high_water, faces.portraits.size())
			if i % 12 == 0:
				await process_frame
	expect(high_water <= 12 and checks > 0, "missing dialogue or size budget exceeded")
	film.leave()
	expect(faces.portraits.is_empty(), "portraits retained after exit")
	app.queue_free()
	for i in 12:
		await process_frame
	print("STREAMING sources=", checks, " peak=", high_water, " failures=", faults)
	quit(int(faults != 0))
