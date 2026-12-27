extends SceneTree
## Reproduce the stills directly from the eight chapters, without HUD or captions.
const Setup = preload("../window.gd")
const Threads = preload("res://cinema/atlas/threads.gd")
func _initialize():
	call_deferred("_run")

func _run():
	var work = OS.get_environment("EBONY_WORK")
	if not work.is_absolute_path() or not OS.get_user_data_dir().replace("\\","/").begins_with(work+"/") or not await Setup.prepare(self):
		quit(2)
		return
	var app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen == "loading":
		await process_frame
	var f = app.feature
	f.clean = true
	f.silent = true
	app.act("story")
	f.playing = false
	app.panel.hide()
	for ch in Threads.CHAPTERS+[Threads.ADDITIONAL]:
		for row in ch:
			var i = row[0]
			if "--extras" in OS.get_cmdline_user_args() and ch!=Threads.ADDITIONAL:
				continue
			var line = f.data.cuts[i]
			f.seek((line.start + line.duration*.55)/30.)
			for count in 4:
				await process_frame
			await RenderingServer.frame_post_draw
			var photo = root.get_texture().get_image()
			photo.resize(480,270,Image.INTERPOLATE_LANCZOS)
			if photo.save_webp(work.path_join("%03d.webp"%i), true,.88) != OK:
				quit(1)
				return
	print("ATLAS_PLATES PASS")
	app.finish()
