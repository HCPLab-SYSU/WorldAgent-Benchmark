extends VBoxContainer
## This margin keeps the original question beside every tool. Unopened
## hints never enter the visible label tree.
const Seal = preload("res://detective/lab/seal.gd")
const Card = preload("res://detective/lab/card.gd")

var d
var u
var t: Dictionary
var s: Dictionary
var _view := "brief"
var _content: VBoxContainer
var _question: Button
var _transcript: Button
var _compare: Button
var _pinned: Button
var _inspection := {}
var _cursor := {}


func configure(master, task: Dictionary, draft: Dictionary, title: String):
	d = master
	u = d.ui
	t = task
	s = draft
	add_theme_constant_override("separation", 12)
	var band = u.row(self)
	Seal.add(band, t.kind)
	var name_box = u.col(band, 3)
	u.expand(name_box, false)
	u.heading(name_box, title, 24)
	u.label(name_box, ("回看记录" if d.review else "调查手记") + "   /   第 %d 章" % int(d.frame.chapter), 16, u.MUTED)
	var tabs = u.row(self, 7)
	_question = _tab(tabs, "题面", "brief")
	if not t.get("intro", []).is_empty():
		_transcript = _tab(tabs, "笔录", "transcript")
	if t.kind in ["board", "cross"]:
		_compare = _tab(tabs, "对照", "compare")
	if t.get("hints", []).size() > 0:
		_pinned = _tab(tabs, "提示", "hints")
	_content = u.scroll(self)
	_content.add_theme_constant_override("separation", 12)
	_render()


func _tab(parent, title: String, tab: String):
	var b = u.btn(parent, title, choose.bind(tab), "line", "lab:" + tab)
	b.add_theme_font_size_override("font_size", 18)
	b.custom_minimum_size.x = 0.
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return b


func _mark(control: Button, active: bool) -> void:
	if not is_instance_valid(control):
		return
	control.add_theme_color_override("font_color", u.INK if active else u.TEXT)
	if active:
		control.add_theme_stylebox_override("normal", u.skin(u.GOLD, u.GOLD, 4))
	else:
		control.add_theme_stylebox_override("normal", u.skin(Color("162b33"), u.RULE, 4))


func choose(tab: String) -> void:
	_cursor[_view] = _content.get_parent().scroll_vertical
	_view = tab
	_render()


func _render() -> void:
	_mark(_question, _view == "brief")
	_mark(_transcript, _view == "transcript")
	_mark(_compare, _view in ["compare", "detail"])
	_mark(_pinned, _view == "hints")
	for c in _content.get_children():
		_content.remove_child(c)
		c.queue_free()
	match _view:
		"transcript": _notes()
		"compare": _summary()
		"detail": _file(_inspection)
		"hints": _hints()
		_: _instructions()
	_content.get_parent().set_deferred("scroll_vertical", _cursor.get(_view, 0))


func _instructions() -> void:
	if d.frame.chronicle.get("notice", ""):
		u.label(_content, "再核对一下", 18, u.RED)
		u.label(_content, d.frame.chronicle.notice, 19)
		u.line(_content)
	u.label(_content, t.prompt, 21)
	if t.id.ends_with("@strategy"):
		u.line(_content)
		u.label(_content, ("主灯亮着" if d.frame.lights else "主灯已熄灭") + "   ·   " + d.format_time(int(d.frame.time)), 18, u.GOLD)
	if not s.pins.is_empty():
		u.line(_content)
		u.heading(_content, "钉在手边的原话", 20)
		for i in s.pins:
			var line = t.intro[i]
			u.label(_content, d.person_name(line.speaker), 17, u.GOLD)
			u.label(_content, line.text, 19)
	elif not t.get("intro", []).is_empty():
		u.line(_content)
		u.label(_content, "翻开笔录，点选原话就能把它钉在这里。", 17, u.MUTED)


func _notes() -> void:
	u.label(_content, "点选原话，再次点选可取下。", 17, u.MUTED)
	for i in t.intro.size():
		var b = t.intro[i]
		var card = Card.create(_content, u, "", b.text, _pin.bind(i), "lab:mark:%d" % i,
			d.person_name(b.speaker), 58., 18)
		card.mark(i in s.pins)


func _pin(i: int) -> void:
	if i in s.pins:
		s.pins.erase(i)
	else:
		s.pins.append(i)
	var card = _content.get_child(i + 1)
	card.mark(i in s.pins)
	d.toast("已钉在题面旁" if i in s.pins else "已从题面取下")


func _hints() -> void:
	var count: int = t.hints.size()
	u.label(_content, "已展开  %d  /  %d" % [s.hints, count], 18, u.GOLD)
	for i in s.hints:
		u.line(_content)
		u.label(_content, "提示 %02d" % (i + 1), 17, u.GOLD)
		u.label(_content, t.hints[i], 19)
	if s.hints < count:
		u.btn(_content, "查看下一条" if s.hints else "展开第一条提示", _reveal, "line", "lab:hint")
	else:
		u.btn(_content, "返回题面", choose.bind("brief"), "quiet", "lab:hint-back")


func _reveal() -> void:
	s.hints = mini(s.hints + 1, t.hints.size())
	_render()
	_content.get_parent().set_deferred("scroll_vertical", 10000)


func inspect(evidence: Dictionary) -> void:
	_inspection = evidence
	_cursor.detail = 0
	choose("detail")


func _file(evidence: Dictionary) -> void:
	var leaf = u.box(_content, "paper", 14)
	var title = u.label(leaf, evidence.name, 21, u.INK)
	title.add_theme_font_override("font", u.serif)
	u.label(leaf, evidence.source, 16, u.RUST)
	u.label(leaf, evidence.text, 19, u.INK)
	if _view == "detail":
		u.btn(_content, "对照已选材料", choose.bind("compare"), "line", "lab:compare-read")
		u.btn(_content, "返回题面", choose.bind("brief"), "quiet", "lab:brief-read")


func _summary() -> void:
	u.heading(_content, "我的推论" if t.kind == "board" else "选定证词", 21)
	var pool = t.options if t.kind == "board" else t.lines
	u.label(_content, "先选择一项。" if s.option < 0 else pool[s.option], 19)
	u.line(_content)
	if s.proof.is_empty():
		u.label(_content, "请在右侧选取材料。", 18, u.MUTED)
	for e in t.artifacts:
		if e.id in s.proof:
			_file(e)


func refresh() -> void:
	if _view == "compare":
		_render()


func close_side() -> bool:
	if _view == "brief":
		return false
	choose("brief")
	return true
