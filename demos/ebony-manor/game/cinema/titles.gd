extends RefCounted
## 16:9 满屏场景。对话只换立绘明暗与台词，暂停和移动鼠标时才唤出工具栏。
const Lang = preload("res://locale/language.gd")
const Slates = preload("res://cinema/titles/slates.gd")
const Playback = preload("res://cinema/titles/playback.gd")
const Dialogue = preload("res://cinema/titles/dialogue.gd")
var track := Rect2()
var dialogue := Dialogue.new()
var _slates := Slates.new()
var _playback := Playback.new()


func draw(g, _game, f: Dictionary):
	var canvas := Rect2(0, 0, g.w, g.h)
	var k := minf(g.w / 2112., g.h / 1188.)
	var controls: bool = not f.clean and (f.controls or f.panel or f.end or (not f.playing and not f.waiting))
	track = Rect2()
	if f.fade > 0.:
		g.draw_rect(canvas, Color(Color.BLACK, clampf(f.fade, 0., 1.)))
	if f.card != "":
		_slates.draw(g, canvas, f, k)
	elif not f.end:
		if not f.stamp.is_empty() and not controls:
			_stamp(g, f.stamp, k)
		if not f.subtitle.is_empty() and not f.panel:
			dialogue.draw(g, f, k, controls)
	if controls:
		track = _playback.draw(g, f, k)
	if f.get("language_tip", false) and not (f.clean or f.panel):
		_language(g, k, controls)


func _language(g, k: float, controls: bool):
	var language := "English" if Lang.en else "中文"
	var mode := Lang.text(["跟随界面", "中文配音", "英文配音"][Lang.audio_mode])
	var audio := "Voice · " + mode if Lang.en else ("配音跟随界面" if Lang.audio_mode == 0 else mode)
	var label := "F6   %s      ·      F7   %s" % [language, audio]
	var fs := roundi(18. * k)
	var centre := Vector2(g.w * .5, (149. if controls else 61.) * k)
	var size := Vector2(g.sans.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1., fs).x + 44. * k, 44. * k)
	g.cartouche(Rect2(centre - size * .5, size), Color("09121de8"), g.RULE, 4. * k)
	g.mid(label, centre, fs, g.PAPER, g.sans)


func _stamp(g, text: String, k: float):
	var p := Vector2(83., 72.) * k
	var fs := roundi(24. * k)
	var width: float = g.song.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1., fs).x
	g.fade(Rect2(0., 0., width + 284. * k, 148. * k), Color("050e16a5"), Vector2(0, .3), Vector2(.97, .65), .7)
	g.rhombus(p, 7. * k, g.GOLD, false)
	g.rhombus(p, 2. * k, g.GOLD)
	g.word(text, p.x + 23. * k, p.y, fs, g.PAPER, g.song, 0, -1., true)
