extends "res://ui/engraving.gd"
const Cover = preload("res://ui/cover.gd")
const Overlay = preload("res://ui/replay.gd")
const Salon = preload("res://ui/salon.gd")
const Archive = preload("res://ui/archive.gd")
var archive = Archive.new()
var overlay = Overlay.new()
var salon = Salon.new()
var game
var cover = Cover.new()
var track := Rect2()
var event_until := 0.
var guide_until := 0.


func init(master):
	game = master
	configure()
	archive.take()


func show_event(time: float):
	event_until = time + 4.9


func _draw():
	hits.clear()
	w = size.x
	h = size.y
	var center = Vector2(w, h) * .5
	if game.screen == "loading":
		draw_rect(Rect2(0, 0, w, h), INK)
		crest(center - Vector2(0, 99), 48.)
		word("乌 木 庄 园", center.x, center.y, 49, PAPER, title_face, 1)
		var p = center + Vector2(-165., 68.)
		edge(p, p + Vector2(330., 0.), RULE)
		edge(p, p + Vector2(330. * game.progress, 0), GOLD, 1.82)
		rhombus(p + Vector2(330. * game.progress, 0), 4., GOLD)
		mid(game.subtitle, center + Vector2(0, 112.), 18, MUTE, song)
		return
	track = Rect2()
	if game.options.opened(game):
		if game.sheet == "settings":
			game.options.view.draw(self, game)
		else:
			archive.draw(self, game)
		return
	if game.screen == "detective":
		return
	if game.screen == "chapters":
		game.gallery_index.draw(self, game)
		return
	if game.screen == "gallery":
		game.feature.atlas.draw(self, game.feature)
		return
	if game.screen == "story":
		game.feature.draw(self)
		if game.video.meter and not game.feature.clean:
			_meter()
		return
	if game.sheet:
		archive.draw(self, game)
	elif game.screen == "menu":
		cover.draw(self, game)
	elif game.show_hud:
		if game.screen == "watch":
			overlay.draw(self, game)
		elif game.screen == "walk":
			salon.walk(self, game)
	if (
		game.screen == "watch"
		and game.reel.film
		and game.reel.running
		and game.reel.director.dissolve > 0.
		and not game.sheet
	):
		draw_rect(Rect2(0, 0, w, h), Color(INK, game.reel.director.dissolve))
	if game.note_age > 0. and game.show_hud and not game.sheet:
		var y = h - 152. if overlay.clock.unfolded else h - 81.
		if game.screen == "watch" and game.reel.film and game.reel.running and game.reel.director.caption:
			y -= 64.
		var notice := Lang.text(game.notice)
		var width = sans.get_string_size(notice, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x + 51.
		cartouche(Rect2((w - width) * .5, y - 21., width, 42.), BG, RULE, 5.)
		word(notice, w * .5, y, 16, PAPER, sans, 1)
	if game.flash > 0.:
		draw_rect(Rect2(0, 0, w, h), Color(INK, game.flash))
	if game.video.meter and game.show_hud and not game.sheet:
		_meter()


func _meter():
	var fps := Engine.get_frames_per_second()
	var label := "%d FPS   ·   %d%%" % [fps, game.video.scale]
	var box := Rect2(w * .5 - 80., 9., 160., 29.)
	if game.screen == "story":
		box.position = Vector2(w - 171., h * .22)
	elif game.screen == "watch":
		box.position = Vector2(24., 152.)
	cartouche(box, BG, RULE, 4.)
	mid(label, box.get_center(), 15, GOLD)
