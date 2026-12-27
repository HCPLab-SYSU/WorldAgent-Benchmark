extends RefCounted
## 演出控件固定在画面边缘，翻句与换机位不会移动操作目标。
const Lang = preload("res://locale/language.gd")
const EN = {
	"对白   L": "Log   L", "查看已读台词": "Review dialogue you have read",
	"自动   A": "Auto   A", "逐句   A": "Manual   A",
	"切换自动翻页和手动逐句": "Switch between automatic and manual playback",
	"跳过本段": "Skip scene", "跳到本次调查的下一步，不会跳过需要你作出的决定": "Skip to the next step. You still make every decision.",
	"更多": "More", "收起": "Less", "更多 · 已暂停": "More · Paused",
	"声音、播放控制与案卷": "Sound, playback and case notes", "切换游戏声音": "Toggle game audio",
	"菜单   Esc": "Menu   Esc", "返回   Esc": "Back   Esc", "打开调查菜单": "Open the investigation menu",
	"案卷   J": "Notes   J", "翻阅已归档的证据": "Review collected evidence",
	"静音": "Mute", "开声音": "Unmute", "切换游戏声音   M": "Toggle game audio   M",
	"朗读": "Read aloud", "关闭朗读": "Stop reading", "系统中文朗读   V": "Read aloud in Chinese   V",
	"调整自动阅读速度，从下一句生效": "Change the playback speed from the next line",
	"暂停   P": "Pause   P", "继续   P": "Resume   P", "暂停本句动作、声音与自动播放": "Pause the scene, audio and autoplay",
	"上一句   ←": "Prev   ←", "回到上一句   ←": "Previous line   ←",
	"继续": "Continue", "继续   空格 / 回车 / →": "Continue   Space / Enter / →",
	"翻开本章": "Open chapter", "下一句": "Next", "结束回读": "End replay",
	"走向终章": "Finale", "开始调查": "Investigate", "整理结论": "Review", "准备陈述": "Prepare case", "继续调查": "Continue",
	"对白手记": "Dialogue log", "点选已读的句子可从当处继续。只重放现场，不重复调查。": "Choose a line to replay the scene. Your investigation stays unchanged.",
	"重读本句": "Replay line", "从此处读": "Start here", "合上手记    L": "Close log    L",
	"旁白": "Narrator", "遗留的文字": "Written note"
}
var strip: HBoxContainer
var muted := false
var nav := {}
var _action: Callable
var _layer: Control
var _kit
var _print
var _last_key := []
var _extras: PanelContainer
var _paused := false
var _labels := {}


func _ui(text: String) -> String:
	return EN.get(text, text) if Lang.en else text


func build(u, layer: Control, page, action: Callable):
	_kit = u
	_layer = layer
	_print = page
	_action = action
	strip = u.row(layer, 7)
	strip.alignment = BoxContainer.ALIGNMENT_END
	strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	strip.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	strip.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_button(strip, "log", "对白   L", "查看已读台词")
	_button(strip, "auto", "自动   A", "切换自动翻页和手动逐句")
	_button(strip, "skip", "跳过本段", "跳到本次调查的下一步，不会跳过需要你作出的决定")
	_button(strip, "more", "更多", "声音、播放控制与案卷")
	_button(strip, "menu", "菜单   Esc", "打开调查菜单")
	_extras = PanelContainer.new()
	layer.add_child(_extras)
	_extras.hide()
	_extras.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_extras.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_extras.add_theme_stylebox_override("panel", u.skin(Color("0c2027f5"), u.RULE, 6, 6))
	var tools: HBoxContainer = u.row(_extras, 4)
	_button(tools, "journal", "案卷   J", "翻阅已归档的证据")
	_button(tools, "audio", "静音", "切换游戏声音   M")
	_button(tools, "voice", "朗读", "系统中文朗读   V")
	_button(tools, "speed", "1.0×", "调整自动阅读速度，从下一句生效")
	_button(tools, "pause", "暂停   P", "暂停本句动作、声音与自动播放")
	_button(layer, "prev", "上一句   ←", "回到上一句   ←", "line")
	_button(layer, "next", "继续", "继续   空格 / 回车 / →", "gold")
	layer.resized.connect(_layout)
	_layout()


func _press(id: String):
	if id == "more":
		_expand(not _extras.visible)
		return
	if id not in ["audio", "voice", "speed", "pause"]:
		_expand(false)
	_action.call(id)


func _expand(open: bool):
	_extras.visible = open
	nav.more.text = _ui("收起" if open else ("更多 · 已暂停" if _paused else "更多"))
	_toggle("more", open)


func _button(parent: Control, id: String, caption: String, tip: String, style := "quiet"):
	_labels[id] = [caption, tip]
	var button: Button = _kit.btn(parent, _ui(caption), _press.bind(id), style, "film_" + id)
	button.tooltip_text = _ui(tip)
	button.focus_mode = Control.FOCUS_NONE
	if style == "quiet":
		# Snow, lamplight and sheet music can move behind the top bar.
		button.add_theme_color_override("font_color", _kit.TEXT)
		button.add_theme_color_override("font_outline_color", Color("081117d9"))
		button.add_theme_constant_override("outline_size", 4)
	nav[id] = button


func _layout():
	if not is_instance_valid(_layer):
		return
	var k: float = _print.k
	var card: bool = _print.card
	var main := _layer.size
	var height := maxf(46., roundf(47 * k))
	var fs := roundi(clampf(18. * k, 17., 24.))
	strip.offset_top = 23. * k
	strip.offset_bottom = 23. * k + height
	strip.offset_left = -1110. * k
	strip.offset_right = -27. * k
	_extras.offset_top = strip.offset_bottom + 6.
	_extras.offset_bottom = _extras.offset_top + height + 12.
	_extras.offset_right = strip.offset_right
	_extras.offset_left = strip.offset_right - _extras.get_combined_minimum_size().x
	for button in nav.values():
		button.add_theme_font_size_override("font_size", fs)
	var y := main.y - 44. * k - height * .5
	var left := main.x * .5 - 505. * k
	var right := main.x * .5 + 505. * k
	_kit.place(nav.prev, Rect2(left, y, 158. * k, height))
	if card:
		_kit.place(nav.next, Rect2(main.x * .5 - 129. * k, main.y * .5 + 251. * k, 258. * k, 59. * k))
	else:
		_kit.place(nav.next, Rect2(right - 202. * k, y, 202. * k, height))


func _toggle(id: String, on: bool):
	var b: Button = nav[id]
	b.add_theme_color_override("font_color", _kit.GOLD if on else _kit.TEXT)
	b.add_theme_stylebox_override("normal", _kit.skin(Color("193336d9") if on else Color.TRANSPARENT, _kit.RULE if on else Color.TRANSPARENT, 9, 4))


func sync(state, speech, next_label: String, is_muted: bool):
	muted = is_muted
	var can_speak: bool = speech.narration_available()
	var enabled: bool = speech.narration_enabled
	var key := [state.card, state.auto, state.rate, state.paused, state.index, can_speak, enabled, next_label, muted, state.reread, Lang.en]
	if _last_key == key:
		return
	_paused = state.paused
	if not _last_key.is_empty() and _last_key.back() != Lang.en:
		for id in _labels:
			nav[id].text = _ui(_labels[id][0])
			nav[id].tooltip_text = _ui(_labels[id][1])
	if not _last_key.is_empty() and _last_key[0] != state.card:
		_expand(false)
	_last_key = key
	for id in ["log", "journal", "auto", "pause", "prev"]:
		nav[id].visible = not state.card
	nav.audio.text = _ui("开声音" if muted else "静音")
	nav.more.tooltip_text = _ui("切换游戏声音" if state.card else "声音、播放控制与案卷")
	nav.more.text = _ui("收起" if _extras.visible else ("更多 · 已暂停" if _paused else "更多"))
	nav.menu.text = _ui("返回   Esc" if state.reread else "菜单   Esc")
	nav.voice.visible = can_speak and not state.card
	nav.speed.visible = state.auto and not state.card
	nav.speed.text = str(state.rate) + "×"
	nav.voice.text = _ui("关闭朗读" if enabled else "朗读")
	nav.auto.text = _ui("逐句   A" if state.auto else "自动   A")
	nav.pause.text = _ui("继续   P" if state.paused else "暂停   P")
	if Lang.en and _paused:
		nav.pause.tooltip_text = "Resume the scene, audio and autoplay"
	else:
		nav.pause.tooltip_text = _ui(_labels.pause[1])
	nav.prev.disabled = state.index <= 0
	nav.next.text = (_ui("翻开本章") + "      →" if state.card else _ui(next_label) + "    →")
	nav.skip.text = _ui("结束回读" if state.reread else "跳过本段")
	_toggle("auto", state.auto)
	_toggle("audio", muted)
	_toggle("voice", enabled)
	_toggle("pause", state.paused)
	_layout()


func transcript(d, state, label: String, action: Callable) -> Control:
	var a = d.ui
	var cover := Control.new()
	cover.mouse_filter = Control.MOUSE_FILTER_STOP
	_layer.add_child(cover)
	a.full(cover)
	var box = a.page(cover, _ui("对白手记"), label, 1180., 790.)
	var line = a.row(box)
	a.label(line, _ui("点选已读的句子可从当处继续。只重放现场，不重复调查。"), 18, a.MUTED)
	a.heading(line, "%02d / %02d" % [state.index + 1, state.lines.size()], 20)
	var scroll = a.scroll(box)
	var selected
	for i in state.furthest + 1:
		var beat: Dictionary = state.lines[i]
		var here: bool = state.index == i
		var item = a.box(scroll, "gold" if here else "panel", 16)
		var row = a.row(item, 16)
		var person := _ui(state.line_name(d, beat, true))
		var who = a.heading(row, "%02d   %s" % [i + 1, person], 21, a.GOLD if here else a.TEXT)
		who.custom_minimum_size.x = 176.
		a.label(row, beat.text, 20)
		var jump = a.btn(row, _ui("重读本句" if here else "从此处读"), action.bind("seek", i), "gold" if here else "line", "film_seek_%d" % i)
		jump.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		if here:
			selected = item.get_parent()
	var footer = a.row(box)
	a.spacer(footer)
	a.btn(footer, _ui("合上手记    L"), action.bind("return", 0), "line", "film_log_back")
	if selected:
		_reveal(scroll.get_parent(), selected)
	return cover


func _reveal(scroller: ScrollContainer, here: Control):
	# Nested containers settle one frame after the paragraph widths are known.
	await scroller.get_tree().process_frame
	if not is_instance_valid(scroller) or not scroller.is_inside_tree():
		return
	await scroller.get_tree().process_frame
	if is_instance_valid(scroller) and is_instance_valid(here) and scroller.is_inside_tree():
		scroller.ensure_control_visible(here)
