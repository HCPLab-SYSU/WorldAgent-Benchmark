extends RefCounted
## Materials and people live entirely inside the current snapshot. Evidence is
## selectable even in review; initiating an action or linking a note is not.

const Folio = preload("res://detective/notebook/folio.gd")
const EntryWindow = preload("res://detective/notebook/entry_window.gd")
const ROLES = ["host", "doctor", "butler", "merchant", "writer", "detective", "cook", "pianist",
	"gardener", "hunter", "old_lady", "nurse", "maid"]
const PEOPLE = {
	"host": "庄园主人。人们在书房发现了他的遗体。",
	"doctor": "照料庄园主人的医生。", "butler": "管理庄园内务和值班交接。",
	"merchant": "暂住庄园客房的商人。", "writer": "在庄园留宿的作家。",
	"detective": "应主人邀请来到庄园，追查他的死因。", "cook": "负责庄园内的餐饮。",
	"pianist": "庄园主人的女儿，常在餐厅弹琴。", "gardener": "在庭院里照料花木。",
	"hunter": "一位熟悉雪地的客人。", "old_lady": "熟识庄园众人的长者。",
	"nurse": "负责照料主人。", "maid": "整理客房、清洁和照料换洗衣物。"
}
const SHORT_ROLES = {
	"pianist": "来庄园演奏的钢琴家。", "doctor": "在大厅把信封交给你的人。",
	"butler": "负责庄园内务。二十点三十分交班。",
	"merchant": "约你九点在客房会面。", "detective": "你需要在午夜前回到大厅作出陈述。"
}
const TABS = {
	"evidence": "材料", "profiles": "人物", "notes": "推理笔记",
	"history": "时间线", "causal": "因果图", "summary": "纪要"
}
var files: Array = []
var list: VBoxContainer
var detail: VBoxContainer
var count: Label
var cards: Dictionary = {}
var shelf: Dictionary = {}
var window
var displayed := ""
var filter_key: Array = []
var disclosures: Dictionary = {}
var visits: Dictionary = {}


func build(d, root):
	var u = d.ui
	shelf.clear()
	cards.clear()
	files = Folio.visible_evidence(d.frame)
	var tab = d.arg.get("tab", "evidence")
	var page = u.page(root, "案件簿", Folio.kicker(d), 1440, 826)
	var header = u.row(page)
	for id in TABS:
		if id == "summary" and not d.frame.get("campaign", false):
			continue
		u.btn(header, TABS[id], _tab.bind(d, id), "selected" if id == tab else "quiet", "journal:"+id)
	u.spacer(header)
	u.label(header, "%s    /    已归档 %d 份" % [d.format_time(d.frame.time), files.size()], 17, u.GOLD, false)
	var area = u.row(page, 24)
	u.expand(area)
	match tab:
		"profiles": _people(d, area)
		"summary": _summary(d, area)
		_: _materials(d, area)
	var footer = u.row(page)
	if d.review:
		u.btn(footer, "结束回看", func(): d.exit_review(), "line", "journal:exit_review")
	elif Folio.writable(d):
		if d.frame.get("campaign", false):
			u.btn(footer, "本章调查", func(): d.push("leads"), "line", "journal:leads")
		elif Folio.present(d.frame, "accuse"):
			u.btn(footer, "准备陈述", func(): d.pick_action("accuse"), "gold", "journal:accuse")
	u.spacer(footer)
	u.btn(footer, "调查足迹", func(): d.push("history"), "line", "journal:trail")
	Folio.back(d, footer, "合上案件簿")


func _tab(d, id: String):
	match id:
		"notes": _notes(d)
		"history": d.push("history", {"mode": "steps"})
		"causal": d.push("history", {"mode": "causal"})
		_:
			d.arg.tab = id
			d.redraw()


func _notes(d):
	var id = d.arg.get("id", "")
	var pinned = d.arg.get("pinned_material", "")
	var args = {"id": id}
	if Folio.writable(d) and pinned != id and id in cards and id in shelf and not shelf[id].record.is_empty() \
			and pinned in shelf and not shelf[pinned].record.is_empty():
		args.draft = {"from": pinned, "to": id}
	d.push("notes", args)


func _materials(d, area):
	var u = d.ui
	var left = u.col(area)
	left.custom_minimum_size.x = 570
	if d.frame.get("campaign", false) and not d.arg.has("scope"):
		d.arg.scope = int(d.frame.chapter)
		for e in files:
			if e.id == d.arg.get("id"):
				d.arg.scope = int(e.chapter)
		if not files.any(func(e): return int(e.chapter) == int(d.arg.scope)):
			d.arg.scope = 0
	var filters = u.row(left)
	if d.frame.get("campaign", false):
		Folio.scope(d, filters, "journal:scope", int(d.arg.scope), _scope.bind(d))
	var input = u.edit(filters, "查人物、摘录，空格分词")
	input.set_meta("qa", "journal:search")
	input.text = d.arg.get("query", "")
	input.clear_button_enabled = true
	input.text_changed.connect(_query.bind(d))
	count = u.label(left, "", 17, u.MUTED)
	list = u.scroll(left)
	window = EntryWindow.new(list.get_parent(), list)
	detail = u.col(area)
	u.expand(detail)
	disclosures = Folio.disclosures(d.frame)
	if d.frame.get("campaign", false):
		for row in d.frame.history:
			if int(row.revision) > int(d.frame.revision):
				break
			if row.action.begins_with("visit:"):
				var key = "%d/%s" % [int(row.chapter), row.action]
				if not visits.has(key):
					visits[key] = int(row.revision)
	for material in range(files.size()-1, -1, -1):
		var e = files[material]
		var caption = "%s%s    /    %s" % [Folio.chapter_tag(e), e.source, d.format_time(e.time)]
		var button = Folio.tile(d, list, "evidence:"+e.id, Folio.title(e), caption, _select.bind(d, e.id))
		button.set_paint(false)
		shelf[e.id] = {"button": button, "record": e}
	if not d.frame.get("campaign", false):
		var invitation = Folio.tile(d, list, "evidence:letter", "医生的信封", "抵庄    /    18:00", _select.bind(d,"letter"))
		invitation.set_paint(false)
		shelf.letter = {"button": invitation, "record": {}, "search": "医生的信封"}
	_refresh(d)


func _query(value: String, d):
	d.arg.query = value
	_refresh(d)


func _scope(value: int, d):
	d.arg.scope = value
	_refresh(d)


func _refresh(d):
	var u = d.ui
	var keyword: String = d.arg.get("query", "").strip_edges().to_lower()
	var terms = Folio.words(keyword)
	var chosen = d.arg.get("id", "")
	var scope = int(d.arg.get("scope", 0))
	if filter_key == [scope, terms]:
		return
	filter_key = [scope, terms]
	var visible_buttons: Array = []
	cards.clear()
	for id in shelf:
		var entry = shelf[id]
		var show = scope == 0 or int(entry.record.get("chapter", 0)) == scope
		if show and not terms.is_empty():
			if not entry.has("search"):
				entry.search = Folio.searchable(entry.record)
			show = Folio.matches(entry.search, terms)
		if entry.button.visible != show:
			entry.button.visible = show
		if show:
			cards[id] = entry
			visible_buttons.append(entry.button)
		else:
			entry.button.select_entry(false)
	window.replace(visible_buttons)
	count.text = "取得时间从近到远    /    %d 份材料" % (cards.size() - int(cards.has("letter")))
	if cards.is_empty():
		var state = "@waiting" if not files and keyword == "" else "@empty"
		if displayed == state:
			return
		displayed = state
		Folio.clear(detail)
		var sheet = u.box(detail, "paper", 30)
		u.expand(sheet.get_parent())
		Folio.stamp(d, sheet, "侦探手记")
		u.spacer(sheet)
		if not files and keyword == "":
			u.heading(sheet, "等待第一份材料", 29, u.INK)
			u.label(sheet, d.frame.get("chronicle", {}).get("objective", "请在庄园寻找线索。"), 23, u.TEAL)
			u.label(sheet, "完成调查后，取得的物证与原话会记在这里。", 20, u.INK)
		else:
			u.heading(sheet, "没有匹配的材料", 29, u.INK)
			u.label(sheet, "试试减少关键词，或清空搜索后再查。", 20, u.INK)
		u.spacer(sheet)
		return
	chosen = chosen if chosen in cards else cards.keys()[0]
	_select(d, chosen)
	Folio.scroll_to(cards[chosen].button)


func _pin(d, id: String):
	d.arg.pinned_material = id
	displayed = ""
	_select(d, d.arg.id)


func _comparison(d, page, id: String):
	var u = d.ui
	# Resolve the ID against this snapshot, even after returning from history.
	var pinned = d.arg.get("pinned_material", "")
	var other = shelf.get(pinned, {}).get("record", {})
	var controls = u.row(page)
	if other.is_empty():
		u.btn(controls, "固定对照", _pin.bind(d, id), "line", "journal:pin")
		u.label(controls, "固定这份原文，再选另一份材料。", 17, u.INK)
		return
	u.btn(controls, "取消固定", _pin.bind(d, ""), "line", "journal:unpin")
	if pinned == id:
		u.label(controls, "已固定，可切换章节或搜索另一份材料。", 17, u.INK)
		return
	u.btn(controls, "改为固定下方材料", _pin.bind(d, id), "line", "journal:repin")
	var reference = u.scroll(page)
	u.label(reference, "对照  /  " + Folio.title(other), 22, u.RUST)
	u.label(reference, Folio.chapter_tag(other) + other.source + "    /    " + d.format_time(other.time) + "  取得", 17, u.TEAL)
	var excerpt = u.label(reference, other.text, 22, u.INK)
	excerpt.add_theme_font_override("font", u.serif)
	excerpt.set_meta("qa", "journal:reference")
	u.line(page)


func _select(d, id: String):
	if displayed == id:
		return
	displayed = id
	var u = d.ui
	var old = d.arg.get("id")
	if old in cards:
		Folio.mark(d, cards[old].button, false)
	Folio.mark(d, cards[id].button, true)
	d.arg.id = id
	Folio.clear(detail)
	var page = u.box(detail, "paper", 27)
	u.expand(page.get_parent())
	if id == "letter":
		_letter(d, page)
		return
	var e = cards[id].record
	_comparison(d, page, id)
	Folio.stamp(d, page, Folio.chapter_tag(e) + d.format_time(e.time) + "  取得")
	var body = u.scroll(page)
	var title: Label = u.heading(body, Folio.title(e), 31, u.INK)
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	u.label(body, e.source, 18, u.RUST)
	u.line(body)
	var quote = u.label(body, e.text, 24, u.INK)
	quote.add_theme_font_override("font", u.serif)
	quote.add_theme_constant_override("line_spacing", 10)
	quote.set_meta("qa", "journal:excerpt")
	var notes = d.frame.get("notes", [])
	for i in notes.size():
		var note = notes[i]
		if int(note.at) > int(d.frame.revision) or id not in [note.from, note.to]:
			continue
		var other = note.to if note.from == id else note.from
		var file = shelf.get(other, {}).get("record", {})
		if file.is_empty():
			continue
		u.line(body)
		u.label(body, "个人假设    /    与《%s》%s" % [file.title, note.relation], 18, u.RUST)
		u.label(body, note.text if note.text else "待核实", 18, u.INK)
		var links = u.row(body)
		u.btn(links, "对照另一份原文", _pin.bind(d, other), "paper", "journal:compare:%d" % i)
		u.btn(links, "定位笔记", d.push.bind("notes", {"anchor": note, "anchor_index": i}), "paper", "journal:note:%d" % i)
	var buttons = u.row(page)
	if Folio.writable(d):
		var action = "show:sleeve" if id == "PA" else "show:" + id
		if Folio.present(d.frame, action):
			var caption = "请女仆辨认" if id == "PA" else "向管家出示"
			u.btn(buttons, caption, func(): d.pick_action(action), "selected", "journal:show")
		var pair = d.arg.get("pinned_material", "")
		var label_text = "关联这两份" if pair != id and pair in shelf and pair != "letter" else "关联材料"
		u.btn(buttons, label_text, _notes.bind(d), "line", "evidence:link")
	u.spacer(buttons)
	if d.frame.get("campaign", false):
		var visit = visits.get("%d/visit:%s" % [int(e.chapter), str(e.id).get_slice(":", 1)], -1)
		if visit >= 0:
			u.btn(buttons, "查看调查过程", Folio.step.bind(d, visit), "line", "evidence:visit")
	var rev = Folio.found_at(d.frame, e, disclosures)
	if rev >= 0:
		u.btn(buttons, "查看归档", Folio.step.bind(d, rev), "line", "evidence:step")


func _letter(d, page):
	var u = d.ui
	Folio.stamp(d, page, "18:00    /    来信")
	u.heading(page, "一封迟到的信", 31, u.INK)
	u.label(page, "侦探先生，主人已经遇害。没有人能在风雪中离开庄园，请在午夜之前给出交代。", 23, u.INK)
	u.line(page)
	for entry in [["18:00","调查开始。主人已在书房遇害。"], ["20:30","管家私下交谈与受托的截止时间。"],
			["21:00","商人约见。焚纸班处置当晚的废纸。"], ["24:00","调查截止，须在此前返回大厅陈述。"]]:
		var row = u.row(page, 20)
		u.label(row, entry[0], 20, u.RUST, false)
		u.label(row, entry[1], 20, u.INK)
	u.spacer(page)
	u.label(page, "—— 庄园医生", 21, u.INK).horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func _people(d, area):
	var u = d.ui
	var left = u.col(area)
	left.custom_minimum_size.x = 528
	u.label(left, "选取人物，查阅他与你已取得的材料有何关联。", 18, u.MUTED)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	u.scroll(left).add_child(grid)
	var roles = ROLES if d.frame.full else ROLES.slice(0, 6)
	for id in roles:
		var btn = u.btn(grid, d.person_name(id), _person.bind(d, id), "line", "profile:"+id)
		btn.icon = d.portrait(id)
		btn.expand_icon = true
		btn.add_theme_constant_override("icon_max_width", 58)
		btn.add_theme_constant_override("h_separation", 14)
		btn.custom_minimum_size = Vector2(238, 71)
		u.expand(btn, false)
		cards[id] = {"button": btn}
	detail = u.col(area)
	u.expand(detail)
	var selected = d.arg.get("role", "doctor")
	_person(d, selected if selected in roles else "doctor")


func _person(d, id: String):
	var u = d.ui
	var old = d.arg.get("role")
	if old in cards:
		Folio.mark(d, cards[old].button, false)
	Folio.mark(d, cards[id].button, true)
	d.arg.role = id
	Folio.clear(detail)
	var page = u.box(detail, "paper", 27)
	u.expand(page.get_parent())
	Folio.stamp(d, page, "人物    /    %02d" % [ROLES.find(id)+1])
	var heading = u.row(page, 26)
	u.texture(heading, d.portrait(id), Vector2(147, 147))
	var bio = u.col(heading)
	u.expand(bio, false)
	u.heading(bio, d.person_name(id), 30, u.INK)
	var at = d.room_name(d.frame.room) + "    ·    当前在场" if Folio.person_available(d.frame, id) else "不在当前视野内"
	u.label(bio, at, 18, u.RUST)
	var intro = PEOPLE[id] if d.frame.get("campaign", false) else SHORT_ROLES.get(id, PEOPLE[id])
	u.label(bio, intro, 20, u.INK)
	u.line(page)
	u.heading(page, "有关材料", 21, u.TEAL)
	var known = u.scroll(page)
	for e in files:
		var role = "主人" if id == "host" else d.person_name(id)
		if e.source.contains(role):
			Folio.browse(d, known, Folio.chapter_tag(e)+Folio.title(e), Folio.evidence.bind(d, e.id), "profile_evidence:"+e.id, "paper")
	if known.get_child_count() == 0:
		u.label(known, "尚无以此人为来源的材料。", 20, u.INK)


func _summary(d, area):
	var u = d.ui
	var c = d.frame.chronicle
	var left = u.col(area)
	left.custom_minimum_size.x = 406
	u.label(left, "选择章节，查看当时的调查足迹。", 18, u.MUTED)
	var route = u.scroll(left)
	for i in range(1, int(d.frame.chapter)+1):
		var closed = c.recap.any(func(row): return int(row.chapter) == i)
		var where = "已归档" if closed else ("已结案" if d.frame.ending else "调查中")
		var id = i
		var call = func(): d.push("history", {"mode": "steps", "scope": id})
		Folio.tile(d, route, "summary:%d"%i, Folio.chapter(d.frame, i), where, call)
	var page = u.box(area, "paper", 26)
	u.expand(page.get_parent())
	Folio.stamp(d, page, "纪要    /    已归档 %d 章" % c.recap.size())
	var body = u.scroll(page)
	if d.frame.get("pack"):
		u.label(body, "社区支线    ·    " + d.frame.pack.title, 18, u.TEAL)
	if not d.frame.ending and not c.recap.any(func(row): return int(row.chapter) == int(d.frame.chapter)):
		u.heading(body, "当前调查", 24, u.RUST)
		u.label(body, c.objective, 21, u.INK)
		u.label(body, c.teaser, 18, u.TEAL)
		u.line(body)
	if c.effects:
		u.heading(body, "已知影响", 24, u.RUST)
		for text in c.effects:
			u.label(body, text, 20, u.INK)
		u.line(body)
	for i in range(c.recap.size()-1, -1, -1):
		var piece = c.recap[i]
		if int(piece.chapter) <= int(d.frame.chapter):
			u.heading(body, Folio.chapter(d.frame, int(piece.chapter)), 24, u.TEAL)
			u.label(body, piece.text, 20, u.INK)
			u.line(body)
