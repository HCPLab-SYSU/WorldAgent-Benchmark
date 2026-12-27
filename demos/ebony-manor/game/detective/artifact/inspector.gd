extends RefCounted
## 八章共用的实物复验台。交互只修改草稿，提交完整观察后才由内核判定。
const Atelier = preload("res://detective/artifact/atelier.gd")
const Lens = preload("res://detective/artifact/lens.gd")
const Records = preload("res://detective/artifact/notes.gd")
const FACES := ["front", "back", "top", "bottom", "left", "right"]
const LABELS := ["正面", "背面", "俯视", "底面", "左侧", "右侧"]
const MATERIAL := {
	"stand": "铜杯座", "cup": "白瓷样杯", "boot": "皮靴", "bell": "侍者铃",
	"key": "铜钥匙", "spool": "封签轮", "book": "线装样书", "handle": "托盘把手"
}
# 可选的近观记录为无法精细拖动、分辨凹凸或颜色的玩家提供同等视觉信息。
const OBSERVATION := {
	"stand": "两道完整凹纹围着顶面。底部圆形管口外沿有一圈发白的水垢，向一侧拖出绿痕。",
	"cup": "白瓷杯柄向右伸出，对面的杯沿少了一小片釉。倒扣过来，圈足里有一颗蓝点。",
	"boot": "旧靴前掌有四颗圆钉，后跟有三颗方钉。后跟外缘缺了一角，露出斜斜的断口。",
	"bell": "靛蓝色的绳从挂环穿过。翻到铃口，锤头两侧的内壁各有一道亮斑。",
	"key": "圆环下的短铜片正面光滑，背面有一粒小小的凸点。柄下的齿有三道。",
	"spool": "让红色定位线朝上。面前有三块凸起的印模，从左到右依次为三角、圆、方。",
	"book": "蓝绿色的书脊上有五个装订孔。头尾各有一对用红线穿过的孔，当中一孔空着。",
	"handle": "把手两端各压着两枚铆钉。下面的金属缝卡着靛蓝和米白两股细线，断头已经散开。"
}
var _workshop
var _drafts := {}
var _draft: Dictionary
var _task: Dictionary
var _scope
var _kit
var _answers := []
var _sides := {}
var _submit: Button
var _zoom: Button
var _light: Button
var _note_button: Button
var _notes: Label
var _help_button: Button
var _advice: Label
var _count: Label
var _feedback := ""
var _review := false


func build(d, root: Control) -> void:
	_kit = d.ui
	_task = d.frame.chronicle.task
	_review = d.review
	_feedback = d.frame.chronicle.get("notice", "")
	_answers.clear()
	_sides.clear()
	_submit = null
	_scope = null
	_notes = null
	var key := "%s|%s" % [d.frame.run_id, _task.id]
	if _review:
		key += "|history-%d" % int(d.frame.revision)
	if not _drafts.has(key):
		var blank := []
		blank.resize(_task.questions.size())
		blank.fill(-1)
		if _drafts.size() >= 24:
			_drafts.erase(_drafts.keys()[0])
		_drafts[key] = {"answers": blank, "hints": 0, "notes": false}
	_draft = _drafts[key]
	var title := "实物复验　 /　%02d　　%s" % [int(d.frame.chapter), MATERIAL.get(_task.model, "证物")]
	var page = _kit.page(root, _task.title, title, 1488., 844.)
	var columns = _kit.row(page, 23)
	_kit.expand(columns)
	_left(columns)
	_right(columns)
	_kit.line(page)
	var foot = _kit.row(page)
	_kit.btn(foot, "返回", d.back, "line", "artifact:exit")
	var repeat = _kit.btn(foot, "回看现场", d.play_lines.bind(_task.intro), "line", "artifact:replay")
	repeat.disabled = _task.intro.is_empty()
	_kit.btn(foot, "案件簿", d.push.bind("journal"), "line", "artifact:journal")
	_kit.spacer(foot)
	_count = _kit.label(foot, "", 19, _kit.MUTED, false)
	_count.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if not _review:
		_submit = _kit.btn(foot, "提交观察", _complete.bind(d), "gold", "artifact:submit")
		_submit.custom_minimum_size.x = 214
	_sync()


func _left(parent: Control):
	var col = _kit.col(parent, 10)
	_kit.expand(col)
	col.size_flags_stretch_ratio = 1.12
	var bar = _kit.row(col, 12)
	var label = _kit.label(bar, "左键翻转　右键平移　滚轮缩放　Shift+点击近看 / 返回", 17, _kit.MUTED)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_light = _kit.btn(bar, "换光位 · 左上", _switch_light, "line", "artifact:light")
	_light.tooltip_text = "切换灯位，观察表面起伏"
	_kit.btn(bar, "镜头归位", _reset, "quiet", "artifact:reset")
	if Lens.MOUNTS.has(_task.model):
		if not _workshop:
			_workshop = Atelier.new()
		_scope = Lens.new()
		_scope.custom_minimum_size = Vector2(600, 320)
		col.add_child(_scope)
		_kit.expand(_scope)
		_scope.assemble(_workshop, _task.model, _draft)
		_scope.changed.connect(_sync_lens)
		var shots = _kit.row(col, 7)
		for i in FACES.size():
			var id = FACES[i]
			var button = _kit.btn(shots, LABELS[i], _scope.face.bind(id), "line", "artifact:face:" + id)
			button.toggle_mode = true
			button.tooltip_text = "%s　[%d]" % [LABELS[i], i + 1]
			_kit.expand(button, false)
			_sides[id] = button
		_zoom = _kit.btn(shots, "1.0×", _magnify, "line", "artifact:zoom")
		_zoom.custom_minimum_size.x = 104
		_zoom.tooltip_text = "切换倍率　[＋ / －]"
		_sync_lens()
	else:
		_kit.label(col, "未找到对应的物件，仍可回看现场说明。")
		_kit.spacer(col)
	var panel = _kit.box(col, "panel", 11)
	var record = _kit.row(panel, 17)
	_note_button = _kit.btn(record, "近观笔录", _toggle_note, "line", "artifact:notes")
	_note_button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_note_button.custom_minimum_size.x = 129
	_notes = _kit.label(record, "", 18, _kit.TEXT)
	_notes.custom_minimum_size.y = 59
	_notes.vertical_alignment = VERTICAL_ALIGNMENT_CENTER


func _right(parent: Control):
	var sheet = _kit.box(parent, "paper", 23)
	_kit.expand(sheet.get_parent())
	var paper = _kit.scroll(sheet)
	paper.add_theme_constant_override("separation", 11)
	var head = _kit.row(paper)
	_kit.heading(head, "查验单", 26, _kit.INK)
	_kit.spacer(head)
	var mode = "历史回看" if _review else "第一手记录"
	var seal = _kit.label(head, mode, 17, _kit.RUST, false)
	seal.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_kit.label(paper, _task.prompt, 20, Color("4b4032"))
	for i in _task.questions.size():
		var q = _task.questions[i]
		_kit.line(paper)
		var row = _kit.row(paper, 13)
		var index = _kit.label(row, "%02d" % (i + 1), 21, _kit.RUST, false)
		index.add_theme_font_override("font", _kit.roman)
		index.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_kit.label(row, q.label, 21, _kit.INK)
		var options = _kit.row(paper, 8)
		_answers.append([])
		for j in q.options.size():
			var button = _kit.btn(options, q.options[j], _choose.bind(i, j),
				"paper", "artifact:answer:%d:%d" % [i, j])
			button.toggle_mode = true
			button.disabled = _review
			button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			button.custom_minimum_size = Vector2(102, 67)
			button.add_theme_font_size_override("font_size", 18)
			button.add_theme_stylebox_override("normal", _kit.skin(Color("f8e9cb"), Color("c6a777"), 6, 4))
			button.add_theme_stylebox_override("hover", _kit.skin(Color("ffefd4"), _kit.RUST, 6, 4))
			button.add_theme_stylebox_override("pressed", _kit.skin(_kit.TEAL, _kit.INK, 6, 4))
			button.add_theme_stylebox_override("hover_pressed", _kit.skin(Color("306263"), _kit.INK, 6, 4))
			button.add_theme_stylebox_override("disabled", _kit.skin(Color("ecdbba"), Color("c6a777"), 6, 4))
			button.add_theme_color_override("font_disabled_color", Color("706047"))
			_kit.expand(button, false)
			_answers[i].append(button)
	_kit.line(sheet)
	var assist = _kit.row(sheet, 13)
	_help_button = _kit.btn(assist, "查看提示", _hint, "line", "artifact:hint")
	_help_button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_help_button.custom_minimum_size.x = 123
	_advice = _kit.label(assist, "", 17, Color("6b4a36"))
	_advice.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_advice.custom_minimum_size.y = 76


func _sync_lens():
	if not is_instance_valid(_scope):
		return
	for id in _sides:
		_sides[id].set_pressed_no_signal(_draft.face == id)
	_zoom.text = "%.1f×" % _draft.scale
	_light.text = ["换光位 · 左上", "换光位 · 右侧", "换光位 · 斜下"][_draft.light]
	if is_instance_valid(_notes):
		_sync_notes()


func _sync():
	for i in _answers.size():
		for j in _answers[i].size():
			_answers[i][j].set_pressed_no_signal(_draft.answers[i] == j)
	var total: int = _draft.answers.size()
	var done: int = total - _draft.answers.count(-1)
	_count.text = "回看中，仅供查阅" if _review else "已记录　%d / %d" % [done, total]
	if is_instance_valid(_submit):
		_submit.disabled = done != total
	_sync_notes()
	_help_button.visible = not _task.hints.is_empty()
	var h: int = _draft.hints
	if _feedback:
		_advice.text = _feedback
		_advice.add_theme_color_override("font_color", _kit.RUST)
		_help_button.text = "查看提示"
	else:
		_advice.add_theme_color_override("font_color", Color("604832"))
		if h == 0:
			_advice.text = "逐面核实，再分别作答。提交前可以修改选择。"
			_help_button.text = "查看提示"
		else:
			_advice.text = "提示 %d / %d　%s" % [h, _task.hints.size(), _task.hints[h - 1]]
			_help_button.text = "下一提示" if h < _task.hints.size() else "收起提示"


func _sync_notes():
	_note_button.text = "收起笔录" if _draft.notes else "近观笔录"
	var idx := FACES.find(_draft.get("face", ""))
	if not _draft.notes:
		_notes.text = "1 至 6 切面，方向键旋转，Shift+方向键平移，双击归位。需要对照文字时，请翻开近观笔录。"
	elif idx < 0 or not Records.FACES.has(_task.model):
		_notes.text = OBSERVATION.get(_task.model, _task.prompt)
	else:
		_notes.text = LABELS[idx] + "　" + Records.FACES[_task.model][idx]


func _toggle_note():
	_draft.notes = not _draft.notes
	_sync()


func _hint():
	_draft.hints = 1 if _feedback else (_draft.hints + 1) % (_task.hints.size() + 1)
	_feedback = ""
	_sync()


func _choose(question: int, option: int):
	if not _review:
		_draft.answers[question] = option
		_feedback = ""
		_sync()


func _complete(d):
	if d.busy or d.review or _review or _draft.answers.has(-1):
		return
	d.act("solve", {"answer": _draft.answers.duplicate()})


func _switch_light():
	if is_instance_valid(_scope):
		_scope.light(_draft.light + 1)
		_sync_lens()


func _magnify():
	if is_instance_valid(_scope):
		var current: float = _draft.scale
		if current >= 2.:
			_scope.zoom(1. / current, _scope.size * .5)
		else:
			_scope.zoom(1.46, _scope.size * .5)


func _reset():
	if is_instance_valid(_scope):
		_scope.face("")


func key(_d, event: InputEventKey) -> bool:
	if not is_instance_valid(_scope) or not event.pressed:
		return false
	if event.keycode >= KEY_1 and event.keycode <= KEY_6:
		_scope.face(FACES[event.keycode - KEY_1])
		return true
	if event.shift_pressed:
		var directions := {KEY_LEFT: Vector2.LEFT, KEY_RIGHT: Vector2.RIGHT, KEY_UP: Vector2.UP, KEY_DOWN: Vector2.DOWN}
		if directions.has(event.keycode):
			_scope.slide(directions[event.keycode] * 18.)
			return true
	match event.keycode:
		KEY_LEFT: _scope.spin(Vector2.LEFT * .128)
		KEY_RIGHT: _scope.spin(Vector2.RIGHT * .128)
		KEY_UP: _scope.spin(Vector2.UP * .128)
		KEY_DOWN: _scope.spin(Vector2.DOWN * .128)
		KEY_KP_ADD, KEY_EQUAL, KEY_PLUS: _scope.zoom(1.14, _scope.size * .5)
		KEY_KP_SUBTRACT, KEY_MINUS: _scope.zoom(1. / 1.14, _scope.size * .5)
		KEY_HOME: _reset()
		_: return false
	return true

