extends Control
## The hearing never predicts correctness or an ending. Each citation
## is selected from this run's published shelf, then checked by the kernel.
const Card = preload("res://detective/lab/card.gd")
const Seal = preload("res://detective/lab/seal.gd")
const ROLE = {"管家":"butler", "医生":"doctor", "作家":"writer", "护士":"nurse", "女仆":"maid",
	"钢琴家":"pianist", "商人":"merchant", "厨师":"cook", "猎人":"hunter", "园丁":"gardener",
	"老妇人":"old_lady"}
const QUESTIONS = ["指认", "交接", "动机", "时刻", "交办"]

var d
var u
var t: Dictionary
var s: Dictionary
var _deck: VBoxContainer
var _rail := []
var _options := []
var _papers := []
var _count: Label
var _review: Button
var _source: Label
var _body: Label
var _submit: Button
var _continue: Button


func setup(master, trial: Dictionary, draft: Dictionary):
	d = master
	u = d.ui
	t = trial
	s = draft
	if s.is_empty():
		s.answers = []
		s.answers.resize(t.questions.size())
		s.answers.fill(-1)
		s.proof = []
		s.proof.resize(t.groups.size())
		s.proof.fill("")
		s.item = 0
		s.summary = false
		s.revision = int(d.frame.revision)
	elif s.revision != int(d.frame.revision):
		# On a failed hearing, leave the draft in place but require a fresh
		# review before another irreversible submission.
		s.revision = int(d.frame.revision)
		s.summary = false
	if s.summary and not d.review:
		_summary()
	else:
		_draft()


func _draft() -> void:
	var page = u.page(self, "最后的陈述", "第八章    /    " + d.format_time(int(d.frame.time)), 1480., 830.)
	if d.frame.chronicle.get("notice", ""):
		u.label(page, d.frame.chronicle.notice, 19, u.RED)
	var pane = u.row(page, 24)
	u.expand(pane)
	var rail = u.scroll(pane)
	rail.get_parent().custom_minimum_size.x = 315.
	rail.get_parent().size_flags_horizontal = Control.SIZE_FILL
	rail.add_theme_constant_override("separation", 6)
	for group in [false, true]:
		var column: Array = t.groups if group else t.questions
		u.heading(rail, "引证材料" if group else "我的判断", 21)
		for i in column.size():
			var tag = ("trial:g:" if group else "trial:q:") + str(i)
			var idx: int = i + (t.questions.size() if group else 0)
			var b = u.btn(rail, "", _switch.bind(idx), "line", tag)
			b.alignment = HORIZONTAL_ALIGNMENT_LEFT
			b.clip_text = true
			b.tooltip_text = column[i].title
			_rail.append(b)
	_deck = u.col(pane, 13)
	u.expand(_deck)
	u.line(page)
	var bar = u.row(page)
	u.btn(bar, "收起陈述", d.back, "line", "trial:close")
	u.btn(bar, "查阅案卷", func(): d.push("journal"), "line", "trial:journal")
	u.spacer(bar)
	_count = u.label(bar, "", 18, u.TEXT, false)
	_count.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if not d.review:
		_review = u.btn(bar, "复核陈述", _review_answers, "gold", "trial:review")
		_review.custom_minimum_size.x = 170.
	_switch(s.item)


func _switch(idx: int) -> void:
	for c in _deck.get_children():
		_deck.remove_child(c)
		c.queue_free()
	_options.clear()
	_papers.clear()
	s.item = idx
	var group: bool = idx >= t.questions.size()
	var i: int = idx - t.questions.size() if group else idx
	var query: Dictionary = t.groups[i] if group else t.questions[i]
	var head = u.row(_deck)
	Seal.add(head, "final", 26.)
	var prompt = u.label(head, query.title, 23, u.GOLD)
	prompt.add_theme_font_override("font", u.serif)
	prompt.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	u.line(_deck)
	if group:
		_citations(query)
	else:
		_decisions(query, i)
	var bottom = u.row(_deck)
	var back = u.btn(bottom, "上一项", _switch.bind(idx - 1), "quiet", "trial:previous")
	back.disabled = idx == 0
	u.spacer(bottom)
	_continue = u.btn(bottom, "下一项", _next, "line", "trial:next")
	_refresh()


func _decisions(query: Dictionary, i: int):
	var wrap = u.scroll(_deck)
	var shelf: Control = wrap
	var lineup: bool = i == 0 and query.options.size() > 5
	if lineup:
		var gallery := GridContainer.new()
		gallery.columns = 6
		gallery.add_theme_constant_override("h_separation", 13)
		gallery.add_theme_constant_override("v_separation", 14)
		wrap.add_child(gallery)
		shelf = gallery
	for n in query.options.size():
		var caption: String = query.options[n]
		var card = Card.create(shelf, u, "" if lineup else String.chr(65 + n), caption,
			_answer.bind(n), "trial:answer:%d" % n, "", 207. if lineup else 86., 20)
		if lineup and ROLE.has(caption):
			card.photo = d.portrait(ROLE[caption])
		_options.append(card)
	if lineup:
		u.label(wrap, "指认错误会立即结案。落笔前请再核对时间与接触过药杯的人。", 18, u.GOLD)


func _citations(group: Dictionary) -> void:
	var pane = u.row(_deck, 18)
	u.expand(pane)
	var tray = u.scroll(pane)
	for e in group.entries:
		var card = Card.create(tray, u, "%02d" % int(e.chapter), e.title, _cite.bind(e.id),
			"trial:proof:" + e.id, e.source, 76., 19)
		_papers.append(card)
	var folio = u.box(pane, "paper", 22)
	u.expand(folio.get_parent())
	var notes = u.scroll(folio)
	u.heading(notes, "所引原文", 23, u.INK)
	_source = u.label(notes, "", 17, u.RUST)
	u.line(notes)
	_body = u.label(notes, "", 20, u.INK)
	u.label(folio, "每一项引证须使用不同材料。", 16, u.RUST)


func _answer(i: int):
	s.answers[s.item] = i
	_refresh()


func _cite(id: String):
	var slot: int = s.item - t.questions.size()
	var other: int = s.proof.find(id)
	if other >= 0 and other != slot:
		d.toast("第 %d 组已引用这份记录。可先回到该组撤下。" % (other + 1))
		return
	s.proof[slot] = id if other < 0 else ""
	_refresh()


func _complete() -> bool:
	return not s.answers.has(-1) and not s.proof.has("")


func _refresh():
	var q: int = t.questions.size()
	for i in _rail.size():
		var group: bool = i >= q
		var n: int = i - q if group else i
		var filled: bool = s.proof[n] != "" if group else s.answers[n] >= 0
		var topic: String = t.groups[n].title.get_slice(" · ", 0) if group else QUESTIONS[n]
		var b: Button = _rail[i]
		b.text = "%02d   %s     %s" % [n+1, topic, "已选" if filled else "待选"]
		var active: bool = s.item == i
		b.add_theme_stylebox_override("normal", u.skin(u.TEAL if active else Color("10252c"),
			u.GOLD if active else Color("3a5054"), 9, 4))
		b.add_theme_color_override("font_color", u.GOLD if active else (u.GREEN if filled else u.MUTED))
	_count.text = "判断  %d / %d      引证  %d / %d" % [q - s.answers.count(-1), q,
		t.groups.size() - s.proof.count(""), t.groups.size()]
	if _review:
		_review.disabled = not _complete()
	for i in _options.size():
		_options[i].mark(i == s.answers[s.item])
	if s.item >= q:
		var k: int = s.item - q
		_source.text = "点选记录来查阅"
		_body.text = "材料将附在陈述后，再次点选可以撤下。"
		for i in _papers.size():
			var e = t.groups[k].entries[i]
			var on: bool = e.id == s.proof[k]
			_papers[i].mark(on)
			if on:
				_source.text = "第 %d 章   ·   %s\n%s" % [int(e.chapter), e.title, e.source]
				_body.text = e.text
	var last: bool = s.item == _rail.size() - 1
	_continue.visible = not (last and _complete())
	_continue.text = "查找空项" if last else "下一项"


func _next() -> void:
	if s.item < _rail.size()-1:
		_switch(s.item+1)
	elif s.answers.has(-1):
		_switch(s.answers.find(-1))
	elif s.proof.has(""):
		_switch(t.questions.size()+s.proof.find(""))
	else:
		_review_answers()


func _review_answers() -> void:
	if not d.review and _complete():
		s.summary = true
		d.redraw()


func _modify(index: int):
	s.item = index
	s.summary = false
	d.redraw()


func _summary():
	var page = u.page(self, "签署陈述", "终审    /    逐项核对", 1480., 830.)
	u.label(page, "错指无辜者会立即结案。签署后无法撤回，仍可以从旧进度重查。点选任一条返回修改。", 19, u.RED)
	var pane = u.row(page, 24)
	u.expand(pane)
	for citation in [false, true]:
		var wrap = u.col(pane)
		u.expand(wrap)
		u.heading(wrap, "所引材料" if citation else "我的判断", 22)
		var list = u.scroll(wrap)
		var entries: Array = t.groups if citation else t.questions
		for i in entries.size():
			var e = entries[i]
			var title: String = ""
			if citation:
				for item in e.entries:
					if item.id == s.proof[i]:
						title = "第 %d 章  ·  %s" % [int(item.chapter), item.title]
						break
			else:
				title = e.options[s.answers[i]]
			var index = (t.questions.size() if citation else 0) + i
			Card.create(list, u, "%02d" % (i+1), title, _modify.bind(index),
				"trial:edit:%d" % index, e.title, 88., 19)
	u.line(page)
	var footer = u.row(page)
	u.btn(footer, "修改陈述", _modify.bind(s.item), "line", "trial:modify")
	u.spacer(footer)
	_submit = u.btn(footer, "正式指认", _send, "danger", "trial:submit")
	_submit.custom_minimum_size.x = 196.


func _send():
	if d.busy or d.review or not s.summary or not _complete():
		return
	d.act("summation", {"answers": s.answers.duplicate(), "proof": s.proof.duplicate()})


func key(event: InputEventKey) -> bool:
	if event.keycode == KEY_ESCAPE and s.summary:
		_modify(s.item)
		return true
	return false
