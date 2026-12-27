extends SceneTree
## Use Invoke-EbonyScene in CPU or Frames mode. No manor, cameras or actors
## are installed. A call to project the film from this gallery is an error.
const Setup = preload("../window.gd")
const Lang = preload("res://locale/language.gd")
var out := OS.get_environment("EBONY_WORK")
var gfx := DisplayServer.get_name() != "headless"
var failed := false
var app
var film
var atlas


class Gallery extends Node:
	var panel
	var screen := "gallery"
	var recording = preload("res://world/timeline.gd").new()
	var returned := false

	func close_gallery():
		returned = screen == "menu"


class Canvas extends "res://ui/engraving.gd":
	var player

	func _draw():
		hits.clear()
		w = size.x
		h = size.y
		if player and player.atlas.active:
			player.atlas.draw(self, player)


func _initialize():
	call_deferred("_run")


func check(ok: bool, why: String):
	if not ok:
		push_error(why)
		failed = true


func key(code: int):
	var input := InputEventKey.new()
	input.keycode = code
	input.pressed = true
	atlas.consume(film, input)


func click(id: String):
	for hit in app.panel.hits:
		if hit[1] != "atlas/" + id:
			continue
		var button := InputEventMouseButton.new()
		button.position = hit[0].get_center()
		button.button_index = MOUSE_BUTTON_LEFT
		for down in [true, false]:
			button.pressed = down
			atlas.consume(film, button)
		return
	check(false, "Missing button " + id)


func drag_across_chapter():
	var board = atlas.board
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = board.origin + board.scale * Vector2(102, 428)
	atlas.consume(film, press)
	var move := InputEventMouseMotion.new()
	move.position = press.position + board.scale * Vector2(930, 0)
	move.button_mask = MOUSE_BUTTON_MASK_LEFT
	atlas.consume(film, move)
	press.pressed = false
	press.position = move.position
	atlas.consume(film, press)
	check(board.rec.chapter == 2 and board.paths.current == 2 and atlas.selected == -1, "Drag selected a stale node")
	key(KEY_TAB)
	check(atlas.mode == 1 and board.rec.chapter == 2, "Drag left the world tab on a different chapter")


func frame(label := ""):
	atlas.tick(film,.5)
	app.panel.queue_redraw()
	await process_frame
	await process_frame
	for hit in app.panel.hits:
		check(app.panel.action_at(hit[0].get_center()) == hit[1], "Obscured control " + hit[1])
	if gfx and not label.is_empty():
		RenderingServer.force_draw(true, 1. / 30.)
		check(root.get_texture().get_image().save_png(out.path_join(label + ".png")) == OK, label)


func _run():
	if not out.is_absolute_path() or not OS.get_user_data_dir().replace("\\","/").begins_with(out.replace("\\","/")+"/"):
		quit(2)
		return
	if gfx and (not OS.get_environment("EBONY_VIEWPORT") or not await Setup.prepare(self)):
		quit(2)
		return
	Lang.en = false
	app = Gallery.new()
	root.add_child(app)
	app.panel = Canvas.new()
	app.add_child(app.panel)
	app.panel.configure()
	film = load("res://cinema/player.gd").new()
	film.silent = true
	app.add_child(film)
	app.panel.player = film
	atlas = film.atlas
	film.seconds = 61.
	film.resume_time = 75.
	film.chapters_seen = 1
	var rec = atlas.board.rec
	var paths = atlas.board.paths
	check(not atlas.browse(film, 1, 3), "Gallery accepted a chapter outside the preview")
	check(atlas.browse(film, 3, 3), "Chapter IV refused")
	await frame("chapter-iv")
	check(atlas.board.bounds.size() == 26, "Expected 26 nodes")
	check(not app.panel.hits.any(func(hit):return hit[1] == "atlas/chapter/4"), "Future chapter offered")
	key(KEY_8)
	check(rec.chapter == 3 and atlas.unlocked == 3, "Future chapter opened by shortcut")
	click("route/2")
	check(paths.active_path == [0,8,12,13,14,15] and atlas.selected == 12, "Missing fuel route")
	key(KEY_LEFT)
	check(atlas.selected == 8 and paths.branch == 2, "Lost nested route at the shared fork")
	for i in 4:key(KEY_RIGHT)
	check(atlas.selected == 15, "Did not reach the fuel route's end")
	await frame("fuel")
	click("world")
	check(rec.chapter == 3 and rec.before.powered and not rec.after.powered, "Hypothesis changed the record")
	await frame("power")
	key(KEY_TAB)
	key(KEY_RIGHT)
	check(atlas.mode == 2 and atlas.selected == 0, "Cannot read the first comparison")
	await frame("compare")
	key(KEY_TAB)
	check(atlas.selected == 15 and paths.branch == 2, "Lost route after checking evidence")
	key(KEY_PLUS)
	key(KEY_LEFT)
	check(atlas.zoom > 1. and atlas.selected == 14 and paths.branch == 2, "Zoom lost the route")
	key(KEY_HOME)
	check(atlas.zoom == 1. and atlas.pan == Vector2.ZERO and paths.branch == 2, "Fit lost the route")
	await frame()
	drag_across_chapter()
	key(KEY_4)
	key(KEY_A)
	await frame("four-chapters")
	check(not app.panel.hits.any(func(hit):return hit[1] == "atlas/open/4"), "Future chapter in archive")
	key(KEY_UP)
	key(KEY_ENTER)
	check(rec.chapter == 1 and not paths.overview, "Archive keyboard selection")
	key(KEY_PAGEUP)
	key(KEY_KP_4)
	check(rec.chapter == 3 and paths.current == 3, "Wrong target chapter")
	key(KEY_R)
	atlas.suspend(true)
	atlas.tick(film, 4.)
	check(atlas.timer == 0., "Recap ran in background")
	atlas.suspend(false)
	for i in 310:atlas.tick(film,.1)
	check(atlas.active and not atlas.automatic and atlas.mode == 0, "Recap left the gallery")
	key(KEY_G)
	check(not atlas.active and app.returned and rec.plates.is_empty() and not paths.winter, "Outstanding gallery resources")
	check(film.seconds == 61. and film.resume_time == 75. and film.chapters_seen == 1, "Preview changed progress")

	# Read each complete route in both directions. The cursor must follow the
	# represented path even where a detour rejoins the original screenplay.
	app.screen = "gallery"
	check(atlas.browse(film, 7, 0), "Full archive refused")
	Lang.en = true
	app.panel.choose_fonts()
	for chapter in 8:
		key(KEY_1 + chapter)
		for branch in 6:
			key(KEY_DOWN)
			var route: Array = paths.active_path.duplicate()
			var first: int = route.find(atlas.selected)
			check(paths.branch == branch and first >= 0, "Alternative selection")
			for direction in [1,-1]:
				for index in route.size():
					key(KEY_RIGHT if direction>0 else KEY_LEFT)
					check(atlas.selected == route[posmod(first + direction * (index+1),route.size())], "Broken path")
		await frame("english-iv" if chapter == 3 else "")
		check(rec.plates.size() <= rec.MAX_PLATES, "Unbounded atlas cache")
	key(KEY_A)
	await frame("eight-chapters")
	click("open/3")
	check(rec.chapter == 3, "Archive pointer selection")
	key(KEY_ESCAPE)
	app.free()
	print("ATLAS BROWSE ", "FAIL" if failed else "PASS")
	quit(1 if failed else 0)
