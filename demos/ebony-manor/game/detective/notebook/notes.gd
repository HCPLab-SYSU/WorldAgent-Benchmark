extends RefCounted
## Hypotheses are player annotations. The local service accepts one prepend
## or one deletion per write, never replacement of an earlier checkpoint.

const Folio = preload("res://detective/notebook/folio.gd")
const RELATIONS = ["相互支持", "时间冲突", "身份待核", "说法矛盾"]
const PAGE_SIZE := 8
var files: Dictionary = {}
var choices: Dictionary = {}
var notes: Array = []
var draft: Dictionary = {}
var counter: Label
var save: Button
var records: Array = []
var heading: Label
var empty: Label
var disclosures: Dictionary = {}
var catalog: Dictionary = {}
var remove_rows: Dictionary = {}
var confirm_row: HBoxContainer
var results: Array = []
var displayed: Array = []
var links: Dictionary = {}
var list: VBoxContainer
var page_label: Label
var back_page: Button
var next_page: Button
var first_page: Button
var last_page: Button


func build(d, root):
	var u = d.ui
	var f = d.frame
	var page = u.page(root, "推理笔记", Folio.kicker(d), 1460, 828)
	var area = u.row(page, 18)
	u.expand(area)
	var left = u.col(area)
	left.custom_minimum_size.x = 484
	var seen = Folio.visible_evidence(f)
	seen.reverse()
	for e in seen:
		files[e.id] = e
		catalog[e.id] = {"caption": Folio.chapter_tag(e) + Folio.title(e)}
	notes = f.get("notes", []).filter(func(n): return int(n.at) <= int(f.revision))
	if notes:
		disclosures = Folio.disclosures(f)
	heading = u.heading(left, "", 24)
	u.label(left, "笔记随案卷保存在本机，不会发送给模型。要验证判断，还需回到现场寻找依据。", 18, u.MUTED)
	var filter = u.edit(left, "查关系、笔记、材料或原话，空格组合")
	filter.set_meta("qa", "notes:filter")
	filter.clear_button_enabled = true
	filter.text = d.arg.get("filter", "")
	filter.text_changed.connect(_filter.bind(d))
	for i in notes.size():
		var note = notes[i]
		if note.from in files and note.to in files:
			records.append({"index": i})
	if records.size() > PAGE_SIZE:
		var pager = u.row(left, 6)
		first_page = u.btn(pager, "首页", _turn.bind(d, -records.size()), "quiet", "notes:first")
		back_page = u.btn(pager, "上页", _turn.bind(d, -1), "line", "notes:prev")
		back_page.tooltip_text = "上一页    Page Up"
		page_label = u.label(pager, "", 17, u.GOLD)
		page_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		next_page = u.btn(pager, "下页", _turn.bind(d, 1), "line", "notes:next")
		next_page.tooltip_text = "下一页    Page Down"
		last_page = u.btn(pager, "末页", _turn.bind(d, records.size()), "quiet", "notes:last")
	empty = u.label(left, "", 20, u.MUTED)
	list = u.scroll(left)
	d.arg.erase("drop")
	_filter(filter.text, d, true)
	if not Folio.writable(d) or files.size() < 2:
		var paper = u.box(area, "paper", 28)
		u.expand(paper.get_parent())
		Folio.stamp(d, paper, "推理手记")
		u.spacer(paper)
		u.heading(paper, "对照两份材料", 30, u.INK)
		var tip = "回看和结案时只能查阅已有笔记。"
		if Folio.writable(d):
			tip = "至少取得两份材料后，可以摘取两边的原话，记下你发现的矛盾或联系。"
		u.label(paper, tip, 21, u.INK)
		u.spacer(paper)
	else:
		_editor(d, area)
	var footer = u.row(page)
	u.btn(footer, "查看案卷材料", _inspect.bind(d), "line", "notes:evidence")
	u.spacer(footer)
	Folio.back(d, footer, "合上笔记")


func _filter(query: String, d, restore := false):
	if not restore:
		_cancel(d)
		d.arg.erase("anchor")
	d.arg.filter = query
	var terms = Folio.words(query)
	results.clear()
	for entry in records:
		if not terms.is_empty() and not entry.has("search"):
			var note = notes[entry.index]
			entry.search = " ".join([note.relation, note.text, "第%d步" % int(note.at),
				_searchable(note.from), _searchable(note.to)]).to_lower()
		if terms.is_empty() or Folio.matches(entry.search, terms):
			results.append(entry.index)
	heading.text = "我的假设    /    %d 条" % results.size()
	empty.visible = results.is_empty()
	empty.text = "还没有记录假设。" if records.is_empty() else "没有匹配的假设，试试减少关键词。"
	var target = int(d.arg.get("note_page", 0)) if restore else 0
	var anchor = -1
	if restore and d.arg.has("anchor"):
		anchor = int(d.arg.get("anchor_index", -1))
		if anchor < 0 or anchor >= notes.size() or notes[anchor] != d.arg.anchor:
			anchor = notes.find(d.arg.anchor)
	if anchor in results:
		target = floori(results.find(anchor) / float(PAGE_SIZE))
	_render(d, target)
	if anchor in results and links.has(anchor):
		Folio.scroll_to(links[anchor])


func _render(d, target: int):
	var last = maxi(0, ceili(results.size() / float(PAGE_SIZE)) - 1)
	var current = clampi(target, 0, last)
	d.arg.note_page = current
	if page_label:
		first_page.disabled = current == 0
		back_page.disabled = current == 0
		next_page.disabled = current == last
		last_page.disabled = current == last
		page_label.text = "%d / %d" % [current + 1, last + 1] if results else "—"
	list.get_parent().visible = not results.is_empty()
	if results.is_empty():
		return
	var start = current * PAGE_SIZE
	var subset = results.slice(start, start + PAGE_SIZE)
	if displayed == subset:
		return
	remove_rows.clear()
	links.clear()
	Folio.clear(list)
	list.get_parent().scroll_vertical = 0
	displayed = subset
	for index in displayed:
		_record(d, list, notes[index], index)


func _turn(d, direction: int):
	if results.is_empty() or not page_label:
		return
	if (direction < 0 and back_page.disabled) or (direction > 0 and next_page.disabled):
		return
	_cancel(d)
	d.arg.erase("anchor")
	_render(d, int(d.arg.note_page) + direction)
	links[displayed.front()].grab_focus()


func _searchable(id: String) -> String:
	if not catalog[id].has("search"):
		catalog[id].search = Folio.searchable(files[id])
	return catalog[id].search


func _inspect(d):
	var args = {}
	if draft.get("from", "") in files and draft.get("to", "") in files:
		args = {"pinned_material": draft.from, "id": draft.to}
	d.arg.erase("drop")
	d.push("journal", args)


func _open(d, note, route: String, args: Dictionary):
	d.arg.anchor = note
	for index in displayed:
		if is_same(note, notes[index]):
			d.arg.anchor_index = index
			break
	d.arg.erase("drop")
	d.push(route, args)


func _record(d, parent, note, index):
	var u = d.ui
	var card = u.box(parent, "panel")
	var top = u.row(card)
	var title = u.heading(top, note.relation, 21)
	title.clip_text = true
	title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	title.custom_minimum_size.x = 200
	u.spacer(top)
	u.label(top, "第 %d 步记下" % int(note.at), 16, u.MUTED, false)
	for item in [note.from, note.to]:
		var e = files[item]
		var source = u.row(card, 6)
		var citation = Folio.browse(d, source, catalog[item].caption, _open.bind(d, note, "journal", {"id": item}),
			"notes:source:%d:%s" % [index, item])
		if item == note.from:
			links[index] = citation
		var rev = Folio.found_at(d.frame, e, disclosures)
		if rev >= 0:
			u.btn(source, "归档 #%d" % rev, _open.bind(d, note, "history", {"mode":"steps","revision":rev}),
				"line", "notes:archive:%d:%s" % [index, item])
	u.label(card, note.text if note.text else "待核实", 19)
	var row = u.row(card, 6)
	var pair = {"pinned_material": note.from, "id": note.to}
	u.btn(row, "对照原文", _open.bind(d, note, "journal", pair), "line", "notes:pair:%d" % index)
	var step = {"mode":"steps", "revision":int(note.at)}
	u.btn(row, "记下时的足迹", _open.bind(d, note, "history", step), "line", "notes:step:%d" % index)
	if Folio.writable(d):
		u.spacer(row)
		remove_rows[index] = u.btn(row, "移除", _ask.bind(d, index), "quiet", "notes:remove:%d" % index)


func _ask(d, index):
	_cancel(d)
	d.arg.anchor = notes[index]
	d.arg.anchor_index = index
	d.arg.drop = index
	var button = remove_rows[index]
	button.hide()
	confirm_row = d.ui.row(button.get_parent().get_parent())
	d.ui.spacer(confirm_row)
	d.ui.btn(confirm_row, "取消", _cancel.bind(d), "quiet", "notes:cancel")
	var confirm = d.ui.btn(confirm_row, "确认移除", _remove.bind(d, index), "danger", "notes:confirm")
	Folio.scroll_to(confirm)


func _cancel(d):
	if is_instance_valid(confirm_row):
		confirm_row.get_parent().remove_child(confirm_row)
		confirm_row.queue_free()
		confirm_row = null
	if d.arg.get("drop", -1) in remove_rows:
		remove_rows[d.arg.drop].show()
	d.arg.erase("drop")


func _remove(d, index):
	if index != d.arg.get("drop", -1) or notes[index] != d.arg.get("anchor", {}):
		return
	var updated = notes.duplicate(true)
	updated.remove_at(index)
	_sync(d, updated, false)


func _editor(d, area):
	var u = d.ui
	var right = u.col(area, 12)
	u.expand(right)
	draft = d.arg.get("draft", {})
	d.arg.draft = draft
	var first = draft.get("from", d.arg.get("id", ""))
	if first not in files:
		first = files.keys()[0]
	var second = files.keys()[1] if first == files.keys()[0] else files.keys()[0]
	var compare = u.row(right, 12)
	u.expand(compare)
	for key in ["from", "to"]:
		var sheet = u.box(compare, "paper", 18)
		u.expand(sheet.get_parent())
		Folio.stamp(d, sheet, "甲" if key == "from" else "乙")
		var input = u.edit(sheet, "搜索材料或原话")
		input.set_meta("qa", "notes:search:" + key)
		input.custom_minimum_size.y = 42.
		input.clear_button_enabled = true
		input.text = draft.get(key + "_query", "")
		var option = Folio.select(d, sheet, "notes:" + key)
		var preview = u.scroll(sheet)
		choices[key] = {"option": option, "body": preview}
		if draft.get(key, "") not in files:
			draft[key] = first if key == "from" else second
		input.text_changed.connect(_fill.bind(key, d))
		option.item_selected.connect(_choose.bind(key, d))
		_fill(input.text, key, d)
	var details = u.row(right)
	u.heading(details, "两者的关系", 22)
	var relation = Folio.select(d, details, "notes:relation")
	for text in RELATIONS:
		relation.add_item(text)
	relation.select(maxi(0, RELATIONS.find(draft.get("relation", ""))))
	draft.relation = relation.get_item_text(relation.selected)
	relation.item_selected.connect(func(i): draft.relation = RELATIONS[i])
	u.spacer(details)
	counter = u.label(details, "", 17, u.MUTED, false)
	var field = TextEdit.new()
	right.add_child(field)
	field.set_meta("qa", "notes:text")
	field.add_theme_font_override("font", u.sans)
	field.add_theme_font_size_override("font_size", 20)
	field.add_theme_color_override("font_color", u.TEXT)
	field.add_theme_stylebox_override("normal", u.skin(u.INK, u.RULE, 12))
	field.add_theme_stylebox_override("focus", u.skin(Color.TRANSPARENT, u.GOLD, 12))
	field.custom_minimum_size.y = 127
	field.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	field.placeholder_text = "写下你的判断，或留空待核实……"
	field.text = draft.get("text", "")
	field.text_changed.connect(func():
		draft.text = field.text
		_status(d)
	)
	var row = u.row(right)
	u.label(row, "假设只作为个人笔记，不能替代陈述时的证据。", 17, u.MUTED)
	save = u.btn(row, "记下假设", _save.bind(d), "gold", "notes:save")
	_status(d)


func _fill(query: String, key: String, d):
	var choice = choices[key]
	var option = choice.option
	draft[key + "_query"] = query
	var terms = Folio.words(query)
	if choice.get("terms") == terms:
		return
	choice.terms = terms
	var ids: Array = []
	for id in files:
		if terms.is_empty() or Folio.matches(_searchable(id), terms):
			ids.append(id)
	if choice.get("ids") == ids:
		return
	choice.ids = ids
	option.clear()
	var selected = 0
	for id in ids:
		var index = option.item_count
		option.add_item(catalog[id].caption)
		option.set_item_metadata(index, id)
		if id == draft[key]:
			selected = index
	option.disabled = option.item_count == 0
	if option.disabled:
		option.text = "没有匹配项"
		selected = -1
	else:
		option.select(selected)
	_choose(selected, key, d)


func _choose(index, key, d):
	var body = choices[key].body
	var option = choices[key].option
	draft[key] = "" if index < 0 else option.get_item_metadata(index)
	if choices[key].get("shown") == draft[key]:
		return
	choices[key].shown = draft[key]
	Folio.clear(body)
	if draft[key] in files:
		var e = files[draft[key]]
		d.ui.label(body, e.source + "    /    " + d.format_time(e.time), 17, d.ui.RUST)
		d.ui.label(body, e.text, 20, d.ui.INK)
	body.get_parent().scroll_vertical = 0
	_status(d)


func _status(d):
	if not is_instance_valid(save):
		return
	var length = draft.get("text", "").length()
	var problem = ""
	if notes.size() >= 128:
		problem = "已记满 128 条，请先整理"
	elif draft.from not in files or draft.to not in files:
		problem = "请选取两份材料"
	elif draft.from == draft.to:
		problem = "请选不同的材料"
	elif length > 320:
		problem = "已超出 %d 字" % (length-320)
	save.disabled = problem != ""
	counter.text = problem if problem else "%d / 320 字" % length
	counter.add_theme_color_override("font_color", d.ui.RED if problem else d.ui.MUTED)


func _save(d):
	if save.disabled:
		return
	var updated = notes.duplicate(true)
	updated.push_front({"from": draft.from, "to": draft.to, "relation": draft.relation,
		"text": draft.get("text", "").strip_edges(), "at": int(d.frame.revision)})
	_sync(d, updated, true)


func _sync(d, updated: Array, adding: bool):
	if not Folio.writable(d) or d.busy:
		return
	var packet = {"run_id": d.frame.run_id, "revision": int(d.frame.revision),
		"notes": updated, "request_id": d.id()}
	d.request("notes", packet, func(response):
		if d.review or d.frame.run_id != response.run_id or int(d.frame.revision) != int(response.revision):
			return
		d.frame.notes = response.notes
		if d.page == "notes":
			var removed = int(d.arg.get("drop", 0))
			d.arg.erase("drop")
			d.arg.erase("anchor")
			if adding:
				d.arg.erase("note_page")
				d.arg.erase("filter")
				d.arg.erase("draft")
			elif not response.notes.is_empty():
				d.arg.anchor_index = mini(removed, response.notes.size()-1)
				d.arg.anchor = response.notes[d.arg.anchor_index]
			d.redraw()
		d.toast("已记下假设。" if adding else "已移除假设。")
	)


func key(d, event: InputEventKey) -> bool:
	if d.arg.has("drop") and event.keycode == KEY_ESCAPE:
		_cancel(d)
		return true
	if page_label and event.keycode in [KEY_PAGEUP, KEY_PAGEDOWN]:
		var focus = list.get_viewport().gui_get_focus_owner()
		if focus is LineEdit or focus is TextEdit or focus is OptionButton:
			return false
		_turn(d, -1 if event.keycode == KEY_PAGEUP else 1)
		return true
	return false
