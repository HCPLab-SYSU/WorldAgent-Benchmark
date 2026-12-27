extends RefCounted
## 画面边缘始终留着怀表。靠近下沿或主动调速时才展开整条放映尺。
const Lang = preload("res://locale/language.gd")
const RANGES := [0., 86400., 21600., 3600., 600.]
const LABELS := ["全程", "24 小时", "6 小时", "1 小时", "10 分钟"]
var unfolded := false
var _until := -1.
var _start := 0.
var _duration := 0.
var _zoom := 0
var _running := false
var _last := -1.


func show(now: float):
	_until = now + 2.8


func at(rect: Rect2, x: float) -> float:
	var t := clampf((x - rect.position.x) / rect.size.x, 0., 1.)
	return _start + t * _duration


func scale_at(g, a, x: float, signum: int):
	var ratio: float = clampf((x - g.track.position.x) / g.track.size.x, 0., 1.)
	var moment := at(g.track, x)
	_zoom = 0 if signum == 0 else clampi(_zoom + signum, 0, RANGES.size() - 1)
	_duration = RANGES[_zoom] if _zoom else a.recording.duration
	_start = clampf(moment - ratio * _duration, 0., a.recording.duration - _duration)
	show(a.time)


func draw(g, a):
	var t: float = a.reel.position
	var playing: bool = a.reel.running
	if _running and not playing:
		show(a.time)
	if _last != t and _last >= 0 and not playing and not a.roaming:
		show(a.time)
	_last = t
	_running = playing
	var at_edge: bool = g.cursor.y >= g.h - 93.
	if at_edge or a.keys.scrubbing():
		_until = maxf(_until, a.time + .45)
	unfolded = a.time < _until
	if not unfolded and a.reel.film and playing:
		return
	var p := Vector2(54., g.h - 49.)
	if unfolded:
		g.fade(Rect2(0, g.h - 143., g.w, 143.), Color("051017ee"), Vector2.DOWN, Vector2.ZERO, .46)
		_strip(g, a, t)
	else:
		g.fade(Rect2(0, g.h - 130., 373., 130.), Color("06111be6"), Vector2(0, 1), Vector2(.74, .28), .4)
	var hot = g.register(Rect2(p - Vector2(25, 25), Vector2(50, 50)), "play")
	g.draw_circle(p, 19., Color("101d24df") if not hot else g.GOLD, true, -1., true)
	g.draw_arc(p, 19., 0., TAU, 48, g.GOLD, 1.2, true)
	g.draw_arc(p, 23., -.72 * PI, -.28 * PI, 22, g.BRASS, 1., true)
	g.rhombus(p - Vector2(0, 23), 2.8, g.GOLD)
	var direction := "play" if a.reel.direction > 0 else "reverse"
	g.symbol("pause" if playing else direction, p, g.INK if hot else g.PAPER, .78)
	var clock_hot = g.register(Rect2(p + Vector2(27., -23.), Vector2(141., 46.)), "moments")
	g.word(a.book.stamp(t), p.x + 36., p.y, 24, g.GOLD if clock_hot else g.PAPER, g.roman, 0, -1., true)
	var speed = str(a.reel.SPEEDS[a.reel.speed]).trim_suffix(".0")
	if not unfolded and (a.reel.speed != 3 or a.reel.direction < 0):
		var rate = ("−" if a.reel.direction < 0 else "") + speed + "×"
		g.word(rate, p.x + 121., p.y, 15, g.GOLD, g.sans, 0, -1., true)
	if unfolded:
		g.word("时刻与书签   T" if clock_hot else "累计时长", p.x + 37., p.y - 28., 13, g.GOLD, g.sans, 0, -1., true)


func _strip(g, a, t: float):
	var width: float = minf(1270., g.w - 466.)
	var start: float = (g.w - width) * .5
	var end: float = start + width
	var y: float = g.h - 49.
	g.register(Rect2(start - 16., y - 40., width + 32., 83.), "block")
	g.medallion("prev", "prev", Vector2(start + 21., y), 20.)
	g.medallion("next", "next", Vector2(start + 67., y), 20.)
	g.track = Rect2(start + 112., y - 20., width - 457., 40.)
	if _duration == 0.:
		_duration = a.recording.duration
	# 滚轮以指针下的时刻为中心。播放驶出窗口时才跟进，拖动中不改变范围。
	if not a.keys.scrubbing() and not g.track.has_point(g.cursor) and (t < _start or t > _start + _duration):
		_start = clampf(t - .5 * _duration, 0., a.recording.duration - _duration)
	_ruler(g, a, t, y)
	g.button(Rect2(end - 326., y - 22., 67., 44.), "倒放", "reverse", a.reel.direction < 0, 15 if Lang.en else 16, false)
	g.button(Rect2(end - 254., y - 22., 43., 44.), "−", "speed-", false, 22, false)
	var speed = str(a.reel.SPEEDS[a.reel.speed]).trim_suffix(".0")
	g.word(speed + "×", end - 173., y, 16, g.GOLD, g.sans, 1)
	g.button(Rect2(end - 135., y - 22., 43., 44.), "+", "speed+", false, 22, false)
	g.edge(Vector2(end - 81., y - 12.), Vector2(end - 81., y + 12.), g.RULE)
	var text := "观察" if a.reel.film else "放映"
	var switch_width := 114. if Lang.en else 68.
	g.button(Rect2(end - 71., y - 22., switch_width, 44.), text, "director", a.reel.film, 16 if Lang.en else 17, false)
	g.button(Rect2(g.w - 173., y - 22., 140., 44.), "收藏镜头    B", "bookmark", false, 15, false)


func _ruler(g, a, t: float, y: float):
	var track: Rect2 = g.track
	var hovering = g.register(track, "scrub")
	var x := track.position.x
	var length := track.size.x
	var head := Vector2(x + length * clampf((t - _start) / _duration, 0., 1.), y)
	g.edge(Vector2(x, y), Vector2(track.end.x, y), Color("96a29dbd"), 1.6)
	g.edge(Vector2(x, y), head, g.GOLD, 2.)
	for i in 7:
		var frac := i / 6. if _zoom else i * 86400. / _duration
		var at_x := x + length * frac
		var pos := Vector2(at_x, y)
		g.edge(pos - Vector2(0., 8.), pos + Vector2(0., 7.), g.BRASS)
		var text = Lang.text("第 %d 日") % (i + 1) if not _zoom else a.book.stamp(_start + frac * _duration)
		g.word(text, at_x, y + 23., 13, g.TEXT, g.sans, 1)
	for stamp in a.book.serial:
		var f: float = (stamp - _start) / _duration
		if f >= 0. and f <= 1.:
			g.rhombus(Vector2(x + length * f, y), 3.5, g.BRASS if stamp > t else g.GOLD)
	for mark in a.reading.marks:
		var f: float = (mark.time - _start) / _duration
		if f >= 0. and f <= 1.:
			g.rhombus(Vector2(x + length * f, y - 10.), 3., g.PAPER, false)
	if t >= _start and t <= _start + _duration:
		g.rhombus(head, 8., g.GOLD)
		g.rhombus(head, 4., g.INK)
		g.rhombus(head, 2., g.GOLD)
	if hovering or a.keys.scrubbing():
		var pos := Vector2(clampf(g.cursor.x, x, track.end.x), y)
		g.edge(pos, pos - Vector2(0, 20), g.PAPER)
		var sec := at(track, pos.x)
		var hint = a.book.stamp(sec) + ":%02d" % (floori(sec) % 60)
		hint += "     " + Lang.text(LABELS[_zoom]) + "    ·    " + Lang.text("滚轮缩放")
		if _zoom:
			hint += "    " + Lang.text("右键复原")
		var width := maxf(356., g.sans.get_string_size(hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x + 30.)
		var label := Rect2(pos.x - width * .5, y - 65., width, 39.)
		if Lang.en:
			label.position.x = maxf(label.position.x, 183.)
		g.cartouche(label, g.BG, g.RULE, 4.)
		g.mid(hint, label.get_center(), 15, g.PAPER)
	elif _zoom:
		var hint := Lang.text(LABELS[_zoom]) + "    ·    " + Lang.text("右键复原")
		g.word(hint, track.get_center().x, y - 24., 14, g.GOLD, g.sans, 1)
