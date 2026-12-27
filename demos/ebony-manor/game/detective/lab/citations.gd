extends HBoxContainer
## A cross-examination can only cite the public admissible shelf. Chapter
## conclusions use this chapter's shelf; neither side receives correct sets.
const Card = preload("res://detective/lab/card.gd")
var ui
var d
var t: Dictionary
var s: Dictionary
var brief
var _claims := []
var _proof := {}
var _multi := false
var _title: Label
signal changed


func setup(master, task: Dictionary, draft: Dictionary, aside: Control):
	d = master
	ui = d.ui
	t = task
	s = draft
	brief = aside
	_multi = t.kind == "board"
	add_theme_constant_override("separation", 18)
	var a = ui.col(self, 12)
	var b = ui.col(self, 12)
	ui.expand(a)
	ui.expand(b)
	var header = ui.heading(a, "我的推论" if _multi else "证人的说法", 23)
	_title = ui.heading(b, "举证材料", 23)
	var claims = ui.scroll(a)
	var options: Array = t.options if _multi else t.lines
	for i in options.size():
		var row = ui.row(claims, 6)
		var id = ("lab:option:" if _multi else "lab:line:") + str(i)
		var card = Card.create(row, ui, String.chr(65 + i) if _multi else "%02d" % (i+1),
			options[i], _select.bind(i), id, "", 75., 19)
		_claims.append(card)
		if not _multi:
			var expand = ui.btn(row, "追问", Callable(), "line", "lab:press:%d" % i)
			expand.disabled = false
			expand.custom_minimum_size.x = 74.
			expand.add_theme_font_size_override("font_size", 18)
			var panel = ui.box(claims, "gold", 13)
			ui.label(panel, t.press[i], 18, ui.TEXT)
			var leaf = panel.get_parent()
			expand.pressed.connect(_press.bind(i, expand, leaf))
			leaf.visible = i in s.pressed
			expand.text = "收起" if leaf.visible else "追问"
	var tray = ui.scroll(b)
	for e in t.artifacts:
		if not _multi and e.id not in t.proof:
			continue
		var row = ui.row(tray, 6)
		var card = Card.create(row, ui, "·", e.name, _cite.bind(e.id), "lab:proof:" + e.id, e.source, 77., 19)
		_proof[e.id] = card
		var open = ui.btn(row, "原文", brief.inspect.bind(e), "line", "lab:read:" + e.id)
		open.add_theme_font_size_override("font_size", 18)
		open.tooltip_text = "在页边查看原始记录"
	header.tooltip_text = "点选需要提交的陈述"
	refresh()


func _press(i: int, button: Button, details: Control) -> void:
	if i in s.pressed:
		s.pressed.erase(i)
	else:
		s.pressed.append(i)
	details.visible = i in s.pressed
	button.text = "收起" if details.visible else "追问"
	if details.visible:
		details.get_parent().get_parent().call_deferred("ensure_control_visible", details)


func _select(i: int) -> void:
	s.option = i
	changed.emit()


func _cite(id: String) -> void:
	if id in s.proof:
		s.proof.erase(id)
	elif _multi:
		if s.proof.size() >= t.proofSizes.max():
			d.toast("引用已满。点选已引用的材料可以撤下。")
			return
		s.proof.append(id)
	else:
		s.proof = [id]
	changed.emit()


func refresh() -> void:
	for i in _claims.size():
		_claims[i].mark(i == s.option)
	for id in _proof:
		var pos: int = s.proof.find(id)
		_proof[id].mark(pos >= 0, "%02d" % (pos + 1) if pos >= 0 else "·")
	var required := PackedStringArray()
	for n in t.get("proofSizes", [1]):
		required.append(str(int(n)))
	_title.text = ("引用依据" if _multi else "直接反证") + "   ·   选 " + " 或 ".join(required) + " 份"
