extends RefCounted

const Folio = preload("res://detective/notebook/folio.gd")
const Records = preload("res://detective/notebook/records.gd")
const Ribbon = preload("res://detective/notebook/ribbon.gd")
const Sheet = preload("res://detective/notebook/step_sheet.gd")
const EntryWindow = preload("res://detective/notebook/entry_window.gd")
const MODES = {"overview": "分岔总览", "path": "本章路径", "steps": "逐步记录", "causal": "因果图", "rules":"局内规则"}
const TYPES = ["全部来源", "联网规则", "有复查条件", "离线回退", "本地规则"]
var data = Records.new()
var rows: Array = []
var entries: Dictionary = {}
var available: Dictionary = {}
var empty: VBoxContainer
var columns: VBoxContainer
var side: VBoxContainer
var notice: Label
var counter: Label
var search: LineEdit
var ribbon
var scope: OptionButton
var previous_choice: Button
var next_choice: Button
var return_link: Button
var filters: HBoxContainer
var footer: HBoxContainer
var slots: Array = []
var window
var shown_mode := ""
var shown_id := ""


func build(d, root):
	var u = d.ui
	data.index(d.frame, d.saves, d.review or d.frame.get("reviewing", false))
	if d.arg.has("confirm_branch"):
		_confirm_switch(d, root)
		return
	if d.arg.has("confirm_rev"):
		confirm(d, root)
		return
	if not d.arg.has("mode"):
		d.arg.mode = "steps" if d.arg.has("revision") or d.arg.has("scope") else "overview"
	var mode = d.arg.mode
	if not d.arg.has("scope"):
		d.arg.scope = int(d.frame.chapter) if mode == "path" else 0
	var page = u.page(root, "调查足迹", Folio.kicker(d), 1460, 826)
	filters = u.row(page, 10)
	var panes = u.row(page, 22)
	u.expand(panes)
	var left = u.col(panes, 10)
	left.custom_minimum_size.x = 720
	var caption = u.row(left)
	notice = u.label(caption, "", 17, u.MUTED)
	counter = u.label(caption, "", 17, u.GOLD, false)
	var scroll = u.scroll(left)
	var container = u.row(scroll, 0)
	ribbon = Ribbon.new()
	columns = u.col(container, 9)
	ribbon.column = columns
	container.add_child(ribbon)
	container.move_child(ribbon, 0)
	u.expand(columns, false)
	window = EntryWindow.new(scroll.get_parent(), columns, ribbon)
	side = u.col(panes)
	u.expand(side)
	u.line(page)
	footer = u.row(page)
	_view(d)


# Reuse the current public snapshot while switching tabs. A different page,
# save, revision or review creates a fresh History object in Notebook.build.
func _view(d):
	var u = d.ui
	var mode = d.arg.mode
	Folio.clear(filters)
	Folio.clear(footer)
	previous_choice = null
	next_choice = null
	for id in MODES:
		u.btn(filters, MODES[id], _change.bind(d, id), "selected" if mode == id else "quiet", "history:"+id)
	u.spacer(filters)
	if mode == "rules":
		var kind = Folio.select(d, filters, "history:rule_source")
		for title in TYPES:
			kind.add_item(title)
		kind.select(int(d.arg.get("rule_type", 0)))
		kind.item_selected.connect(_rule_source.bind(d))
	scope = Folio.scope(d, filters, "history:scope", int(d.arg.scope), _scope.bind(d))
	search = u.edit(filters, "空格组合关键词，#12 查第12步")
	search.set_meta("qa", "history:search")
	search.custom_minimum_size.x = 300
	search.text = d.arg.get("query", "")
	search.clear_button_enabled = true
	search.text_changed.connect(_query.bind(d))
	if d.review:
		u.btn(footer, "结束回看", func(): d.exit_review(), "gold", "review:exit")
	else:
		u.btn(footer, "回看抵庄", _review.bind(d, 0), "line", "review:0")
	u.btn(footer, "案件簿", func(): d.push("journal"), "line", "history:journal")
	return_link = u.btn(footer, "返回引用处", _return_link.bind(d), "line", "history:return_link")
	return_link.visible = not d.arg.get("trace", []).is_empty()
	u.spacer(footer)
	if mode in ["overview", "path", "steps"]:
		previous_choice = u.btn(footer, "上一处抉择", _seek_choice.bind(d, -1), "line", "history:prev_choice")
		next_choice = u.btn(footer, "下一处抉择", _seek_choice.bind(d, 1), "line", "history:next_choice")
		for button in [previous_choice, next_choice]:
			button.tooltip_text = "在当前列表中定位决定、推断或陈述。只浏览记录，不创建分支。"
	u.label(footer, "↑ ↓  逐步浏览", 17, u.MUTED, false)
	u.btn(footer, "回看截止步" if d.review else "返回最新", _latest.bind(d), "line", "history:latest")
	Folio.back(d, footer)
	if shown_mode != mode:
		_prepare_entries(d)
		shown_mode = mode
		shown_id = ""
	_refresh(d)


func _change(d, mode):
	d.arg.erase("trace")
	d.arg.mode = mode
	d.arg.query = ""
	d.arg.scope = int(d.frame.chapter) if mode == "path" else 0
	_view(d)


func _query(value: String, d):
	d.arg.query = value
	_refresh(d)


func _scope(value: int, d):
	d.arg.scope = value
	_refresh(d)


func _rule_source(value: int, d):
	d.arg.rule_type = value
	_refresh(d)


func _rule_status(row) -> String:
	for proc in row.get("procedures", []):
		if proc.has("review"):
			return "已执行复查" if proc.review.applied else "跳过复查"
	return ""


func _rule_matches(row, kind: int) -> bool:
	var source = row.entry.get("source", "")
	match kind:
		1: return source == "online"
		2: return _rule_status(row) != ""
		3: return source == "fallback"
		4: return source == "offline"
	return source in ["online", "fallback", "offline"]


func _search_text(d, row) -> String:
	var words: Array = [row.title, row.kind, row.get("text", ""), d.format_time(row.time), str(row.rev)]
	if "entry" in row:
		words.append(Folio.SOURCES.get(row.entry.get("source"), ""))
		words.append(_rule_status(row))
	if row.has("room"):
		words.append(d.room_name(row.room))
	for clue in row.files:
		words.append(clue.source + clue.title + clue.text)
	for echo in row.get("echo", []):
		words.append(echo.actor + echo.label)
	for point in row.get("marks", []):
		words.append(point.label)
	for proc in row.get("procedures", []):
		words.append(Folio.SOURCES.get(proc.source, ""))
		for item in proc.steps:
			words.append(" ".join(item.labels))
	return " ".join(words).to_lower()


func _prepare_entries(d):
	var u = d.ui
	available.clear()
	if is_instance_valid(empty):
		columns.remove_child(empty)
		empty.queue_free()
	var causal: bool = d.arg.mode == "causal"
	var pool = data.causes if causal else data.steps
	ribbon.causal = causal
	notice.text = "连线表示已知依据，选择一项追溯来路。" if causal else "金线按行动先后排列，青线标出所选记录的依据与引用。"
	if d.arg.mode == "rules":
		notice.text = "只显示侦探可见的行动。选择一项，查看当时采用的规则与现场判定。"
	for row in pool:
		if d.arg.mode == "overview" and not row.major:
			continue
		if d.arg.mode == "path" and not row.important:
			continue
		if d.arg.mode == "rules" and not _rule_matches(row, 0):
			continue
		var name = row.title
		var detail = Folio.chapter(d.frame, row.chapter)
		if causal:
			detail += "    ·    " + d.format_time(row.learned) + " 获知"
		else:
			if d.arg.mode == "path" and row.files and not row.closing:
				name = row.files[0].title
			detail += "    ·    " + d.room_name(row.room)
			if row.side:
				detail += "    ·    %d 条相连路线" % row.side.size()
			if row.echo:
				detail += "    ·    回响"
		var badge = row.kind
		if d.arg.mode == "rules":
			badge = Folio.SOURCES.get(row.entry.get("source"), "行动")
			var status = _rule_status(row)
			if status:
				detail += "    /    " + status
		var primary = "%s    %s    /    %s" % [d.format_time(row.time), badge, name]
		var secondary = "第 %d 步    ·    %s" % [row.rev, detail]
		var tag = ("cause:" if causal else "step:") + row.key
		var action = _show.bind(d, row.key, true)
		var slot = available.size()
		if slot == slots.size():
			var button = Folio.tile(d, columns, tag, primary, secondary, action)
			button.set_paint(false)
			slots.append(button)
		else:
			slots[slot].assign(tag, primary, secondary, action)
		available[row.key] = {"button":slots[slot], "record":row}
	for i in range(available.size(), slots.size()):
		var unused = slots[i]
		if unused.has_meta("qa"):
			unused.remove_meta("qa")
		unused.hide()
	empty = u.col(columns)
	u.heading(empty, "还没有可显示的记录", 24)
	if causal and data.causes.is_empty():
		u.label(empty, "完成调查后，已公开的事件和材料会出现在这里。仅凭猜测建立的联系记录在推理笔记中。")
	elif d.arg.mode == "rules":
		u.label(empty, "调查时使用的规则会记录在这里。若已调查，可切换到全部来源和所有章节查看。")
	else:
		u.label(empty, "可以缩短搜索词，或选择所有章节再查一次。")
	u.btn(empty, "查看全部行动", _change.bind(d, "steps"), "line", "history:all")


func _matches(d, row: Dictionary, terms: PackedStringArray) -> bool:
	for term in terms:
		if term.begins_with("#") and term.substr(1).is_valid_int():
			if int(row.rev) != int(term.substr(1)):
				return false
		else:
			if not row.has("search"):
				row.search = _search_text(d, row)
			if not row.search.contains(term):
				return false
	return true


func _refresh(d):
	var query: String = d.arg.get("query", "").strip_edges().to_lower()
	var terms = Folio.words(query.replace("＃", "#"))
	var chapter = int(d.arg.scope)
	var rule = int(d.arg.get("rule_type", 0)) if d.arg.mode == "rules" else 0
	var question = d.arg.get("cause", "") if ribbon.causal else str(int(d.arg.get("revision", -1)))
	entries.clear()
	rows.clear()
	ribbon.buttons.clear()
	for id in available:
		var item = available[id]
		var show = (chapter == 0 or chapter == item.record.chapter)
		show = show and (rule == 0 or _rule_matches(item.record, rule))
		show = show and (terms.is_empty() or _matches(d, item.record, terms))
		if item.button.visible != show:
			item.button.visible = show
		if show:
			item.index = rows.size()
			entries[id] = item
			rows.append(item.record)
			ribbon.buttons.append(item.button)
		else:
			item.button.select_entry(false)
	ribbon.rows = rows
	window.replace(ribbon.buttons)
	ribbon.layout()
	empty.visible = rows.is_empty()
	if rows.is_empty():
		if previous_choice:
			previous_choice.disabled = true
			next_choice.disabled = true
		Folio.clear(side)
		shown_id = ""
		ribbon.show_selection("")
		counter.text = ""
		return
	_show(d, question if question in entries else rows.back().key, true)


func _choice_index(current: int, direction: int) -> int:
	var index = current + direction
	while index >= 0 and index < rows.size():
		if rows[index].choice or rows[index].before >= 0:
			return index
		index += direction
	return -1


func _seek_choice(d, direction: int):
	if ribbon.selected not in entries:
		return
	var index = _choice_index(entries[ribbon.selected].index, direction)
	if index >= 0:
		_show(d, rows[index].key, true)


func _show(d, id: String, scroll: bool):
	if id not in entries:
		return
	var u = d.ui
	var old = ribbon.selected
	if old != id and old in entries:
		Folio.mark(d, entries[old].button, false)
	ribbon.show_selection(id)
	Folio.mark(d, entries[id].button, true)
	if scroll:
		Folio.scroll_to(entries[id].button)
	var row = entries[id].record
	var current = entries[id].index
	counter.text = "%d / %d" % [current+1, rows.size()]
	if previous_choice:
		previous_choice.disabled = _choice_index(current, -1) < 0
		next_choice.disabled = _choice_index(current, 1) < 0
	d.arg.revision = row.rev
	if d.arg.mode == "causal":
		d.arg.cause = id
	if shown_id == id:
		return
	shown_id = id
	Folio.clear(side)
	Sheet.draw(d, side, row, d.arg.mode == "causal", _jump.bind(d))
	var buttons = u.row(side, 10)
	var moment = data.by_rev[row.rev]
	if (row.rev != 0 or d.review) and (not d.review or row.rev != int(d.frame.revision)):
		u.btn(buttons, "回看此步", _review.bind(d, row.rev), "line", "review:%d" % row.rev)
	if moment.before >= 0:
		u.btn(buttons, "选择前另开分支", _ask.bind(d, moment.before), "line", "reconsider:%d" % moment.before)
	u.spacer(buttons)
	if not moment.closing:
		u.btn(buttons, "从此另开分支" if d.review else "从此重查", _ask.bind(d, row.rev), "gold", "fork:%d" % row.rev)
	elif d.arg.mode != "steps":
		u.btn(buttons, "查看逐步记录", _change.bind(d, "steps"), "gold", "history:to_steps")


func _jump(id: String, d):
	# Keep the original filtered list even when following an off-screen reference
	# forces a switch from chapter/overview to the complete timeline.
	var trace: Array = d.arg.get("trace", [])
	var origin = {"mode": d.arg.mode, "scope": d.arg.scope, "query": d.arg.get("query", ""),
		"revision": d.arg.revision, "cause": d.arg.get("cause", ""), "rule_type": d.arg.get("rule_type", 0)}
	if trace.size() >= 24:
		trace.pop_front()
	trace.append(origin)
	d.arg.trace = trace
	return_link.visible = true
	if id in entries:
		_show(d, id, true)
		return
	if d.arg.mode == "causal":
		d.arg.cause = id
	else:
		d.arg.mode = "steps"
		d.arg.revision = int(id)
	d.arg.scope = 0
	d.arg.query = ""
	_view(d)


func _return_link(d):
	if d.arg.get("trace", []).is_empty():
		return
	d.arg.merge(d.arg.trace.pop_back(), true)
	_view(d)


func _latest(d):
	d.arg.revision = int(d.frame.revision)
	_change(d, "steps")


func _review(d, rev: int):
	if not d.busy and data.by_rev.has(rev):
		d.request("review", {"run_id": d.frame.run_id, "revision": rev}, func(data_frame): d.show_past(data_frame))


func _ask(d, rev: int):
	d.arg.confirm_rev = rev
	d.redraw()


func _cancel(d):
	d.arg.erase("confirm_rev")
	d.arg.erase("confirm_branch")
	d.redraw()


func _branch(d) -> Dictionary:
	if d.review or d.frame.get("reviewing", false):
		return {}
	var target = d.arg.get("confirm_branch", {})
	var row = data.by_rev.get(target.get("rev", -1), {})
	for branch in row.get("side", []):
		if branch.run == target.get("run"):
			return branch
	return {}


func _confirm_switch(d, root):
	var branch = _branch(d)
	if branch.is_empty():
		_cancel(d)
		return
	var u = d.ui
	var route = "原案" if branch.parent else "分支"
	var page = u.page(root, "切换到%s %s" % [route, Folio.short_id(branch.run)],
		"当前案卷 %s" % Folio.short_id(d.frame.run_id), 810, 420)
	var step = int(d.arg.confirm_branch.rev)
	u.label(page, "两份案卷在第 %d 步结束后分开。切换会打开目标案卷最近一次保存的位置。" % step, 22)
	u.label(page, "当前案卷仍保留在存档中。只想查看分岔当时的现场，请取消后选择回看。", 19, u.MUTED)
	u.spacer(page)
	var actions = u.row(page)
	u.btn(actions, "留在当前案卷", _cancel.bind(d), "line", "branch:cancel")
	u.spacer(actions)
	u.btn(actions, "切换到%s" % route, _switch.bind(d), "gold", "branch:confirm")


func _switch(d):
	var branch = _branch(d)
	if d.busy or branch.is_empty():
		return
	d.request("load", {"run_id": branch.run, "request_id": d.id()}, func(result): d.adopt(result))


func confirm(d, root):
	var rev = int(d.arg.confirm_rev)
	if not data.by_rev.has(rev) or data.by_rev[rev].closing:
		_cancel(d)
		return
	var row = data.by_rev[rev]
	var u = d.ui
	var page = u.page(root, "另开一条调查路线", "原案 %s    /    第 %d 步" % [Folio.short_id(d.frame.run_id), rev], 850, 546)
	var card = u.box(page, "paper", 22)
	Folio.stamp(d, card, d.format_time(row.time) + "    ·    " + d.room_name(row.room))
	u.label(card, row.title, 23, u.INK)
	u.label(page, "新案卷保留截至第 %d 步结束时的证据和假设。后续行动只写入新分支，原案可从存档继续。" % rev, 20)
	if d.review:
		u.label(page, "确认会结束只读回看。想回到原案，请取消后选择「结束回看」。", 18, u.GOLD)
	if d.frame.get("mode", "") == "api":
		u.label(page, "重查后进行新的联网行动可能产生费用。已发生的动作不会再次请求模型。", 17, u.GOLD)
	u.spacer(page)
	var actions = u.row(page)
	u.btn(actions, "取消", _cancel.bind(d), "line", "fork:cancel")
	u.spacer(actions)
	u.btn(actions, "保留原案并重查", _fork.bind(d, rev), "gold", "fork:confirm")


func _fork(d, rev):
	if d.busy or d.arg.get("confirm_rev", -1) != rev or not data.by_rev.has(rev) or data.by_rev[rev].closing:
		return
	d.request("fork", {"run_id": d.frame.run_id, "revision": rev, "request_id": d.id()},
		func(child): d.adopt(child))


func key(d, event: InputEventKey) -> bool:
	if d.arg.has("confirm_rev") or d.arg.has("confirm_branch"):
		if event.keycode == KEY_ESCAPE:
			_cancel(d)
			return true
		return false
	if rows.is_empty() or not is_instance_valid(search) or search.has_focus() or scope.has_focus():
		return false
	var id = ribbon.selected
	if id not in entries:
		return false
	var current = entries[id].index
	match event.keycode:
		KEY_DOWN: current = mini(current+1, rows.size()-1)
		KEY_UP: current = maxi(current-1, 0)
		KEY_HOME: current = 0
		KEY_END: current = rows.size()-1
		_: return false
	_show(d, rows[current].key, true)
	entries[ribbon.selected].button.grab_focus()
	return true
