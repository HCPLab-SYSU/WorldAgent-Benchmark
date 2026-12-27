extends RefCounted
## 窗口、鼠标和键盘共用同一组可见选项和逻辑坐标。
const Lang = preload("res://locale/language.gd")
const PAGES := ["显示与画质", "渲染细节", "声音与字幕", "游玩偏好", "操作指南"]
const LEVELS := ["低", "中", "高"]
const FRAME := Vector2(1360., 784.)
const SOFT := Color("98afae")
const LINE := Color("90aea637")
const HONEY := Color("e4c491")
const WELL := Color("0a161d")
const BASE := Color("12232b")
var rows := []
var sliders := {}
var _origin := Vector2.ZERO
var _k := 1.
var _line := 0
var _spacing := 0.
var _focus := -1
var _selected := false


func _at(x: float, y: float) -> Vector2:
	return _origin + Vector2(x, y) * _k


func _box(x: float, y: float, w: float, h: float) -> Rect2:
	return Rect2(_at(x, y), Vector2(w, h) * _k)


func _fit(font: Font, label: String, size: float, width: float) -> int:
	var text := Lang.text(label)
	var fs := roundi(size * _k)
	while fs > 12 and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > width:
		fs -= 1
	return fs


func _text(g, label: String, x: float, y: float, size: float, color: Color, width: float, align := 0, serif := false):
	var font: Font = g.song if serif else g.sans
	var pos := _at(x, y)
	g.word(label, pos.x, pos.y, _fit(font, label, size, width * _k), color, font, align)


func draw(g, a):
	_k = minf(g.w / 1600., g.h / 900.)
	_origin = (Vector2(g.w, g.h) - FRAME * _k) * .5
	var rect := Rect2(_origin, FRAME * _k)
	var o = a.options
	_focus = o.row
	rows.clear()
	sliders.clear()
	_line = 0
	g.register(Rect2(0, 0, g.w, g.h), "close")
	g.draw_rect(Rect2(0, 0, g.w, g.h), Color("050d16be"))
	g.register(rect, "block")
	g.cartouche(rect.grow(6. * _k), Color("02080c75"), Color.TRANSPARENT, 22. * _k)
	g.cartouche(rect, Color("0c1b23fb"), g.BRASS, 15. * _k)
	g.cartouche(rect.grow(-7. * _k), Color.TRANSPARENT, Color("bd96605b"), 11. * _k)
	g.draw_rect(_box(310., 101., 1035., 584.), Color("152832a4"))
	g.fade(_box(20., 20., 1320., 80.), Color("3d625b38"), Vector2.ZERO, Vector2(1., 0.))
	g.crest(_at(71., 58.), 27. * _k)
	_text(g, "设置与操作", 126., 57., 32., g.PAPER, 427., 0, true)
	var win: Vector2i = a.get_window().size
	var status := "%d × %d" % [win.x, win.y]
	if DisplayServer.get_name() != "headless":
		status += "     ·     %d Hz" % roundi(a.display.refresh_rate())
	_text(g, status, 1246., 43., 18., g.GOLD, 505., 2)
	_text(g, RenderingServer.get_video_adapter_name(), 1246., 73., 15., SOFT, 590., 2)
	g.medallion("close", "close", _at(1302., 57.), 23. * _k)
	for edge_y in [100., 686.]:
		g.edge(_at(29., edge_y), _at(1331., edge_y), g.RULE)
		g.rhombus(_at(310., edge_y), 4.5 * _k, g.BRASS)
	g.edge(_at(310., 106.), _at(310., 680.), Color("bd966064"))
	_nav(g, o.page)
	match o.page:
		0: _display(g, a)
		1: _details(g, a)
		2: _audio(g, a)
		3: _play(g, a)
		4: _guide(g, a)
	_footer(g, a)
	if not a.display.previous.is_empty():
		_confirm(g, a)


func _nav(g, page: int):
	for i in PAGES.size():
		var y := 162. + i * 70.
		var rect := _box(30., y - 30., 262., 60.)
		var hot: bool = g.register(rect, "options/%d" % i)
		var selected := i == page
		var color: Color = g.GOLD if selected or hot else g.TEXT
		if selected or hot:
			g.cartouche(rect, Color("283c3d") if selected else g.GLOW, Color("aa8c594f"), 6. * _k)
		if selected:
			g.draw_rect(_box(30., y - 22., 3., 44.), g.GOLD)
			g.rhombus(_at(271., y), 4. * _k, g.GOLD)
		_icon(g, i, _at(66., y), color)
		_text(g, PAGES[i], 99., y, 21., color, 161.)
	_manor(g)
	var hot: bool = g.register(_box(45., 616., 235., 50.), "credits")
	_text(g, "制作与致谢", 163., 640., 18., g.GOLD if hot else g.MUTE, 205., 1, true)
	if hot:
		g.flour(_at(163., 663.), 64. * _k)


func _icon(g, i: int, p: Vector2, color: Color):
	var s := _k
	match i:
		0:
			g.draw_rect(Rect2(p + Vector2(-14., -11.) * s, Vector2(28., 18.) * s), color, false, 1.6 * s)
			g.edge(p + Vector2.DOWN * 7. * s, p + Vector2.DOWN * 12. * s, color, 1.5 * s)
			g.edge(p + Vector2(-8., 12.) * s, p + Vector2(8., 12.) * s, color, 1.5 * s)
		1:
			for j in [-1, 0, 1]:
				var x: Vector2 = p + Vector2.RIGHT * (j * 10. * s)
				g.edge(x + Vector2.UP * 13. * s, x + Vector2.DOWN * 13. * s, color, 1.5 * s)
				g.rhombus(x + Vector2.DOWN * (5. if j == 0 else -4.) * s, 4. * s, color)
		2:
			g.symbol("sound", p, color, s * 1.32)
			g.draw_arc(p, 14. * s, -.81, .81, 17, color, 1.5 * s, true)
		3:
			g.draw_arc(p, 12. * s, 0., TAU, 32, color, 1.25 * s, true)
			for side in [-1, 1]:
				var v: Vector2 = Vector2(6., -15.) * side * s
				g.edge(p + v, p + v.orthogonal() * .23, color, 1.5 * s)
				g.edge(p + v, p - v.orthogonal() * .23, color, 1.5 * s)
		4:
			for side in [-1, 1]:
				var u := Vector2(side * 13., -3.) * s
				g.draw_polyline(PackedVector2Array([p - Vector2.DOWN * 8. * s,
					p + u - Vector2.DOWN * 8. * s, p + u + Vector2.DOWN * 11. * s,
					p + Vector2.DOWN * 11. * s, p - Vector2.DOWN * 8. * s]), color, 1.5 * s, true)


func _manor(g):
	# 黄铜线刻的屋脊与窗灯。
	var ink := Color("a68c618a")
	var shade := Color("93866b74")
	var base := _at(162., 588.)
	g.draw_arc(base + Vector2(35., -50.) * _k, 30. * _k, 3.43, 5.99, 38, shade, 1.1, true)
	for side in [-1, 1]:
		var roof := PackedVector2Array()
		for p in [Vector2(0, -71), Vector2(26, -48), Vector2(48, -48), Vector2(48, -54),
				Vector2(66, -54), Vector2(66, -43), Vector2(76, -30), Vector2(70, -30), Vector2(70, 0)]:
			roof.append(base + Vector2(p.x * side, p.y) * _k)
		g.draw_polyline(roof, ink, 1.4 * _k, true)
		for x in [21, 51, 64]:
			var p := base + Vector2(side * x, 0.) * _k
			g.edge(p, p + Vector2.UP * (47. if x == 21 else 29.) * _k, shade)
		for x in [10, 31, 41, 57]:
			for y in [-10., -25.]:
				g.draw_rect(Rect2(base + Vector2(side * x - 1.8, y - 3.) * _k, Vector2(3.6, 6.) * _k), ink)
		g.edge(base + Vector2(side * 21., -30.) * _k, base + Vector2(side * 70., -30.) * _k, ink)
		g.edge(base + Vector2(side * 21., -41.) * _k, base + Vector2(-side * 21., -41.) * _k, ink)
		g.rhombus(base + Vector2(side * 95., -47.) * _k, 2. * _k, ink)
	g.rhombus(base + Vector2.UP * 53. * _k, 5. * _k, ink, false)
	g.flour(base, 106. * _k, ink)


func _begin(count: int):
	_spacing = 558. / count


func _row(g, label: String, hint: String, enabled := true) -> Rect2:
	var y := 114. + (_line + .5) * _spacing
	_selected = enabled and _focus == rows.size()
	if _selected:
		g.draw_rect(_box(323., y - _spacing * .47, 1000., _spacing * .94), Color("b6995e15"))
		g.rhombus(_at(338., y), 4. * _k, g.GOLD)
	if _line:
		g.edge(_at(353., y - .5 * _spacing), _at(1309., y - .5 * _spacing), LINE)
	_line += 1
	_text(g, label, 354., y - (13. if hint else 0.), 22., g.GOLD if _selected else g.PAPER, 392.)
	if hint:
		_text(g, hint, 354., y + 17., 16., SOFT, 399.)
	return _box(774., y - 23., 533., 46.)


func _choice(g, rect: Rect2, code: String, label: String, selected: bool, fs := 18.):
	var hot: bool = g.register(rect, code)
	if selected:
		g.cartouche(rect, g.PAPER if hot else HONEY, g.GOLD, 4. * _k)
	elif hot:
		g.cartouche(rect, Color("334644"), g.BRASS, 4. * _k)
	else:
		g.cartouche(rect, WELL, Color("68827c80"), 4. * _k)
	var color: Color = g.INK if selected else (g.GOLD if hot else g.TEXT)
	g.mid(label, rect.get_center(), _fit(g.sans, label, fs, rect.size.x - 14. * _k), color)


func _segments(g, box: Rect2, id: String, labels: Array, values: Array, value: int):
	var step := (box.size.x + 5. * _k) / labels.size()
	var at := values.find(value)
	var actions := []
	for i in labels.size():
		var rect := Rect2(box.position + Vector2.RIGHT * i * step, Vector2(step - 5. * _k, box.size.y))
		var code := id + "/" + str(values[i])
		_choice(g, rect, code, str(labels[i]), i == at)
		actions.append(code)
	rows.append([actions[posmod(at - 1, actions.size())], actions[(at + 1) % actions.size()],
		actions[(at + 1) % actions.size()]])


func _switch(g, box: Rect2, id: String, value: bool):
	var rect := Rect2(box.end - Vector2(144., 46.) * _k, Vector2(144., 46.) * _k)
	_choice(g, rect, id, "开启" if value else "关闭", value)
	rows.append([id, id, id])


func _stepper(g, box: Rect2, label: String, prev: String, next: String):
	if prev or next:
		var size := Vector2(61., 46.) * _k
		for i in 2:
			var rect := Rect2(box.end - size if i else box.position, size)
			var key := next if i else prev
			var sign := "+" if i else "−"
			if key:
				_choice(g, rect, key, sign, false, 24.)
			else:
				g.mid(sign, rect.get_center(), roundi(24. * _k), Color("566563"))
		rows.append([prev, next, next if next else prev])
	g.mid(label, box.get_center(), roundi(21. * _k), g.PAPER if prev or next else g.MUTE)


func _slider(g, box: Rect2, id: String, amount: int, toggle := "", enabled := true):
	var inset := 115. if toggle else 6.
	if toggle:
		_choice(g, Rect2(box.position, Vector2(87., 46.) * _k), toggle, "开启" if enabled else "关闭", enabled)
	var track := Rect2(box.position + Vector2.RIGHT * inset * _k, Vector2(box.size.x - (inset + 87.) * _k, box.size.y))
	sliders[id] = track
	var hot: bool = g.register(track.grow(6. * _k), id)
	var start := Vector2(track.position.x, track.get_center().y)
	var end := Vector2(track.end.x, start.y)
	var u := (amount - 40.) / 160. if id == "look" else amount / 100.
	var pos := start.lerp(end, u)
	var tint: Color = g.GOLD if enabled or hot else SOFT
	g.edge(start, end, Color("466060"), 3. * _k)
	g.edge(start, pos, tint, 3. * _k)
	g.rhombus(pos, (10. if hot else 8.) * _k, tint)
	g.rhombus(pos, 3. * _k, g.INK)
	g.word(str(amount) + "%", box.end.x, pos.y, roundi(18. * _k), tint, g.sans, 2)
	rows.append([id + "/" + str(amount - 5), id + "/" + str(amount + 5), toggle if toggle else "look/100"])


func _display(g, a):
	var d = a.display
	var v = a.video
	var screen_count := DisplayServer.get_screen_count()
	var size: Vector2i = a.get_window().size
	var canvas: Vector2 = Vector2(size)
	if a.get_window().content_scale_aspect == Window.CONTENT_SCALE_ASPECT_KEEP:
		canvas = a.get_viewport().get_texture().get_size()
	var scaled := Vector2i(canvas * (v.scale * .01))
	_begin(7 if screen_count > 1 else 6)
	_segments(g, _row(g, "显示模式", "F11  /  Alt + Enter"), "mode",
		["窗口", "无边框全屏", "独占全屏"], d.MODES, d.mode)
	if screen_count > 1:
		_stepper(g, _row(g, "显示器", "将游戏移到另一块屏幕"), "%d  /  %d" % [d.monitor + 1, screen_count],
			"monitor/-1", "monitor/1")
	var windowed: bool = d.mode == Window.MODE_WINDOWED
	var note := "可直接拖动窗口边缘调整大小" if windowed else "全屏沿用桌面分辨率"
	_stepper(g, _row(g, "窗口大小" if windowed else "屏幕分辨率", note, windowed),
		"%d  ×  %d" % [size.x, size.y], "size/-1" if windowed and d.neighbor(size, -1) != size else "",
		"size/1" if windowed and d.neighbor(size, 1) != size else "")
	var hints := ["降低渲染分辨率，保留场景与人物细节", "原生分辨率，保留间接光与精细阴影", "提高内部渲染分辨率，适合近景拍摄",
		"保留环境遮蔽，降低阴影和雾的开销"]
	var custom: bool = v.customized(a.quality)
	_segments(g, _row(g, "画质预设", "已自定义，选择预设可重新应用" if custom else hints[a.quality]),
		"quality", ["轻量", "均衡", "精细", "典藏"], [0, 3, 1, 2], -1 if custom else a.quality)
	var index: int = v.SCALES.find(v.scale)
	var label := "%d%%    ·    %d × %d" % [v.scale, scaled.x, scaled.y]
	_stepper(g, _row(g, "渲染比例", "仅缩放三维场景，界面和文字保持清晰"), label,
		"scale/%d" % v.SCALES[index - 1] if index > 0 else "",
		"scale/%d" % v.SCALES[index + 1] if index + 1 < v.SCALES.size() else "")
	var sync_hint := "按显示器刷新节奏显示画面"
	if a.sync_mode == DisplayServer.VSYNC_MAILBOX:
		sync_hint = "每次刷新显示最新一帧，减少转向时的等待"
	elif a.sync_mode == DisplayServer.VSYNC_DISABLED:
		sync_hint = "不等待刷新，快速转向时画面可能撕裂"
	_segments(g, _row(g, "垂直同步", sync_hint), "sync", ["快速", "标准", "关闭"],
		[DisplayServer.VSYNC_MAILBOX, DisplayServer.VSYNC_ENABLED, DisplayServer.VSYNC_DISABLED], a.sync_mode)
	_segments(g, _row(g, "帧率上限", "用于观察和行走，剧情与菜单上限 30 帧"), "cap",
		[30, 60, 90, 120, 144, "%d Hz" % clampi(roundi(d.refresh_rate()), 30, 240)], v.CAPS, v.cap)


func _details(g, a):
	_begin(7)
	var v = a.video
	_segments(g, _row(g, "抗锯齿", "倍数越高，轮廓越平滑，显存开销越大"), "aa",
		["关闭", "FXAA", "2× + FXAA", "4× MSAA"], [0, 1, 2, 3], v.aa)
	_segments(g, _row(g, "阴影质量", "影响人物与陈设的阴影精度"), "shadows", LEVELS, [0, 1, 2], v.shadows)
	_segments(g, _row(g, "体积雾精度", "影响雪夜和窗边光束的细腻程度"), "fog", LEVELS, [0, 1, 2], v.fog)
	_switch(g, _row(g, "环境遮蔽", "SSAO    ·    增强物体接触处的层次"), "ao", v.ao)
	_switch(g, _row(g, "间接光照", "SSIL    ·    模拟室内反射光，开销较高"), "indirect", v.indirect)
	_switch(g, _row(g, "显示帧率", "F3    ·    显示实际帧率与渲染比例"), "meter", v.meter)
	var hint := "入场时缩小服装和家具贴图，保留人脸与物证"
	if a.world_ready and v.compact_textures != a.stage.compact_textures:
		hint = "场景已载入，更改将在下次启动时生效"
	_switch(g, _row(g, "节省纹理内存", hint), "compact_textures", v.compact_textures)


func _audio(g, a):
	_begin(7)
	var p = a.prefs
	_slider(g, _row(g, "总音量", "M    ·    快速静音或恢复"), "volume", roundi(a.volume * 100.), "sound", not a.muted)
	_slider(g, _row(g, "音乐", "庄园夜曲与剧情配乐"), "music_gain", p.music_level, "music", a.music)
	_slider(g, _row(g, "剧情配音", "V    ·    放映时开关人声"), "voice_gain", p.voice_level, "voice", a.feature.voiced)
	_segments(g, _row(g, "界面与字幕", "F6    ·    切换语言"), "ui_lang", ["中文", "English"], [0, 1], int(Lang.en))
	_segments(g, _row(g, "配音语言", "F7    ·    切换声道"), "voice_lang",
		["跟随界面", "中文配音", "英文配音"], [0, 1, 2], Lang.audio_mode)
	_switch(g, _row(g, "剧情字幕", "C    ·    放映时开关字幕"), "captions", a.feature.captions)
	_segments(g, _row(g, "字幕大小", ""), "text", ["100%", "115%", "130%"], [100, 115, 130], p.text_size)
	_text(g, "雪落在庄园的窗台上。", 485., 632., 19. * p.text_size * .01, g.GOLD, 275.)


func _play(g, a):
	_begin(6)
	var p = a.prefs
	_slider(g, _row(g, "视角灵敏度", "拖动鼠标环视，平移速度保持不变"), "look", p.sensitivity)
	_switch(g, _row(g, "反转纵向视角", "上下拖动时反转镜头方向"), "invert", p.invert_y)
	_switch(g, _row(g, "默认快走", "按住 Shift 临时切换快慢"), "fast", p.fast_walk)
	_switch(g, _row(g, "切到后台时暂停", "暂停剧情和游览，切回时恢复原状态"), "away", p.pause_away)
	_switch(g, _row(g, "静止时节能", "停留在静态观察或面板时降至 15 帧"), "economy", a.video.economy)
	_segments(g, _row(g, "剧情画幅", "可铺满屏幕或保留原始画幅"), "aspect",
		["自适应", "16 ∶ 9"], [0, 1], int(a.video.film_frame))


func _guide(g, a):
	var index: int = a.options.guide
	_segments(g, _box(351., 128., 955., 47.), "guide", ["剧情放映", "观察与游览", "会客室试走"], [0, 1, 2], index)
	var archive = a.panel.archive
	var keys: Array = archive.STORY_KEYS.duplicate()
	keys.append_array([["G", "打开章节图谱，放映时可回看已完成章节"],
		["Home  /  End", "从头放映或跳到片尾"], ["PgUp  /  PgDn", "上一章或下一章"],
		["F1  /  F3  /  M", "设置、帧率与静音"]])
	if index == 1:
		keys = archive.HOW.duplicate()
		if a.prefs.fast_walk:
			keys[1] = ["WASD  /  Shift", "移动，按住 Shift 放慢"]
	elif index == 2:
		keys = [["WASD", "移动，也可单击地面前往"], ["Shift", "按住 Shift 临时切换快慢"],
			["拖动鼠标", "环视会客室"], ["2", "切换远近视角"], ["E", "与人物或陈设互动"],
			["1  /  2", "对话中选择回答"], ["Esc", "离开对话或返回主菜单"],
			["Backspace", "结束试走，返回观察"], ["F1  /  F3  /  M", "设置、帧率与静音"]]
	var height := 459. / keys.size()
	for i in keys.size():
		var y := 197. + (i + .5) * height
		if i:
			g.edge(_at(354., y - .5 * height), _at(1308., y - .5 * height), LINE)
		_text(g, keys[i][0], 364., y, 18., g.GOLD, 292.)
		_text(g, keys[i][1], 677., y, 18., g.TEXT, 627.)


func _footer(g, a):
	var o = a.options
	var hint := "Tab  切换分类      ↑ ↓  选择      ← →  调整      Enter  切换"
	if o.page == 4:
		hint = "← →  切换指南      F11  /  Alt + Enter  切换全屏"
	if a.prefs.failed:
		hint = "设置未能保存"
	_text(g, hint, 51., 734., 17., Color("ffb49d") if a.prefs.failed else g.MUTE, 763.)
	if o.page != 4:
		var pending: bool = o.reset_until > Time.get_ticks_msec()
		_choice(g, _box(860., 709., 222., 49.), "reset", "再次点击确认" if pending else "恢复本页默认  R", pending)
	_choice(g, _box(1102., 709., 205., 49.), "close", "完成    Esc", true, 19.)


func _confirm(g, a):
	g.hits.clear()
	rows.clear()
	sliders.clear()
	g.register(Rect2(0, 0, g.w, g.h), "block")
	g.draw_rect(Rect2(0, 0, g.w, g.h), Color("060e17e6"))
	g.cartouche(_box(351., 245., 658., 294.), BASE, g.GOLD, 12. * _k)
	g.cartouche(_box(359., 253., 642., 278.), Color.TRANSPARENT, g.RULE, 9. * _k)
	_text(g, "保留新的显示设置？", 680., 308., 29., g.PAPER, 587., 1, true)
	var sec := ceili(a.display.remaining_ms() / 1000.)
	_text(g, Lang.text("%d 秒后自动恢复之前的显示模式") % sec, 680., 366., 19., g.TEXT, 584., 1)
	var t: float = a.display.remaining_ms() / float(a.display.PREVIEW_MS)
	g.edge(_at(419., 410.), _at(941., 410.), LINE, 2. * _k)
	g.edge(_at(419., 410.), _at(419. + 522. * t, 410.), g.GOLD, 2. * _k)
	g.rhombus(_at(419. + 522. * t, 410.), 4. * _k, g.GOLD)
	_choice(g, _box(419., 443., 249., 51.), "revert", "恢复    Esc", false, 19.)
	_choice(g, _box(692., 443., 249., 51.), "keep", "保留    Enter", true, 19.)
