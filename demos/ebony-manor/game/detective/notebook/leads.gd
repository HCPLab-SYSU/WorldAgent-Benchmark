extends RefCounted
## Only the chapter's already unlocked leads are displayed. No hidden room
## destinations, witness assignments or answers are inferred by this menu.

const Folio = preload("res://detective/notebook/folio.gd")
const Sources = preload("res://detective/route_sources.gd")


func build(d, root):
	var u = d.ui
	var f = d.frame
	var c = f.chronicle
	var page = u.page(root, "本章调查", Folio.kicker(d), 1410, 820)
	var area = u.row(page, 22)
	u.expand(area)
	var page_left = u.box(area, "paper", 24)
	page_left.get_parent().custom_minimum_size.x = 445
	Folio.stamp(d, page_left, d.format_time(f.time))
	var body = u.scroll(page_left)
	u.heading(body, c.title, 30, u.INK)
	u.label(body, c.objective, 21, u.INK)
	u.label(body, c.teaser, 18, u.TEAL)
	if f.get("pack"):
		u.label(body, "社区支线    /    " + f.pack.title, 18, u.RUST)
	u.line(body)
	_meter(d, body, "必查", int(c.done), int(c.total))
	if c.optionalTotal:
		_meter(d, body, "选查", int(c.optionalDone), int(c.optionalTotal))
	if d.review:
		u.label(body, "回看期间可查阅当时已归档的材料。返回现在后再追踪路线。", 18, u.INK)
	elif c.phase == "investigate":
		u.label(body, "在地图上追踪远处的线索，回到现场按 G 查看下一站。查过的材料可在这里重读，也能回看查访经过。", 18, u.INK)
	elif c.get("task"):
		u.label(body, "先完成手头的推理，才能继续调查其他地点。", 18, u.INK)
	else:
		u.label(body, "这部分调查已结束。若要改选，可从足迹中的旧步骤重查。", 18, u.INK)
	if Folio.writable(d):
		_primary(d, page_left)
	var right = u.col(area)
	u.expand(right)
	var top = u.row(right)
	u.heading(top, "可查方向", 23)
	u.spacer(top)
	var only_new = d.arg.get("open", false)
	u.btn(top, "全部线索" if only_new else "只看未完成", _toggle.bind(d), "line", "leads:filter")
	var list = u.scroll(right)
	var leads = c.leads.duplicate()
	var sources = Sources.index(f)
	leads.sort_custom(func(a,b): return _rank(a, f.room) < _rank(b, f.room))
	for l in leads:
		if not only_new or not l.done:
			_lead(d, list, l, sources)
	if list.get_child_count() == 0:
		u.label(list, "可见线索已经查完。", 20)
	if int(c.total) > leads.filter(func(l): return not l.optional).size():
		u.label(list, "取得相关材料后，会出现更多调查方向。", 18, u.MUTED)
	var footer = u.row(page)
	u.btn(footer, "案件簿", func(): d.push("journal"), "line", "leads:journal")
	u.btn(footer, "庄园地图", func(): d.push("map"), "line", "leads:map")
	u.spacer(footer)
	Folio.back(d, footer)


func _meter(d, parent, text, count, total):
	var u = d.ui
	var row = u.row(parent)
	u.heading(row, text, 22, u.RUST)
	u.spacer(row)
	u.label(row, "%d / %d" % [count,total], 19, u.TEAL, false)
	var strip = u.row(parent, 4)
	for i in total:
		var seg = ColorRect.new()
		strip.add_child(seg)
		seg.color = u.TEAL if i < count else Color("c5b190")
		seg.custom_minimum_size.y = 6
		u.expand(seg, false)


func _primary(d, parent):
	var f = d.frame
	if f.chronicle.get("task"):
		var next = "artifact" if f.chronicle.task.kind == "artifact" else "lab"
		d.ui.btn(parent, "继续推理", func(): d.push(next), "gold", "leads:solve")
		return
	var titles = {"board": "章末推断", "strategy": "九点安排", "summation": "最后陈述", "advance": "进入下一章"}
	for action in titles:
		if Folio.present(f, action):
			d.ui.btn(parent, titles[action], d.pick_action.bind(action), "gold", "leads:"+action)
			break


func _rank(lead, room):
	return int(lead.done)*4 + int(lead.room != room)*2 + int(lead.optional)


func _toggle(d):
	d.arg.open = not d.arg.get("open", false)
	d.redraw()


func _lead(d, parent, lead, sources):
	var u = d.ui
	var f = d.frame
	var here = lead.room == f.room
	var id = lead.id.trim_prefix("visit:")
	var target = "visit:" + id
	var material = "c%d:%s" % [int(f.chapter), id]
	var live = not lead.done and Folio.writable(d) and f.chronicle.phase == "investigate"
	var flag = "已取得" if lead.done else ("选查" if lead.optional else "必查")
	if id.begins_with("x_"):
		flag = "支线 · " + flag
	var item = u.box(parent, "gold" if not lead.done and here else "panel", 15)
	var row = u.row(item, 16)
	var words = u.col(row, 4)
	u.expand(words, false)
	u.label(words, flag + "    /    " + d.room_name(lead.room) + ("    ·    所在地" if here else ""), 17, u.GREEN if lead.done else u.GOLD)
	u.label(words, lead.name, 22, u.TEXT)
	u.label(words, lead.hint, 18, u.MUTED)
	var caption = "暂不可查"
	var fn := Callable()
	if lead.done and sources.has(material):
		var source = sources[material]
		u.label(words, "归档于 %s    /    %s" % [d.format_time(source.file.time), source.file.source], 17, u.GREEN)
		caption = "查阅材料"
		fn = Folio.evidence.bind(d, material)
	elif live and here and Folio.present(f, target):
		caption = "现场调查"
		fn = d.pick_action.bind(target)
	elif live and not here:
		caption = "地图定位"
		fn = func(): d.push("map", {"room": lead.room, "selected": lead.room})
	var buttons = u.col(row, 6)
	buttons.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	u.btn(buttons, caption, fn, "gold" if not lead.done and here else "line", "lead:"+id)
	if lead.done and sources.has(material):
		var visit = sources[material].visit
		if not visit.is_empty():
			u.btn(buttons, "查访经过", Folio.step.bind(d, int(visit.revision)), "line", "lead:visit:"+id)
		u.btn(buttons, "地图定位", d.push.bind("map", {"room": lead.room}), "line", "lead:room:"+id)
