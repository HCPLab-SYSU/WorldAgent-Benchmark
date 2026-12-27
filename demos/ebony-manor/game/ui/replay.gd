extends RefCounted
## 表盘、方位与档案入口各占一个角。位置与演员信息只在需要时展开。
const Lang = preload("res://locale/language.gd")
const LensBook = preload("res://camera/marks.gd")
const Clock = preload("res://ui/clock.gd")
const ReplayLinks = preload("res://cinema/replay_links.gd")
const SCENES := ["书房  ·  案发前", "大厅  ·  侦探遇袭", "商人房  ·  争执", "大门  ·  逃离庄园"]
const INDEX := [
	["atlas", "Tab", "庄园平面图"], ["people", "P", "人物与档案"],
	["settings", "F1", "设置与操作"], ["menu", "Esc", "主菜单"]
]
const GUIDE := [["WASD", "行走", 62.], ["拖动", "环视", 48.], ["Q / E", "转身", 54.], ["Tab", "地图", 46.], ["V", "返回", 28.]]
var clock = Clock.new()
var _location := ""
var _arrival := -1.


func draw(g, a):
	var film: bool = a.reel.film and a.reel.running
	var top: bool = g.cursor.y >= 0. and g.cursor.y < 126. and g.cursor.x > g.w - 300.
	clock.draw(g, a)
	if not film or top:
		_nav(g, a)
	if a.reel.film:
		_projection(g, a)
	else:
		_place(g, a)
	if not a.get("sheet"):
		_reenact(g, a)
	if not film:
		_point(g, a)
	_event(g, a, film)
	if a.get("reconstruction") and a.reconstruction.active:
		_reconstruction(g)
	if a.roaming and not clock.unfolded and a.note_age <= 0.:
		var other: String = a.visitor.adjacent(a.stage, a.rig.yaw)
		if other:
			var title := Lang.text("通往  %s") % Lang.text(a.stage.label(other))
			g.word(title, g.w * .5, g.h - 65., 17, g.PAPER, g.song, 1, -1., true)
			g.rhombus(Vector2(g.w * .5, g.h - 40.), 4., g.GOLD, false)
		elif a.time < g.guide_until:
			_guide(g)


func _reenact(g, a):
	var opened: bool = a.get("links_open") == true
	var tab_width := 186. if Lang.en else 148.
	var toggle := Rect2(g.w - 260. - tab_width, 26., tab_width, 42.)
	g.button(toggle, "剧情重演    K", "reenact", opened, 18)
	if not opened:
		return
	var list_width := 348. if Lang.en else 224.
	var box := Rect2(toggle.end.x - list_width, toggle.end.y + 8., list_width, 242.)
	g.register(box, "block")
	g.cartouche(box, g.DARK, g.RULE, 6.)
	g.word("《雪夜回响》含剧透", box.get_center().x, box.position.y + 23., 16, g.GOLD, g.sans, 1)
	var closest := ReplayLinks.nearest(a.reel.position)
	for i in SCENES.size():
		var row := Rect2(box.position + Vector2(9., 45. + 47. * i), Vector2(list_width - 18., 47.))
		var inset := Vector2(row.size.x * .5 - 16., 0.)
		g.button(row, SCENES[i], "reenact/%d" % i, i == closest, 16 if Lang.en else 18, false)
		g.mid(str(i + 1), row.get_center() - inset, 16, g.GOLD if i == closest else g.MUTE)
		if i == closest:
			g.rhombus(row.get_center() + inset, 3., g.GOLD)


func _projection(g, a):
	var director = a.reel.director
	var focus: String = director.focus()
	var location := Lang.text(a.stage.label(a.rig.room))
	var subject := Lang.text(a.cast.LABELS.get(focus, ""))
	var line := location if not subject else subject + "  ·  " + location
	var paused: bool = not a.reel.running
	var hot: bool = paused and g.register(Rect2(22., 17., 195., 68.), "roam")
	g.fade(Rect2(0., 0., 665. if Lang.en else 505., 159.), Color("031018f4"), Vector2.ZERO, Vector2(.84, .72), .49)
	if paused:
		_compass(g, Vector2(52., 51.), a.rig.yaw, hot)
	else:
		g.rhombus(Vector2(36., 40.), 6., g.GOLD, false)
		g.edge(Vector2(36., 50.), Vector2(36., 77.), g.BRASS)
	var x := 91. if paused else 54.
	var mode := Lang.text("全知放映  ·  暂停" if paused else "全知放映")
	var heading: float = g.sans.get_string_size(mode, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
	g.word(mode, x, 39., 17, g.GOLD, g.sans, 0, -1., true)
	g.word(director.chapter(), x + heading + 23., 38., 22, g.PAPER, g.song, 0, -1., true)
	var elapsed := Lang.text("累计  %s") % a.book.stamp(a.reel.position)
	g.word(elapsed, x, 70., 16, g.TEXT, g.sans, 0, -1., true)
	g.word("步行游览    V" if hot else line, x + (152. if Lang.en else 123.), 70., 16, g.GOLD if hot else g.PAPER, g.sans, 0, -1., true)


func _reconstruction(g):
	var half := 86. if Lang.en else 57.
	var p := Vector2(g.w - 31. - half, g.h - (151. if clock.unfolded else 51.))
	g.cartouche(Rect2(p - Vector2(half, 18.), Vector2(half * 2., 36.)), Color("07141ddb"), g.RULE, 5.)
	g.rhombus(p - Vector2(half - 18., 0.), 4., g.GOLD, false)
	g.mid("动作还原", p + Vector2(8., 0.), 17, g.GOLD, g.song)


func _guide(g):
	var y: float = g.h - 64.
	var bar_width := 560.
	var gaps := []
	if Lang.en:
		bar_width = 36.
		for entry in GUIDE:
			var caption := Lang.text(entry[1])
			var gap: float = g.sans.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x + 9.
			gaps.append(gap + 22.)
			bar_width += entry[2] + gap
		bar_width += (GUIDE.size() - 1) * 22.
	var x: float = (g.w - bar_width) * .5 + 18.
	g.cartouche(Rect2(x - 18., y - 23., bar_width, 46.), Color("07151deb"), Color("c2a67594"), 6.)
	for i in GUIDE.size():
		var entry = GUIDE[i]
		var box := Rect2(x, y - 13., entry[2], 26.)
		g.cartouche(box, Color("17262b"), g.RULE, 3.)
		g.mid(entry[0], box.get_center(), 14, g.GOLD)
		g.word(entry[1], box.end.x + 9., y, 15, g.PAPER)
		x = box.end.x + (gaps[i] if Lang.en else 61.)


func _nav(g, a):
	var tooltip := ""
	for i in INDEX.size():
		var p := Vector2(g.w - 216. + 55. * i, 47.)
		var item = INDEX[i]
		var hot = g.register(Rect2(p - Vector2(27., 28.), Vector2(54., 71.)), item[0])
		g.draw_circle(p, 21., Color("0a1821b8") if not hot else Color("202c30f6"), true, -1., true)
		g.draw_arc(p, 21., 0., TAU, 64, g.GOLD if hot else Color("d8c093ac"), 1.2, true)
		if hot:
			tooltip = item[2]
			g.draw_arc(p, 24., -PI * .82, -PI * .18, 22, g.GOLD, 1.2, true)
			g.draw_arc(p, 24., PI * .18, PI * .82, 22, g.GOLD, 1.2, true)
		_emblem(g, item[0], p, g.GOLD if hot else g.PAPER)
		g.word(item[1], p.x, p.y + 34., 13, g.GOLD if hot else g.PAPER, g.sans, 1, -1., true)
	if tooltip:
		g.word(tooltip, g.w - 114., 113., 15, g.GOLD, g.sans, 1, -1., true)
	elif not a.previous_view.is_empty():
		var hot = g.register(Rect2(g.w - 215., 97., 181., 39.), "return_view")
		g.word("原镜头    Alt + ←", g.w - 38., 116., 15, g.GOLD if hot else g.PAPER, g.sans, 2, -1., true)


func _emblem(g, id: String, p: Vector2, c: Color):
	match id:
		"atlas":
			var last := Vector2.ZERO
			for i in 4:
				var v := p + Vector2(-10.5 + i * 7., 1.9 if i % 2 == 0 else -1.9)
				var d := Vector2(0., 8.)
				g.edge(v - d, v + d, c, 1.4)
				if i > 0:
					g.edge(last - d, v - d, c, 1.4)
					g.edge(last + d, v + d, c, 1.4)
				last = v
		"people":
			g.cartouche(Rect2(p - Vector2(8.5, 10.), Vector2(17., 20.)), Color.TRANSPARENT, c, 1.7)
			g.edge(p + Vector2(-5., -10.), p + Vector2(-5., 10.), c, 1.3)
			g.rhombus(p + Vector2(1.7, -2.), 3.5, c, false)
			g.edge(p + Vector2(-1., 5.), p + Vector2(4., 5.), c)
		"settings":
			for i in [-1, 0, 1]:
				var x := p + Vector2(i * 7., 0.)
				g.edge(x + Vector2.UP * 9., x + Vector2.DOWN * 9., c, 1.4)
				g.rhombus(x + Vector2.DOWN * (3.5 if i == 0 else -3.5), 3.2, c)
		_:
			g.symbol("menu", p, c)


func _place(g, a):
	var cam = a.rig
	var label: String = a.stage.label(cam.room)
	if cam.mode == "follow" and cam.subject:
		_follow(g, a, label)
		return
	var detail: String = "自由观察"
	if cam.mode == "fly":
		detail = "步行游览" if a.roaming else "自由飞行"
	elif cam.prop:
		detail = label
		label = LensBook.ITEMS[cam.prop][0]
	elif cam.mode == "film":
		detail = "放映暂停"
	var id := detail + label
	if _location != id:
		_location = id
		_arrival = a.time
	var recent: bool = a.time - _arrival < 4.6
	var hot = g.register(Rect2(22., 17., 195. if recent or a.roaming else 60., 68.), "roam")
	var expanded: bool = hot or recent
	var center := Vector2(52., 49.)
	if expanded:
		g.fade(Rect2(0, 0, 423, 145), Color("03121be0"), Vector2.ZERO, Vector2(.74, .68), .46)
	_compass(g, center, cam.yaw, hot)
	if expanded:
		g.word(label, 91., 38., 21, g.PAPER, g.song, 0, -1., true)
		var line = ("返回观察    V" if a.roaming else "步行游览    V") if hot else detail
		g.word(line, 92., 66., 14, g.GOLD, g.sans, 0, -1., true)
	elif a.roaming:
		g.word(label, 89., 49., 17, g.PAPER, g.song, 0, -1., true)
	if hot:
		var weather = "暴风雪" if a.state.storm else "雪已停"
		var power = "供电中" if a.state.powered else "已停电"
		g.word(Lang.text(weather) + "    ·    " + Lang.text(power), 38., 108., 15, g.PAPER, g.sans, 0, -1., true)


func _compass(g, p: Vector2, yaw: float, hot: bool):
	g.draw_circle(p, 20., Color("081823c4"), true, -1., true)
	g.draw_arc(p, 20., 0., TAU, 56, g.GOLD if hot else g.BRASS, 1.1, true)
	var n := Vector2.UP.rotated(yaw)
	var side := n.orthogonal()
	for i in 8:
		var u := n.rotated(i * TAU / 8.)
		g.edge(p + u * 16., p + u * (23. if i % 2 == 0 else 19.), g.GOLD)
	for signum in [-1., 1.]:
		var pts := PackedVector2Array([p + side * 4., p + n * signum * 15., p - side * 4.])
		g.draw_colored_polygon(pts, g.PAPER if signum < 0 else g.GOLD)
	g.draw_circle(p, 2.6, g.INK, true, -1., true)
	g.rhombus(p + n * 23., 3., g.GOLD)


func _follow(g, a, label: String):
	var role: String = a.rig.subject
	var status: String = a.state.poses[role].status
	var live := status not in ["dead", "out"]
	g.fade(Rect2(0, 0, 422., 155.), Color("03121beb"), Vector2.ZERO, Vector2(.84, .78), .44)
	g.face(role, Vector2(59., 57.), 29.)
	g.word(a.cast.LABELS[role], 104., 41., 22, g.PAPER, g.song, 0, -1., true)
	var note := Lang.text(a.cast.STATUS.get(status, status))
	if status != "out":
		note = Lang.text(label) + "   ·   " + note
	g.word(note, 104., 73., 15, g.TEXT, g.sans, 0, -1., true)
	if Rect2(0, 0, 337., 151.).has_point(g.cursor):
		var options = [["detach", "取消跟随", false]]
		if live:
			options = [["eye", "随身  1", a.rig.eyes], ["framing", "近景  2", a.rig.close]] + options
		for i in options.size():
			var row = options[i]
			g.button(Rect2(30. + i * 93., 101., 87., 36.), row[1], row[0], row[2], 15)


func _point(g, a):
	if not a.pointed or a.pointed not in a.cast.nodes or not a.cast.nodes[a.pointed].is_visible_in_tree():
		return
	if g.action_at(g.cursor) or clock.unfolded and g.cursor.y > g.h - 125.:
		return
	var text := Lang.text("跟随  ·  %s") % Lang.text(a.cast.LABELS[a.pointed])
	var width: float = g.sans.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x + 30.
	var p := Vector2(minf(g.w - width - 12., g.cursor.x + 21.), clampf(g.cursor.y - 18., 10., g.h - 49.))
	g.cartouche(Rect2(p.x, p.y, width, 35.), g.BG, g.RULE, 5.)
	g.word(text, p.x + width * .5, p.y + 17., 15, g.GOLD, g.sans, 1)


func _event(g, a, film: bool):
	var t: float = a.reel.position
	var page: int = a.book.current(t)
	var center: float = g.w * .5
	var ending: bool = t >= a.recording.duration
	var opening: bool = a.time < g.event_until and (page != 0 or not a.reel.film)
	if ending or opening:
		var text: String = a.book.pages[page].note
		if ending:
			text = "终幕    ·    凶手逃脱，记录至此结束"
		text = Lang.text(text)
		var width: float = maxf(184., g.song.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x + 66.)
		var p := Vector2(center, 52.)
		if Lang.en and a.reel.film:
			# 暂停时左侧同时有放映状态和章节名，长纪事向右让出标题的位置。
			p.x = maxf(center, 580. + width * .5)
		var box := Rect2(p.x - width * .5, p.y - 21., width, 42.)
		g.cartouche(box, Color("091822db"), Color("c3a27395"), 6.)
		g.rhombus(p - Vector2(width * .5 - 14., 0), 3., g.GOLD)
		g.rhombus(p + Vector2(width * .5 - 14., 0), 3., g.GOLD)
		g.mid(text, p, 18, g.PAPER, g.song)
	if film and a.reel.director.caption:
		var y: float = g.h - (164. if clock.unfolded else 85.)
		if not clock.unfolded:
			g.fade(Rect2(0., y - 91., g.w, g.h - y + 91.), Color("06111ccf"), Vector2.DOWN, Vector2.ZERO, .34)
		g.word(a.reel.director.caption, center, y, 23, g.PAPER, g.song, 1, -1., true)
