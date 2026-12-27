extends SceneTree
## 用 checks/cinema/runner.ps1 的 Frames 模式采集实际画面，不在玩家桌面切换窗口。
const Lang = preload("res://locale/language.gd")
var app
var out := OS.get_environment("EBONY_WORK")
var total := 0


func _initialize():
	call_deferred("_start")


func _shot(label: String):
	app.panel.queue_redraw()
	await process_frame
	await process_frame
	RenderingServer.force_draw(true, 1. / 30.)
	var frame := root.get_texture().get_image()
	var original := root.content_scale_aspect == Window.CONTENT_SCALE_ASPECT_KEEP
	var correct := frame.get_size() == root.size or (original and absf(Vector2(frame.get_size()).aspect() - 16. / 9.) < .005)
	if original:
		print("FRAME ", root.size, " video ", frame.get_size(), " ui ", root.get_visible_rect().size)
	if not correct or frame.save_png(out.path_join(label + ".png")) != OK:
		push_error(label)
	else:
		total += 1


func _start():
	if not out or not OS.get_environment("EBONY_VIEWPORT") or not await preload("../cinema/window.gd").prepare(self):
		quit(2)
		return
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	app.set_process(false)
	app.flash = 0.
	app.panel.cursor = Vector2.ZERO
	app.act("settings")
	for lang in ["zh", "en"]:
		if Lang.en != (lang == "en"):
			app.act("language")
		for page in 5:
			app.act("options/" + str(page))
			await _shot(lang + str(page))
		app.act("options/0")
		app.act("mode/3")
		await _shot(lang + "-confirm")
		app.act("revert")
	app.act("options/2")
	app.act("text/130")
	app.act("close")
	app.act("story")
	var film = app.feature
	film.playing = false
	for lang in ["zh", "en"]:
		if Lang.en != (lang == "en"):
			app.act("language")
		var found := false
		for cut in film.data.cuts:
			if cut.speaker != "" and not cut.record and not cut.vo and cut.text.length() >= 23:
				film.seek((cut.start + cut.lead + 12.) / film.FPS)
				if film.ui().observation or film.ui().subtitle == "":
					continue
				await _shot(lang + "-dialogue")
				if absf(Vector2(root.size).aspect() - 16. / 9.) > .005:
					app.act("settings")
					app.act("options/3")
					app.act("aspect/1")
					app.act("close")
					await _shot(lang + "-original")
					app.act("settings")
					app.act("aspect/0")
					app.act("close")
				found = true
				break
		if not found:
			push_error("未找到对白")
	print("EBONY_SETTINGS_STILLS ", total)
	app.finish()
