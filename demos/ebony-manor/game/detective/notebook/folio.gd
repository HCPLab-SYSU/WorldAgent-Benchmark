extends RefCounted
## Shared bindings for visible case records. Never reads scripts, solutions or private plans.

const PaperStock = preload("res://detective/notebook/paper_stock.gd")
const Entry = preload("res://detective/notebook/entry.gd")
const NUM = ["〇", "一", "二", "三", "四", "五", "六", "七", "八"]
const PARTS = ["", "余温", "两只杯子", "无人回来的路", "被截断的长音", "两个约定", "灰烬的证词", "第十三个名字", "黎明之前"]
const QUICK = ["", "墨迹", "一人两处", "九点钟声", "最后的陈述"]
const SOURCES = {"local": "本地执行", "offline": "本地事件规则", "online": "联网事件规则", "fallback": "离线回退"}


static func short_id(run_id) -> String:
	return str(run_id).left(6).to_upper()


static func chapter(f: Dictionary, at := 0) -> String:
	var index := at if at > 0 else int(f.get("chapter", 1))
	var parts := PARTS if f.get("campaign", false) else QUICK
	if index >= parts.size() or index < 1:
		return "调查记录"
	return "第%s章  %s" % [NUM[index], parts[index]]


static func kicker(d) -> String:
	var f: Dictionary = d.frame
	var name := "雪夜长卷" if f.get("campaign", false) else ("全庄园快案" if f.full else "经典六区")
	var marker = ""
	if d.review or f.get("reviewing", false):
		marker = "    /    回看第 %d 步 · 只读" % int(f.revision)
	elif f.get("parent_id") and f.get("fork_revision") != null and int(f.fork_revision) <= int(f.revision):
		marker = "    /    从 %s 第 %d 步分出" % [short_id(f.parent_id), int(f.fork_revision)]
	return "%s    /    %s    ·    案卷 %s%s" % [name, chapter(f), short_id(f.run_id), marker]


static func present(f: Dictionary, id: String) -> bool:
	for a in f.get("actions", []):
		if a.id == id:
			return true
	return false


static func writable(d) -> bool:
	return not d.review and not d.frame.get("reviewing", false) and not d.frame.get("ending")


static func visible_evidence(f: Dictionary) -> Array:
	var seen: Array = []
	for e in f.get("evidence", []):
		if int(e.get("chapter", 1)) <= int(f.chapter) and int(e.time) <= int(f.time):
			seen.append(e)
	return seen


static func title(e: Dictionary) -> String:
	var side = str(e.id).contains(":x_")
	return ("支线 · " if side else "") + e.title


static func evidence(d, id: String):
	d.push("journal", {"id": id})


static func words(query: String) -> PackedStringArray:
	return query.strip_edges().to_lower().replace("　", " ").replace("\t", " ").split(" ", false)


static func matches(text: String, terms: PackedStringArray) -> bool:
	for term in terms:
		if not text.contains(term):
			return false
	return true


static func searchable(e: Dictionary) -> String:
	return " ".join([chapter_tag(e), title(e), e.source, e.text]).to_lower()


static func disclosures(f: Dictionary) -> Dictionary:
	var result := {}
	for point in f.get("nodes", []):
		if int(point.revision) <= int(f.revision) and int(point.time) <= int(f.time) and point.id not in result:
			result[point.id] = int(point.revision)
	return result


static func found_at(f: Dictionary, e: Dictionary, index: Dictionary) -> int:
	if index.has(e.id):
		return index[e.id]
	# Campaign steps may share a clock time. Without a matching node we
	# cannot infer which one actually disclosed this material.
	if not f.get("campaign", false):
		for row in f.get("history", []):
			if int(row.revision) <= int(f.revision) and int(e.time) <= int(row.time) and int(row.time) <= int(f.time):
				return int(row.revision)
	return -1


static func step(d, rev: int):
	d.push("history", {"mode": "steps", "revision": rev})


static func back(d, parent: Control, text := "返回"):
	d.ui.btn(parent, text, func(): d.back(), "line", "notebook:back")


static func clear(parent: Control):
	for node in parent.get_children():
		parent.remove_child(node)
		node.queue_free()


static func select(d, parent, tag: String) -> OptionButton:
	var u = d.ui
	var node := OptionButton.new()
	parent.add_child(node)
	node.set_meta("qa", tag)
	node.custom_minimum_size = Vector2(170, 46)
	node.fit_to_longest_item = false
	node.clip_text = true
	node.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	node.add_theme_font_override("font", u.sans)
	node.add_theme_font_size_override("font_size", 18)
	node.add_theme_color_override("font_color", u.TEXT)
	node.add_theme_color_override("font_hover_color", u.GOLD)
	node.add_theme_stylebox_override("normal", u.skin(u.INK, u.RULE, 10))
	node.add_theme_stylebox_override("hover", u.skin(u.TEAL, u.GOLD, 10))
	node.add_theme_stylebox_override("pressed", u.skin(u.TEAL, u.GOLD, 10))
	var menu := node.get_popup()
	menu.add_theme_font_override("font", u.sans)
	menu.add_theme_font_size_override("font_size", 18)
	menu.add_theme_constant_override("v_separation", 10)
	menu.add_theme_stylebox_override("panel", u.skin(u.INK, u.RULE, 12))
	menu.add_theme_stylebox_override("hover", u.skin(u.TEAL, u.GOLD, 0))
	menu.add_theme_color_override("font_color", u.TEXT)
	menu.add_theme_color_override("font_hover_color", u.GOLD)
	return node


static func scope(d, parent, tag: String, initial: int, fn: Callable) -> OptionButton:
	var node = select(d, parent, tag)
	node.add_item("所有章节", 0)
	for i in range(1, int(d.frame.chapter) + 1):
		node.add_item(chapter(d.frame, i), i)
	node.select(clampi(initial, 0, node.item_count - 1))
	node.custom_minimum_size.x = 248
	node.item_selected.connect(fn)
	return node


static func tile(d, parent, tag: String, primary: String, secondary: String, fn: Callable) -> Button:
	var button = Entry.new()
	button.setup(d, parent, tag, primary, secondary, fn)
	parent.add_child(button)
	return button


static func mark(d, button: Button, chosen: bool):
	if button is Entry:
		button.select_entry(chosen)
		return
	var u = d.ui
	var bg := Color("21484b") if chosen else Color("11232c")
	var rim := Color(u.GOLD, .84) if chosen else Color(u.RULE, .3)
	var style: StyleBoxFlat = u.skin(bg, rim, 0, 4)
	style.border_width_left = 4 if chosen else 1
	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("hover", u.skin(Color("265052"), u.GOLD, 0, 4))


static func scroll_to(child: Control):
	var parent = child.get_parent()
	while parent != null:
		if parent is ScrollContainer:
			# Container layout spans multiple sort passes. A request made
			# while rebuilding a long list must not scroll to an older item.
			parent.set_meta("reveal", child.get_instance_id())
			_reveal_after_layout(parent, child)
			return
		parent = parent.get_parent()


static func _reveal_after_layout(pane: ScrollContainer, child: Control):
	var tree = pane.get_tree()
	await tree.process_frame
	await tree.process_frame
	if not is_instance_valid(pane) or not is_instance_valid(child):
		return
	if pane.get_meta("reveal", 0) != child.get_instance_id() or not pane.is_ancestor_of(child):
		return
	pane.ensure_control_visible(child)


static func browse(d, parent: Control, text: String, fn: Callable, tag: String, style := "line") -> Button:
	var button: Button = d.ui.btn(parent, text, fn, style, tag)
	button.tooltip_text = text
	button.clip_text = true
	button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return button


static func stamp(d, parent, label: String):
	var sheet = parent.get_parent()
	if sheet is PanelContainer:
		var backplate = PaperStock.new()
		sheet.add_child(backplate)
		sheet.move_child(backplate, 0)
	var row = d.ui.row(parent, 16)
	d.ui.label(row, "E B O N Y    M A N O R", 16, d.ui.RUST, false).add_theme_font_override("font", d.ui.roman)
	d.ui.spacer(row)
	d.ui.label(row, label, 17, d.ui.RUST, false)
	d.ui.line(parent)


static func chapter_tag(e: Dictionary) -> String:
	return ("第%s章   ·   " % NUM[int(e.chapter)]) if e.has("chapter") else ""


static func person_available(f: Dictionary, id: String) -> bool:
	return id == "detective" or id in f.get("actors", [])
