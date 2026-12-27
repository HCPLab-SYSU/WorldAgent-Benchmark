extends RefCounted
## Main-menu atlas. This index never seeks the film. A spoiler preview grants
## access only for the current visit, up to and including the requested chapter.
const Lang = preload("res://locale/language.gd")
const Art = preload("res://ui/frontispiece.gd")
const NUMERALS = ["I", "II", "III", "IV", "V", "VI", "VII", "VIII"]
var selected := 0
var confirming := false
var _pressed := ""
var _hover := ""
var _origin := Vector2.ZERO
var _scale := 1.


func open(game):
	selected = maxi(0, game.feature.chapters_seen - 1)
	confirming = false
	_pressed = ""
	_hover = ""
	game.sound.cue("page")
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)


func _label(zh: String, en: String) -> String:
	return en if Lang.en else zh


func _activate(game, i: int):
	if i < 0 or i >= game.feature.data.chapters.size():
		return
	var limit: int = game.feature.chapters_seen - 1
	if i > limit and not confirming:
		selected = i
		confirming = true
		game.panel.hits.clear()
		game.sound.cue("page")
		return
	if confirming and i != selected:
		return
	selected = i
	confirming = false
	game.open_gallery(selected, maxi(limit, selected))


func _back(game):
	if confirming:
		confirming = false
		game.panel.hits.clear()
	else:
		game.close_gallery()


func consume(game, event: InputEvent):
	if event is InputEventKey and event.pressed and not event.echo:
		var key: int = event.keycode
		_pressed = ""
		_hover = ""
		if key in [KEY_ESCAPE, KEY_G]:
			_back(game)
		elif key in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE]:
			_activate(game, selected)
		elif key == KEY_F6:
			game.act("language")
		elif key == KEY_M:
			game.act("sound")
		elif key == KEY_F12:
			game.capture()
		elif not confirming:
			if key in [KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT]:
				selected = posmod(selected + (-1 if key in [KEY_UP, KEY_LEFT] else 1), NUMERALS.size())
			elif key >= KEY_1 and key <= KEY_8:
				_activate(game, key - KEY_1)
			elif key >= KEY_KP_1 and key <= KEY_KP_8:
				_activate(game, key - KEY_KP_1)
		return
	if not event is InputEventMouse:
		return
	var panel = game.panel
	panel.cursor = event.position
	_hover = panel.action_at(event.position)
	if event is InputEventMouseMotion:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW if _hover.is_empty() else Input.CURSOR_POINTING_HAND)
		if not confirming and _hover.begins_with("chapter/"):
			selected = _hover.get_slice("/", 1).to_int()
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_pressed = _hover
			return
		var action := _pressed
		_pressed = ""
		if action != _hover:
			return
		if action == "back":
			_back(game)
		elif confirming and action == "preview":
			_activate(game, selected)
		elif not confirming and action.begins_with("chapter/"):
			_activate(game, action.get_slice("/", 1).to_int())


func _register(g, rect: Rect2, code: String):
	g.register(Rect2(_origin + rect.position * _scale, rect.size * _scale), code)


func _button(g, rect: Rect2, code: String, label: String, primary := false):
	_register(g, rect, code)
	var hot := _hover == code
	g.cartouche(rect, Color("493825") if hot else Color("0b1b27"), Art.BRIGHT if hot or primary else Art.FINE, 5.)
	g.word(label, rect.get_center().x, rect.get_center().y, 21, Art.BRIGHT if primary else Art.BONE, g.sans, 1)


func _dial(g, center: Vector2, seen: int):
	# An engraved dial marks chapter numbers. No frames, names or evidence from
	# an unseen chapter are shown in the selection view.
	for r in [118., 126., 144.]:
		g.draw_arc(center, r, 0., TAU, 128, Color("ccb47d68"), 1.35, true)
	for i in 96:
		var axis := Vector2.UP.rotated(TAU * i / 96.)
		if i % 12 == 0:
			var n := i / 12
			var point := center + axis * 171.
			var active := n == selected
			g.word(NUMERALS[n], point.x, point.y, 28 if active else 21,
				Art.BRIGHT if active else (Art.BONE if n < seen else g.MUTE), g.roman, 1, -1., true)
			Art.jewel(g, center + axis * 134., 6. if active else 3., Art.GOLD)
		else:
			g.edge(center + axis * (131. if i % 3 else 127.), center + axis * 141., Art.FINE)
	var ray := Vector2.UP.rotated(TAU * selected / 8.)
	g.edge(center + ray * 76., center + ray * 114., Art.GOLD, 1.8)
	Art.jewel(g, center + ray * 111., 4., Art.BRIGHT)
	g.word(NUMERALS[selected], center.x, center.y, 64, Art.BONE, g.roman, 1, -1., true)


func draw(g, game):
	var film = game.feature
	var seen: int = film.chapters_seen
	_scale = minf(g.w / 1600., g.h / 900.)
	_origin = (Vector2(g.w, g.h) - Vector2(1600., 900.) * _scale) * .5
	g.draw_rect(Rect2(Vector2.ZERO, g.size), Color("020d1bc4"))
	Art.backdrop(g, false)
	g.draw_set_transform(_origin, 0., Vector2.ONE * _scale)
	g.word("E C H O E S    I N    T H E    S N O W", 116, 91, 16, Art.GOLD, g.roman)
	g.word("章节图谱", 111, 156, 49, Art.BONE, g.title_face, 0, -1., true)
	g.word(_label("已收录 %d / 8 章", "%d of 8 chapters recorded") % seen, 761, 161, 20, g.MUTE, g.sans, 2)
	g.edge(Vector2(115, 209), Vector2(760, 209), Art.FINE)
	for i in NUMERALS.size():
		var box := Rect2(114, 225 + 66 * i, 655, 63)
		if not confirming:
			_register(g, box, "chapter/%d" % i)
		var y := box.get_center().y
		Art.band(g, box, selected == i)
		var known := i < seen
		g.word("%02d" % (i+1), 156, y, 22, Art.GOLD, g.roman, 1)
		var span := roundi(film.atlas.board.rec.boundary(i) - float(film.data.chapters[i].start))
		var timecode := "%02d:%02d" % [span / 60, span % 60]
		var title: String = Lang.text(film.data.chapters[i].title) if known else _label("未收录", "Not yet viewed")
		g.word(title, 205, y, 25, Art.BONE if selected == i or known else g.MUTE, g.song, 0, 320.)
		g.word(timecode, 578, y, 18, Art.STILL, g.roman, 2)
		g.word(_label("回看", "View") if known else _label("剧透预览", "Spoilers"), 694, y, 18,
			Color("8cdbcf") if known else Art.GOLD, g.sans, 2)
	g.edge(Vector2(115, 766), Vector2(760, 766), Art.FINE)
	_dial(g, Vector2(1150, 345), seen)
	g.word(_label("分支    ·    世界记录    ·    关联溯源", "Paths    ·    World log    ·    Links"),
		1150, 607, 25, Art.BONE, g.song, 1)
	g.word(_label("查阅图谱会保留原来的续看位置。", "Browsing keeps your place in the film."),
		1150, 662, 21, g.TEXT, g.sans, 1)
	g.word(_label("数字 1–8 选章    ↑ ↓ 选择    Enter 打开", "1–8  Chapter     ↑ ↓  Select     Enter  Open"),
		1479, 814, 19, g.TEXT, g.sans, 2)
	if confirming:
		g.draw_rect(Rect2(-_origin / _scale, Vector2(g.w, g.h) / _scale), Color("040c18df"))
		g.cartouche(Rect2(395, 293, 810, 318), Color("0b1b27"), Art.FINE, 7.)
		g.word(_label("预览至第 %d 章？", "Preview through chapter %d?") % (selected + 1),
			800, 355, 34, Art.BRIGHT, g.song, 1)
		g.word(_label("将显示此前未收录的剧情与分支，可能揭示案情。", "This reveals events and paths you may not have seen."),
			800, 416, 22, Art.BONE, g.sans, 1)
		g.word(_label("仅本次查阅有效，不解锁章节或改写存档。", "Temporary access only. Your progress will not change."),
			800, 458, 20, g.MUTE, g.sans, 1)
		_button(g, Rect2(505, 510, 258, 58), "back", _label("返回选章    Esc", "Back    Esc"))
		_button(g, Rect2(794, 510, 302, 58), "preview", _label("查看图谱    Enter", "Preview    Enter"), true)
	else:
		_button(g, Rect2(116, 786, 256, 56), "back", _label("返回主菜单    Esc", "Main menu    Esc"))
	g.draw_set_transform(Vector2.ZERO, 0., Vector2.ONE)
