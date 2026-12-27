extends RefCounted
## 放映控件使用与 HUD 相同的逻辑坐标，进度条的绘制和拖动共用一个矩形。
const Lang = preload("res://locale/language.gd")
# 以各自的对齐点为原点，x 是按钮中心偏移，y 是整个点击区的宽度。
const ZH := {"notes": Vector2(361, 155), "mode": Vector2(527, 114), "restart": Vector2(0, 103),
	"voice": Vector2(-357, 142), "sub": Vector2(-201, 116), "panel": Vector2(-55, 112), "settings": Vector2(690, 132)}
const EN := {"notes": Vector2(409, 278), "mode": Vector2(629, 114), "restart": Vector2(0, 138),
	"voice": Vector2(-472, 166), "sub": Vector2(-278, 172), "panel": Vector2(-84, 168), "settings": Vector2(766, 140)}


func draw(g, f: Dictionary, k: float) -> Rect2:
	var left := 76. * k
	var right: float = g.w - left
	var cx: float = g.w * .5
	var y: float = g.h - 40. * k
	g.draw_rect(Rect2(0., 0., g.w, 108. * k), Color("040a0ef4"))
	g.draw_rect(Rect2(0., g.h - 108. * k, g.w, 108. * k), Color("040a0ef4"))
	var track := Rect2(left, g.h - 106. * k, right - left, 35. * k)
	var preview := _timeline(g, f, track, k)
	_heading(g, f, left, right, k, preview)
	g.mid(_time(f.seconds, f.duration), Vector2(left + 39. * k, y), roundi(27. * k), g.PAPER, g.sans)
	g.mid("/", Vector2(left + 102. * k, y), roundi(23. * k), g.BRASS, g.roman)
	g.mid(_time(f.duration, f.duration), Vector2(left + 164. * k, y), roundi(25. * k), g.MUTE, g.sans)
	if not f.linked:
		_action(g, "notes", "侦探手记", Vector2(left, y), k, "", true)
	_action(g, "mode", "逐句" if f.manual else "自动", Vector2(left, y), k, "", f.manual)
	_action(g, "settings", "设置  F1", Vector2(left, y), k, "", false)
	_skip(g, Vector2(cx - 105. * k, y), -1., k)
	_skip(g, Vector2(cx + 105. * k, y), 1., k)
	if f.end:
		_action(g, "restart", "重播", Vector2(cx, y), k, "play", true)
	else:
		g.medallion("story/play", "pause" if f.playing else "play", Vector2(cx, y), 25. * k, true)
	_action(g, "voice", "配音开" if f.voiced else "配音关", Vector2(right, y), k,
			"sound" if f.voiced else "mute", f.voiced)
	_action(g, "sub", "字幕开" if f.captions else "字幕关", Vector2(right, y), k, "", f.captions)
	if not f.linked:
		_action(g, "panel", "章节", Vector2(right, y), k, "close" if f.panel else "menu", f.panel)
	if f.panel:
		_directory(g, f, k)
	return track


func _time(seconds: float, duration: float = INF) -> String:
	# 放映中只显示已经过的整秒。停在末帧时与片长使用相同的取整方式。
	if seconds >= duration - .00001:
		seconds = roundf(duration)
	return "%02d:%02d" % [floori(seconds / 60.), floori(seconds) % 60]


func _timeline(g, f: Dictionary, track: Rect2, k: float) -> float:
	var hot: bool = g.register(track, "story/timeline")
	var origin := Vector2(track.position.x, track.get_center().y)
	var span := Vector2.RIGHT * track.size.x
	var duration := maxf(.001, f.duration)
	var tip := origin + span * clampf(f.seconds / duration, 0., 1.)
	var weight := (5. if hot else 3.) * k
	g.edge(origin, origin + span, Color("596064"), weight)
	g.edge(origin, tip, g.GOLD, weight)
	for chapter in f.chapters:
		if chapter.start > 0. and chapter.start < duration:
			var marker: Vector2 = origin + span * (chapter.start / duration)
			g.edge(marker - Vector2.DOWN * k * 5., marker + Vector2.DOWN * k * 5., g.BRASS, 2.)
	g.rhombus(tip, k * (10. if hot else 8.), g.GOLD)
	if not hot:
		return -1.
	var x := clampf(g.cursor.x, origin.x, track.end.x)
	g.rhombus(Vector2(x, origin.y), k * 9., g.PAPER, false)
	return (x - origin.x) / span.x * duration


func _heading(g, f: Dictionary, left: float, right: float, k: float, preview: float):
	var y := 54. * k
	var p := Vector2(left + 10. * k, y)
	var hot: bool = g.register(Rect2(left - 20. * k, y - 30. * k, 133. * k, 60. * k), "story/exit")
	var tint: Color = g.GOLD if hot else g.PAPER
	for side in [-1., 1.]:
		g.edge(p, p + Vector2(11., side * 11.) * k, tint, 2.)
	g.edge(p, p + Vector2.RIGHT * 27. * k, tint, 2.)
	g.word("返回", left + 51. * k, y, roundi(23. * k), tint)
	g.rhombus(Vector2(left + 143. * k, y), k * 3., g.BRASS)
	g.word(f.title, left + 181. * k, y, roundi(26. * k), g.PAPER, g.song)
	var n: int = f.chapter
	var label := ""
	if preview >= 0.:
		for i in f.chapters.size():
			if f.chapters[i].start <= preview:
				n = i
		label = _time(preview, f.duration) + "     /     "
	if n >= 0 and n < f.chapters.size():
		var chapter := Lang.text(f.chapters[n].title)
		if Lang.en and f.linked:
			if f.stamp.is_empty():
				label += chapter
			else:
				label = _time(preview, f.duration) if preview >= 0. else ""
		else:
			label += "%02d    %s" % [n + 1, chapter]
	# 暂停、拖动和重演时保留时刻及计时，长场记在片名和预览之间居中。
	if not f.stamp.is_empty() and not f.panel:
		var x: float = g.w * .5
		var size := roundi(23. * k)
		if Lang.en:
			var a: float = left + 211. * k + g.song.get_string_size(f.title, HORIZONTAL_ALIGNMENT_LEFT, -1., roundi(26. * k)).x
			var b: float = right - 30. * k - g.song.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1., roundi(24. * k)).x
			var half: float = .5 * g.song.get_string_size(f.stamp, HORIZONTAL_ALIGNMENT_LEFT, -1., size).x
			x = clampf(x, a + half, b - half)
		g.mid(f.stamp, Vector2(x, y), size, g.PAPER, g.song)
	g.word(label, right, y, roundi(24. * k), g.GOLD, g.song, 2)
	if not f.linked and not f.panel and f.stamp.is_empty():
		g.button(Rect2(g.w*.5-116*k,y-25*k,232*k,50*k),"World Atlas   G" if Lang.en else "世界演化   G","story/atlas",false,roundi(22*k))


func _skip(g, p: Vector2, side: float, k: float):
	var id := "story/back10" if side < 0. else "story/ahead10"
	var hot: bool = g.register(Rect2(p - Vector2.ONE * 30. * k, Vector2.ONE * 60. * k), id)
	var c: Color = g.GOLD if hot else g.PAPER
	var r := 20. * k
	var angle := -PI * .5 + side * .52
	g.draw_arc(p, r, angle, angle - side * (TAU - .98), 39, c, 1.8, true)
	var head := p + r * Vector2.from_angle(angle)
	var tail := Vector2.from_angle(angle - side * PI * .5)
	for signum in [-1., 1.]:
		g.edge(head, head + tail.rotated(.61 * signum) * 10. * k, c, 1.8)
	g.mid("10", p, roundi(18. * k), c, g.sans)


func _action(g, id: String, text: String, p: Vector2, k: float, icon: String, active: bool):
	text = Lang.text(text)
	var layout: Vector2 = EN[id] if Lang.en else ZH[id]
	p.x += layout.x * k
	var size := Vector2(layout.y, 56.) * k
	var box := Rect2(p - size * .5, size)
	var hot: bool = g.register(box, "story/" + id)
	var color: Color = g.GOLD if hot else (g.PAPER if active else g.MUTE)
	if hot:
		g.cartouche(box, g.GLOW, Color.TRANSPARENT, 7.)
	if icon != "":
		var width: float = g.sans.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1., roundi(22. * k)).x
		var x := p.x - 17. * k - .5 * width
		g.symbol(icon, Vector2(x, p.y), color, k * 1.22)
		p.x += 19. * k
	g.mid(text, p, roundi(22. * k), color, g.sans)


static func directory_layout(g, total: int, k: float) -> Dictionary:
	var cols := maxi(1, ceili(total / 9.))
	var rows := ceili(float(total) / cols)
	var step := 75. * k
	var column := minf((620. if Lang.en else 474.) * k, (g.w - 200. * k) / cols)
	var box_size := Vector2(column * cols + 64. * k, 136. * k + rows * step)
	var box := Rect2(Vector2(g.w - 76. * k, g.h - 132. * k) - box_size, box_size)
	return {"box": box, "rows": rows, "step": step, "column": column}


func _directory(g, f: Dictionary, k: float):
	var total: int = f.chapters.size()
	var layout := directory_layout(g, total, k)
	var box: Rect2 = layout.box
	var rows: int = layout.rows
	var step: float = layout.step
	var column: float = layout.column
	g.cartouche(box, Color("0a151cfb"), g.RULE, 12. * k)
	var origin := box.position + Vector2(32., 50.) * k
	g.word("章 节", origin.x + 15. * k, origin.y, roundi(31. * k), g.PAPER, g.song)
	g.medallion("story/panel", "close", Vector2(box.end.x - 51. * k, origin.y), 23. * k)
	g.edge(origin + Vector2.DOWN * 34. * k, Vector2(box.end.x - 32. * k, origin.y + 34. * k), g.RULE)
	for i in total:
		var entry: Dictionary = f.chapters[i]
		var pos := origin + Vector2(floorf(float(i) / rows) * column, 54. * k + (i % rows) * step)
		var row := Rect2(pos, Vector2(column - 2. * k, step - 3. * k))
		var hot: bool = g.register(row, "story/chapter/%d" % i)
		var color: Color = g.GOLD if hot or i == f.chapter else g.PAPER
		if hot or i == f.chapter:
			g.draw_rect(row, g.GLOW)
		var y := row.get_center().y
		var x := row.position.x
		if i == f.chapter:
			g.rhombus(Vector2(x + 9. * k, y), 4. * k, g.GOLD)
		g.word("%02d" % (i + 1), x + 24. * k, y, roundi(24. * k), g.BRASS, g.roman)
		var has_stamp: bool = entry.stamp != ""
		var title_y := y - (12. * k if has_stamp else 0.)
		g.word(entry.title, x + 76. * k, title_y, roundi(24. * k), color, g.song, 0, column - 194. * k)
		if has_stamp:
			g.word(entry.stamp, x + 76. * k, y + 16. * k, roundi(18. * k), g.MUTE, g.sans, 0, column - 194. * k)
		g.word(_time(entry.start), row.end.x - 19. * k, y, roundi(20. * k), color, g.sans, 2)
