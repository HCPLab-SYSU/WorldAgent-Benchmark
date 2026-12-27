extends RefCounted
## Player-authored draft. Only the kernel decides which combination is persuasive.
const Brief = preload("res://detective/short/brief.gd")
const TITLES = {
	"suspect": "被指认人", "motive": "作案动机", "method": "作案手段",
	"window": "作案时段", "disposition": "结案处置"
}
const OPTIONS = {
	"motive": {"inheritance": "争夺遗产", "royalties": "掩盖冒领版税", "revenge": "报复旧怨"},
	"method": {"weapon": "以重物袭击", "fall": "伪造坠落", "swap": "交接时调换药杯"},
	"window": {"1600": "16:00–16:10", "1650": "16:50–17:00", "1730": "17:30–17:40"}
}
var _key := ""
var _draft: Dictionary
var _options: Dictionary
var _buttons: Dictionary
var _status: Label
var _review: Button
var _count: Label
var _source: Label
var _proof_text: Label
var _proof_at: Label
var _preview_id := ""


func build(d, root: Control) -> void:
	var f: Dictionary = d.frame
	var key := "%s/%s" % [f.get("run_id", ""), f.revision]
	if key != _key:
		_key = key
		_draft = {"disposition": "private", "evidence": []}
		_preview_id = ""
	_options = OPTIONS.duplicate(true)
	_options.suspect = {}
	for id in Brief.PEOPLE.slice(0, 11 if f.full else 4):
		_options.suspect[id] = d.person_name(id)
	_options.disposition = {"private": "不公开"}
	if Brief.has(f, "E5"):
		_options.disposition.public = "公开原账"
		if f.can_transfer:
			_options.disposition.sealed = "封存移交"
	if not str(f.get("epilogue_choice", "")).strip_edges().is_empty():
		_options.disposition.archive = f.epilogue_choice
	if d.arg.get("check", false) and _missing().is_empty():
		_confirm(d, root)
		return
	var u = d.ui
	_buttons = {}
	var page = u.page(root, "陈述案情", "最后陈述    /    %s    ·    草稿" % d.format_time(int(f.time)), 1500., 842.)
	var body = u.row(page, 14)
	u.expand(body)
	_suspects(d, body)
	_details(d, body)
	_evidence(d, body)
	u.line(page)
	var bar = u.row(page)
	u.btn(bar, "暂不指认", d.back, "quiet", "short:back")
	u.btn(bar, "查阅案卷", d.push.bind("journal"), "line", "short:journal")
	u.spacer(bar)
	_status = u.label(bar, "", 18, u.MUTED, false)
	_review = u.btn(bar, "复核陈述", _preview.bind(d), "gold", "short:review")
	_review.custom_minimum_size.x = 174
	_sync()


func _suspects(d, body: Control) -> void:
	var u = d.ui
	var col = u.box(body, "panel", 14)
	col.get_parent().custom_minimum_size.x = 398
	u.heading(col, "一    你要指认谁？", 23)
	u.line(col)
	var grid := GridContainer.new()
	grid.columns = 3 if d.frame.full else 2
	grid.add_theme_constant_override("h_separation", 9)
	grid.add_theme_constant_override("v_separation", 9)
	col.add_child(grid)
	u.expand(grid)
	_buttons.suspect = {}
	for id in _options.suspect:
		var b = _choice(d, grid, "suspect", id, "")
		b.custom_minimum_size = Vector2(92., 112.)
		u.expand(b)
		b.tooltip_text = _options.suspect[id]
		var face = Brief.portrait(d, b, id, Vector2.ZERO)
		u.full(face)
		face.offset_top = 2
		face.offset_bottom = -32
		var name_label = u.label(b, _options.suspect[id], 17, u.TEXT, false)
		name_label.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
		name_label.offset_top = -29
		name_label.offset_bottom = -4
		Brief.center(name_label)
	u.label(col, "错指无辜者会立刻结案。", 17, u.RED, false)


func _details(d, body: Control) -> void:
	var u = d.ui
	var col = u.box(body, "ink", 14)
	u.expand(col.get_parent())
	u.heading(col, "二    还原事发经过", 23)
	u.line(col)
	var content = u.scroll(col)
	for group in ["motive", "method", "window", "disposition"]:
		_buttons[group] = {}
		u.label(content, TITLES[group], 18, u.MUTED, false)
		var row = u.row(content, 7)
		for id in _options[group]:
			var host = content if id == "archive" else row
			var b = _choice(d, host, group, id, _options[group][id])
			u.expand(b, false)
			b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			b.add_theme_font_size_override("font_size", 18)
			b.custom_minimum_size.y = 54
		if group != "disposition":
			u.line(content)
	var note := "公开原账需要先取得原账。"
	if _options.disposition.has("sealed"):
		note = "已有授权和医生见证，可选择封存移交。"
	elif _options.disposition.has("public"):
		note = "你可以保留原账，也可以公开账上的姓名。"
	u.label(content, note, 17, u.MUTED)
	u.label(content, "请核对动机、手段与时段各自的依据。复核前仍可修改。", 17, u.MUTED)


func _choice(d, parent: Control, group: String, id: String, text: String) -> Button:
	var b = d.ui.btn(parent, text, _select.bind(group, id), "line", "short:%s:%s" % [group, id])
	b.toggle_mode = true
	_buttons[group][id] = b
	return b


func _evidence(d, body: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var col = u.box(body, "panel", 14)
	col.get_parent().custom_minimum_size.x = 400
	var title = u.row(col)
	u.heading(title, "三    引用材料", 23)
	u.spacer(title)
	_count = u.label(title, "", 17, u.MUTED, false)
	u.line(col)
	var list = u.scroll(col)
	_buttons.evidence = {}
	if f.evidence.is_empty():
		u.label(list, "案卷里还没有材料。你可以先回现场调查，或在复核后作不附证据的陈述。", 20, u.TEXT)
	for item in f.evidence:
		var b = _choice(d, list, "evidence", item.id, item.title)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.tooltip_text = item.source
		b.mouse_entered.connect(_read.bind(d, item))
		b.focus_entered.connect(_read.bind(d, item))
		b.pressed.connect(_read.bind(d, item))
	var tray = u.box(col, "paper", 12)
	tray.get_parent().custom_minimum_size.y = 202
	_source = u.label(tray, "", 17, u.RUST)
	_proof_at = u.heading(tray, "", 21, u.INK)
	_proof_text = u.label(u.scroll(tray), "", 17, u.INK)
	if not f.evidence.is_empty():
		var picked = f.evidence[0]
		for item in f.evidence:
			if item.id == _preview_id:
				picked = item
		_read(d, picked)
	else:
		_source.text = "侦探手记"
		_proof_at.text = "尚无可引用的材料"
		_proof_text.text = "取得材料后，点选即可引用。"


func _read(d, entry: Dictionary) -> void:
	_preview_id = entry.id
	_source.text = "%s    ·    %s" % [d.format_time(int(entry.time)), entry.source]
	_proof_at.text = entry.title
	_proof_text.text = entry.text
	_proof_text.get_parent().get_parent().scroll_vertical = 0


func _select(group: String, value: String) -> void:
	if group == "evidence":
		if value in _draft.evidence:
			_draft.evidence.erase(value)
		else:
			_draft.evidence.append(value)
	else:
		_draft[group] = value
	_sync()


func _missing() -> PackedStringArray:
	var result := PackedStringArray()
	for group in TITLES:
		if not _options[group].has(_draft.get(group, "")):
			result.append(TITLES[group])
	return result


func _sync() -> void:
	for group in _buttons:
		for id in _buttons[group]:
			var b: Button = _buttons[group][id]
			if group == "evidence":
				var chosen: bool = id in _draft.evidence
				b.set_pressed_no_signal(chosen)
				if not b.has_meta("title"):
					b.set_meta("title", b.text)
				b.text = ("◆  " if chosen else "◇  ") + str(b.get_meta("title"))
			else:
				b.set_pressed_no_signal(id == _draft.get(group, ""))
	_count.text = "已引 %d / %d" % [_draft.evidence.size(), _buttons.evidence.size()]
	var missing := _missing()
	_review.disabled = not missing.is_empty()
	if not missing.is_empty():
		_status.text = "待选　" + "、".join(missing)
	elif _draft.evidence.is_empty():
		_status.text = "尚未引用材料，仍可复核。"
	else:
		_status.text = "已引 %d 份材料，复核后才能提交。" % _draft.evidence.size()


func _preview(d) -> void:
	if _missing().is_empty():
		d.push("short", {"id": "accuse", "check": true})


func _confirm(d, root: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var page = u.page(root, "复核指认", "最后陈述    /    提交前", 1080., 730.)
	var content = u.row(page, 20)
	u.expand(content)
	var person = u.box(content, "ink", 20)
	person.get_parent().custom_minimum_size.x = 280
	u.spacer(person)
	Brief.portrait(d, person, _draft.suspect, Vector2(238, 281))
	u.line(person)
	Brief.center(u.label(person, "被指认人", 17, u.MUTED))
	Brief.center(u.heading(person, _options.suspect[_draft.suspect], 27))
	u.spacer(person)
	var notes = u.scroll(content)
	var letter = u.box(notes, "paper", 22)
	for group in ["motive", "method", "window", "disposition"]:
		var row = u.row(letter, 25)
		u.label(row, TITLES[group], 19, u.RUST, false)
		u.label(row, _options[group][_draft[group]], 21, u.INK)
	u.line(letter)
	var titles := PackedStringArray()
	for entry in f.evidence:
		if entry.id in _draft.evidence:
			titles.append(entry.title)
	u.label(letter, "引用材料    /    %d" % titles.size(), 19, u.RUST, false)
	u.label(letter, "、".join(titles) if not titles.is_empty() else "未引用任何材料", 21, u.INK)
	var end := int(f.time) + 10
	u.label(notes, "陈述需时 10 分钟。预计 %s 结束。" % d.format_time(mini(end, 360)), 19, u.TEXT)
	Brief.show_alerts(u, notes, Brief.warnings(d, end))
	u.line(page)
	u.label(page, "正式指认提交后无法撤回。错指无辜者会立刻结束本局。", 19, u.RED)
	var footer = u.row(page)
	u.btn(footer, "修改陈述", d.back, "line", "short:back")
	u.spacer(footer)
	u.btn(footer, "确认正式指认", _submit.bind(d), "gold", "short:commit")


func _submit(d) -> void:
	if not d.busy and not d.review and _missing().is_empty():
		d.act("accuse", _draft.duplicate(true))


func key(d, event: InputEventKey) -> bool:
	if event.keycode == KEY_J and not d.arg.get("check", false) and not event.echo:
		d.push("journal")
		return true
	return false
