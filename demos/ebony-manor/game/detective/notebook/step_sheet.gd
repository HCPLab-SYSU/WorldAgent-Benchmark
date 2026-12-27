extends RefCounted
## Detail view for a selected, already disclosed checkpoint or causal link.

const Folio = preload("res://detective/notebook/folio.gd")
const CLAUSES = {
	"lights": "现场照明开启", "witness": "证人在场",
	"prior": "已有查访依据", "verified": "已完成核验"
}


static func draw(d, parent: Control, row: Dictionary, causal: bool, jump: Callable):
	var u = d.ui
	var page = u.box(parent, "paper", 21)
	u.expand(page.get_parent())
	Folio.stamp(d, page, "%s    /    第 %d 步" % [Folio.chapter(d.frame, row.chapter), row.rev])
	var date: String
	if causal:
		date = "事发 %s    ·    获知 %s" % [d.format_time(row.time), d.format_time(row.learned)]
	else:
		date = "%s    ·    %s    /    %s" % [
			d.format_time(row.time), d.room_name(row.room), Folio.SOURCES.get(row.entry.get("source"), "调查记录")
		]
	u.label(page, date, 18, u.RUST)
	var body = u.scroll(page)
	var title: Label = u.heading(body, row.title, 26, u.INK)
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if causal:
		if row.time != row.learned:
			u.label(body, "这件事发生在先，侦探后来才得知。回看将定位在获知这件事的时刻。", 18, u.TEAL)
		u.label(body, "此处只列出已经获得的观察与关联。", 17, u.TEAL)
	else:
		if row.echo:
			for echo in row.echo:
				u.label(body, "已知回响    /    %s    ·    %s" % [echo.actor, echo.label], 19, u.TEAL)
		for procedure in row.procedures:
			_procedure(d, body, procedure)
		if row.get("quick_steps", []):
			u.heading(body, "行动过程", 20, u.RUST)
			for text in row.quick_steps:
				u.label(body, text, 18, u.INK)
		if row.entry.get("chosen", ""):
			u.label(body, "你的选择    " + row.entry.chosen, 21, u.TEAL)
		if row.text and row.text not in [row.title, row.entry.get("chosen")]:
			u.label(body, row.text, 20, u.INK)
		var copied = row.files.map(func(e): return e.id)
		for point in row.marks:
			if point.id not in copied and point.label not in [row.title, row.text, row.entry.get("chosen")]:
				u.label(body, "%s    %s" % [d.format_time(point.time), point.label], 18, u.TEAL)
	for file in row.files:
		Folio.browse(d, body, "案卷    /    " + Folio.title(file), Folio.evidence.bind(d, file.id),
			"step_file:"+file.id, "selected")
		if causal:
			u.label(body, file.text, 19, u.INK)
	if not causal:
		_annotations(d, body, row.rev)
	if not causal and row.side and not d.review and not d.frame.get("reviewing", false):
		u.heading(body, "相连的案卷", 20, u.RUST)
		for branch in row.side:
			var text = ("原案" if branch.parent else "分支") + "    ·    " + Folio.short_id(branch.run)
			Folio.browse(d, body, text + "    /    切换案卷…", _ask_switch.bind(d, branch.run, row.rev), "step_load:"+branch.run, "line")
	for title_text in ["出示材料", "查访依据"]:
		var refs = row.parents.filter(func(p): return p.type == title_text)
		_refs(d, body, title_text, refs, jump)
	_refs(d, body, "随后引用", row.children, jump)


static func _annotations(d, body, rev: int):
	var notes = d.frame.get("notes", [])
	if not notes or rev > int(d.frame.revision):
		return
	var visible = {}
	for file in Folio.visible_evidence(d.frame):
		visible[file.id] = file
	for index in notes.size():
		var note = notes[index]
		if int(note.at) != rev or note.from not in visible or note.to not in visible:
			continue
		var text = "个人假设    /    %s    ·    %s 与 %s" % [note.relation,
			Folio.title(visible[note.from]), Folio.title(visible[note.to])]
		Folio.browse(d, body, text, d.push.bind("notes", {"anchor": note, "anchor_index": index}), "step_note:%d" % index, "paper")


static func _ask_switch(d, run: String, rev: int):
	if d.busy or d.review or d.frame.get("reviewing", false):
		return
	d.arg.confirm_branch = {"run": run, "rev": rev}
	d.redraw()


static func _refs(d, area, title: String, refs: Array, jump: Callable):
	if refs.is_empty():
		return
	d.ui.heading(area, title, 20, d.ui.RUST)
	for ref in refs:
		var text = "第 %d 步    /    %s" % [ref.rev, ref.title]
		Folio.browse(d, area, text, jump.bind(ref.key), "step_ref:"+ref.key, "paper")


static func _procedure(d, parent, proc: Dictionary):
	var u = d.ui
	var record = u.box(parent, "gold", 15)
	record.add_theme_constant_override("separation", 6)
	var caption = u.row(record)
	u.heading(caption, "行动过程", 21, u.GOLD)
	u.spacer(caption)
	var actions = record
	if proc.has("review"):
		var decision: Dictionary = proc.review
		var result = "已执行复查" if decision.applied else "跳过复查"
		var tone = u.GREEN if decision.applied else u.GOLD
		var line = u.label(caption, "局内规则    /    " + result, 19, tone, false)
		line.set_meta("qa", "rule:decision")
		u.line(record)
		var fields = u.row(record, 20)
		var checks = u.col(fields, 5)
		checks.custom_minimum_size.x = 249
		actions = u.col(fields, 5)
		u.expand(actions, false)
		var head = u.row(checks)
		u.label(head, "复查条件", 17, u.GOLD)
		for title in ["要求","实际"]:
			u.label(head, title, 17, u.GOLD, false).custom_minimum_size.x = 44
		u.label(actions, "执行顺序    /    相对分钟", 17, u.GOLD)
		for key in CLAUSES:
			if key not in decision.when:
				continue
			var condition = u.row(checks)
			u.label(condition, CLAUSES[key], 17, u.TEXT)
			var want = decision.when[key]
			var actual = decision.actual[key]
			u.label(condition, _yes(want), 17, u.TEXT, false).custom_minimum_size.x = 44
			u.label(condition, _yes(actual), 17, u.GREEN if want == actual else u.RED, false).custom_minimum_size.x = 44
	else:
		u.label(caption, proc.actor + "    /    相对分钟", 17, u.GOLD, false)
	var simultaneous := false
	for step in proc.steps:
		var line = u.row(actions, 7)
		u.label(line, "+%02d" % int(step.at), 17, u.GOLD, false)
		u.label(line, " ＋ ".join(step.labels), 17)
		if step.labels.size() > 1:
			simultaneous = true
	if proc.has("review"):
		u.line(record)
		u.label(record, "复查开始时，现场须满足全部条件。" + ("同一行的动作同时开始。" if simultaneous else ""), 16, u.MUTED)
	elif simultaneous:
		u.label(record, "同一行的动作同时开始。", 16, u.MUTED)


static func _yes(value) -> String:
	return "是" if value else "否"
