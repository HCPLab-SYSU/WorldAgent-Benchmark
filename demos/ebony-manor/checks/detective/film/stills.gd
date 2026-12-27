extends SceneTree
## Render selected public beats on the native stage. This test has no engine
## connection, save writes, profile outside its scratch folder, or answer keys.
const WindowCheck = preload("../../cinema/window.gd")
const Session = preload("res://detective/session.gd")
const Faces = preload("res://detective/film/faces.gd")
var app
var session
var output := OS.get_environment("EBONY_WORK")
var failed := false


func _initialize():
	call_deferred("_run")


func _run():
	if not output.is_absolute_path() or not await WindowCheck.prepare(self):
		quit(2)
		return
	var source := OS.get_environment("EBONY_CAPTION_CORPUS")
	var pages: Array = JSON.parse_string(FileAccess.get_file_as_string(source))
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	app.set_process(false)
	app.menu()
	app.unfocused = false
	app.sound.set_muted(true)
	app.panel.hide()
	app.cast.show()
	session = Session.new()
	app.add_child(session)
	session.setup(app)
	session.page = "film"
	session.layer.show()
	session.director.set_ui_mode("film")
	var total := 0
	for sample in pages:
		if not await _arrange(sample):
			failed = true
			break
		total += 1
	session.soundscape.leave()
	session.director.leave()
	app.queue_free()
	for _i in 4:
		await process_frame
		OS.delay_msec(40)
	if not failed and total > 0:
		print("STILLS passed samples=", total)
		quit(0)
	else:
		quit(1)


func _arrange(sample: Dictionary) -> bool:
	var d = session
	var index := int(sample.index)
	var f: Dictionary = sample.frame
	var beats: Array = f.chronicle.beats
	if index < 0 or index >= beats.size() or not str(sample.slug).is_valid_filename():
		return false
	d.frame = f
	if not d.director.active:
		d.director.enter(f)
		d.soundscape.enter(f)
	else:
		d.director.update_frame(f)
		d.soundscape.update_frame(f)
	d.arg = {"index":index, "lines":beats}
	d.surface = Control.new()
	d.layer.add_child(d.surface)
	d.ui.full(d.surface)
	# Allow the previous camera mark and the approach gait to settle.
	if index > 0:
		var prior: Dictionary = beats[index - 1].duplicate(true)
		prior.participants = Faces.cast_for(beats, f.actors)
		prior.duration = maxf(3., 1. + float(prior.text.length()) / 4.6)
		d.director.play_beat(prior)
		for _i in 33:
			d.director.tick(.05)
	d.film.build(d, d.surface)
	for _i in roundi(sample.age * 30.):
		d.director.tick(1./30.)
		d.soundscape.tick(1./30.)
		d.film.tick(d, 1./30.)
	var caption = d.film._print
	var ok := "".join(caption.rows).replace(" ", "") == str(beats[index].text).replace(" ", "")
	print("SAMPLE ", sample.slug, " room=", f.room, " speaker=", beats[index].speaker,
		" view=", caption.mode, " camera=", d.director.camera.name)
	if DisplayServer.get_name() != "headless":
		for _i in 2:
			await process_frame
		for _i in 3:
			RenderingServer.force_draw(true, 1./30.)
			OS.delay_msec(65)
		var shot := root.get_texture().get_image()
		ok = ok and shot.save_png(output.path_join(sample.slug + ".png")) == OK
	d.film.leave(d)
	d.surface.free()
	return ok
