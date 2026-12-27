extends Control
const Card = preload("res://detective/lab/card.gd")
const Brief = preload("res://detective/lab/brief.gd")
const Dial = preload("res://detective/lab/dial.gd")
const Slips = preload("res://detective/lab/slips.gd")
const Route = preload("res://detective/lab/route.gd")
const Citations = preload("res://detective/lab/citations.gd")
const HEADS = {
	"select": ["筛选记录", "点选每条有依据的记录，再点一次可移除。", "提交记录"],
	"choice": ["作出决定", "选择你的做法。点击「确认决定」后，选择才会生效。", "确认决定"],
	"pair": ["联系线索", "拖线或分别点选左右两张纸签。点选已连接的纸签可以拆线。", "核对配对"],
	"order": ["痕迹排序", "拖动纸条，或先选一张再点目标位置。也可使用上移和下移。", "核对顺序"],
	"dial": ["刻度校准", "拖动指针，松手归位到刻度。方向键微调，Home / End 选首尾。", "核对刻度"],
	"route": ["复原路线", "先选起点，沿连线前进。点选已走过的地点可返回该处。", "核对路线"],
	"cross": ["当面对质", "选中一句有矛盾的证词，再出示直接反证。可逐句追问，在左侧对照原文。", "出示反证"],
	"board": ["章末推理", "选定一个推论和对应的材料。左侧「对照」可以同时查看陈述和依据。", "提交推理"],
}

var d
var u
var t: Dictionary
var s: Dictionary
var _brief
var _stage
var _figures := []
var _dials := []
var _labels := []
var _status: Label
var _submit: Button


func setup(master, task: Dictionary, draft: Dictionary) -> void:
	d = master
	u = d.ui
	t = task
	s = draft
	if s.is_empty():
		s.hints = 0
		s.pins = []
		s.pressed = []
		_clear()
	var copy: Array = HEADS[t.kind]
	var kicker = "调查回看" if d.review else "九点钟声"
	var chapter_name: String = d.frame.chronicle.title
	var page = u.page(self, t.title, kicker + "    /    " + chapter_name, 1480., 830.)
	var cols = u.row(page, 22)
	u.expand(cols)
	var margin = u.box(cols, "panel", 17)
	margin.get_parent().custom_minimum_size.x = 360.
	_brief = Brief.new()
	margin.add_child(_brief)
	u.expand(_brief)
	_brief.configure(d, t, s, copy[0])
	var right = u.col(cols, 13)
	u.expand(right)
	var instruction: String = copy[1]
	if t.kind == "dial" and t.get("id", "") in ["c1:clock", "clock"]:
		instruction = "先在左盘选钟差，再用中盘和右盘还原两件事的时刻。点选刻度或按下方的 − / +，选好后点「核对刻度」。"
	u.label(right, instruction, 18, u.MUTED)
	match t.kind:
		"choice", "select":
			_options(right)
		"dial":
			_wheels(right)
		"order", "pair":
			_stage = Slips.new()
			var drawer = u.scroll(right)
			drawer.size_flags_vertical = Control.SIZE_EXPAND_FILL
			drawer.add_child(_stage)
			_stage.setup(u, t, s)
		"route":
			_stage = Route.new()
			_stage.setup(right, u, t, s.values)
		"board", "cross":
			_stage = Citations.new()
			right.add_child(_stage)
			u.expand(_stage)
			_stage.setup(d, t, s, _brief)
	if _stage:
		_stage.changed.connect(_update)
	u.line(page)
	var bar = u.row(page)
	u.btn(bar, "返回回看" if d.review else "收起调查桌", d.back, "line", "lab:close")
	u.btn(bar, "查阅案卷", func(): d.push("journal"), "line", "lab:journal")
	if not t.intro.is_empty():
		u.btn(bar, "重看对话", func(): d.play_lines(t.intro), "line", "lab:replay")
	u.spacer(bar)
	_status = u.label(bar, "", 18, u.MUTED, false)
	_status.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if d.review:
		_status.text = "回看中，草稿不会影响当前调查。"
	else:
		u.btn(bar, "复位", _reset, "quiet", "lab:reset")
		_submit = u.btn(bar, copy[2], _send, "gold", "lab:submit")
		_submit.custom_minimum_size.x = 170
		_submit.tooltip_text = "Ctrl + 回车"
	_update()


func _clear():
	s.proof = []
	s.option = -1
	if not s.has("values"):
		s.values = []
	s.values.clear()
	match t.kind:
		"order": s.values.assign(range(t.items.size()))
		"pair":
			s.values.resize(t.left.size())
			s.values.fill(-1)
		"dial":
			s.values.resize(t.wheels.size())
			s.values.fill(0)


func _reset():
	_clear()
	if _stage is Slips:
		_stage.reset()
	for wheel in _dials:
		wheel.choose(0)
	_update()


func _select(i: int):
	if t.kind == "choice":
		s.option = i
	elif i in s.values:
		s.values.erase(i)
	else:
		s.values.append(i)
	_update()


func _options(parent: Control) -> void:
	var choice: bool = t.kind == "choice"
	var docs: Array = t.options if choice else t.items
	var cards = u.scroll(parent)
	cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cards.alignment = BoxContainer.ALIGNMENT_CENTER
	cards.add_theme_constant_override("separation", 15 if choice else 12)
	if choice:
		if t.id.ends_with("@strategy"):
			_witness(cards, "butler", "九点值守", "你和管家各自只能赶往一处。取账需要管家手里的钥匙。")
		else:
			# Quote only a line actually heard at the current hearing.
			for i in range(t.intro.size() - 1, -1, -1):
				var line = t.intro[i]
				if line.speaker not in ["detective", "narrator"]:
					_witness(cards, line.speaker, d.person_name(line.speaker), line.text)
					break
		u.heading(cards, "九点的安排" if t.id.ends_with("@strategy") else "侦探的答复", 23)
	for i in docs.size():
		var qa_id = ("lab:option:" if choice else "lab:item:") + str(i)
		var c = Card.create(cards, u, String.chr(65+i), docs[i], _select.bind(i), qa_id,
			"", 104. if choice else 68., 22 if choice else 20)
		_figures.append(c)


func _witness(parent, id: String, title: String, text: String):
	var mat = u.box(parent, "gold", 15)
	var row = u.row(mat, 18)
	var portrait = d.portrait(id)
	if portrait:
		u.texture(row, portrait, Vector2(88, 110))
	var line = u.col(row, 8)
	u.expand(line, false)
	line.alignment = BoxContainer.ALIGNMENT_CENTER
	u.heading(line, title, 20)
	u.label(line, text, 20)


func _wheels(parent: Control) -> void:
	var stack = u.scroll(parent)
	stack.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stack.alignment = BoxContainer.ALIGNMENT_CENTER
	var band
	var n: int = t.wheels.size()
	for i in n:
		if i % 3 == 0:
			band = u.row(stack, 14)
		var card = u.box(band, "ink", 12)
		u.expand(card.get_parent(), false)
		var label = u.label(card, t.labels[i], 21, u.GOLD)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.add_theme_font_override("font", u.serif)
		var dial = Dial.new()
		card.add_child(dial)
		dial.configure(u, t.wheels[i], s.values[i])
		dial.custom_minimum_size.y = 290 if n <= 3 else 224
		dial.set_meta("dial_index", i)
		dial.accessibility_name = t.labels[i] + "，方向键选择刻度，Home 和 End 选首尾"
		dial.picked.connect(_detent.bind(i))
		_dials.append(dial)
		var nav = u.row(card, 6)
		u.btn(nav, "−", _step.bind(i, -1), "line", "lab:prev:%d" % i).custom_minimum_size.x = 52.
		var value = u.label(nav, "", 19)
		value.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		value.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_labels.append(value)
		u.btn(nav, "+", _step.bind(i, 1), "line", "lab:next:%d" % i).custom_minimum_size.x = 52.


func _detent(value: int, i: int) -> void:
	if u.cue.is_valid():
		u.cue.call()
	s.values[i] = value
	_dials[i].choose(s.values[i])
	_update()


func _step(i: int, by: int) -> void:
	s.values[i] = posmod(s.values[i] + by, t.wheels[i].size())
	_dials[i].choose(s.values[i])
	_update()


func _update() -> void:
	for i in _figures.size():
		_figures[i].mark(i in s.values if t.kind == "select" else i == s.option)
	for i in _labels.size():
		_labels[i].text = str(t.wheels[i][s.values[i]])
	if _stage:
		_stage.refresh()
	_brief.refresh()
	if d.review:
		return
	var ready := false
	match t.kind:
		"select":
			ready = not s.values.is_empty()
			_status.text = "已留存 %d 项" % s.values.size()
		"choice":
			ready = s.option >= 0
			_status.text = "已选  " + String.chr(65 + s.option) if ready else "等待决定"
		"pair":
			ready = -1 not in s.values
			_status.text = "已连接 %d / %d" % [s.values.size() - s.values.count(-1), s.values.size()]
		"route":
			ready = not s.values.is_empty() and s.values.back() == int(t.end)
			_status.text = "已经到达终点" if ready else "已走 %d 站" % s.values.size()
		"cross":
			ready = s.option >= 0 and s.proof.size() == 1
			_status.text = "待选证词" if s.option < 0 else ("待选反证" if not ready else "可出示反证")
		"board":
			var count_ok := false
			for size_option in t.proofSizes:
				if int(size_option) == s.proof.size():
					count_ok = true
			ready = s.option >= 0 and count_ok
			_status.text = "待选推论" if s.option < 0 else "已附 %d 份材料" % s.proof.size()
		"order", "dial":
			ready = true
			_status.text = "%d 张纸条" % s.values.size() if t.kind == "order" else "%d 个刻度盘" % s.values.size()
	_submit.disabled = not ready
	_status.add_theme_color_override("font_color", u.GOLD if ready else u.MUTED)


func _send():
	if d.review or d.busy or not _submit or _submit.disabled:
		return
	var answer = s.values.duplicate()
	match t.kind:
		"cross": answer = [s.option, s.proof[0]]
		"board": answer = {"option": s.option, "proof": s.proof.duplicate()}
		"choice": answer = s.option
	d.act("solve", {"answer": answer})


func key(event: InputEventKey) -> bool:
	if event.keycode == KEY_ESCAPE:
		return _brief.close_side()
	if event.keycode in [KEY_ENTER, KEY_KP_ENTER] and event.ctrl_pressed and not event.echo:
		_send()
		return true
	return false
