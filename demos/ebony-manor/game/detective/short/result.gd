extends RefCounted
## Present only the committed, public receipt. A person offstage has no portrait
## or transcript here unless their words reached the detective.
const Brief = preload("res://detective/short/brief.gd")
const Watch = preload("res://detective/short/watch.gd")


func build(d, root: Control) -> void:
	var f: Dictionary = d.frame
	if d.arg.get("detail", false):
		_trace(d, root)
	elif f.get("ending"):
		_ending(d, root)
	else:
		_narration(d, root)


func _narration(d, root: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var last: Dictionary = f.last
	var opening: bool = int(f.revision) == 0
	var title: String = last.title
	var speaker: String = last.get("speaker", "")
	var story := str(last.text)
	var large := story.length() > 155 or story.count("\n") > 2
	var panel = u.box(root, "ink", 24)
	var edge: PanelContainer = panel.get_parent()
	var skin = u.skin(Color("0a191ff9"), u.RULE, 22, 4)
	skin.shadow_color = Color("010a11aa")
	skin.shadow_size = 18
	edge.add_theme_stylebox_override("panel", skin)
	edge.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	edge.offset_left = -644
	edge.offset_right = 644
	edge.offset_bottom = -48
	edge.offset_top = -550 if large else -408
	var body = u.row(panel, 24)
	u.expand(body)
	if not speaker.is_empty():
		var card = u.box(body, "panel", 9)
		card.get_parent().custom_minimum_size.x = 212
		u.spacer(card)
		Brief.portrait(d, card, speaker, Vector2(194, 235))
		u.line(card)
		Brief.center(u.heading(card, d.person_name(speaker), 21))
		u.spacer(card)
	var content = u.col(body, 9)
	u.expand(content)
	var head = u.row(content)
	var section = "序章　九点钟声" if opening else Brief.CHAPTERS[int(f.chapter)]
	u.label(head, "%s    /    %s" % [section, d.room_name(f.room)], 18, u.GOLD, false)
	u.spacer(head)
	var start := _previous(f)
	if start >= 0:
		u.label(head, "经过 %d 分钟" % (int(f.time) - start), 17, u.MUTED, false)
	u.heading(head, d.format_time(int(f.time)), 22)
	u.line(content)
	var scroll = u.scroll(content)
	var heading = u.label(scroll, title, 27, u.PAPER)
	heading.add_theme_font_override("font", u.serif)
	var copy = u.label(scroll, story, 22, u.TEXT)
	copy.add_theme_constant_override("line_spacing", 8)
	if opening:
		u.label(scroll, "现场查看和阅读不耗时。确认行动后，其他人也会继续行动。", 17, u.MUTED)
	_rewards(d, content, start)
	u.line(content)
	var foot = u.row(content, 12)
	var source = Brief.SOURCES.get(last.source, "行动记录")
	if not last.get("steps", []).is_empty():
		u.btn(foot, source + "   ·   经过", d.push.bind("short", {"detail": true}), "quiet", "short:steps")
	else:
		u.label(foot, source, 17, u.MUTED, false)
	if not last.success:
		u.label(foot, "行动未完成", 17, u.RED, false)
	u.spacer(foot)
	u.btn(foot, "查阅案卷", d.push.bind("journal"), "line", "short:journal")
	var ready = u.btn(foot, "进入大厅" if opening else "继续", d.go.bind("field"), "gold", "short:continue")
	ready.custom_minimum_size.x = 162


func _previous(f: Dictionary) -> int:
	if f.history.size() >= 2:
		return int(f.history[-2].time)
	return -1


func _rewards(d, parent: Control, previous: int) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var acquired := []
	for item in f.evidence:
		if int(item.time) > previous:
			acquired.append(item)
	var learned := 0
	for link in f.links:
		if int(link.learned) > previous:
			learned += 1
	if acquired.is_empty() and learned == 0:
		return
	var bar = u.row(parent, 10)
	for item in acquired:
		u.btn(bar, "已收录   ·   " + item.title, d.push.bind("journal", {"id": item.id}), "paper",
			"short:evidence:" + item.id)
	if learned:
		u.btn(bar, "新见闻   ·   %d 条关联" % learned, d.push.bind("history", {"revision": int(f.revision)}),
			"selected", "short:history")


func _trace(d, root: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var last: Dictionary = f.last
	var page = u.page(root, "行动经过", Brief.SOURCES.get(last.source, "行动记录"), 870., 590.)
	var list = u.scroll(page)
	u.label(list, "%s    ·    %s" % [d.room_name(f.room), last.title], 23, u.TEXT)
	for i in last.steps.size():
		var row = u.row(list, 18)
		u.heading(row, "%02d" % (i + 1), 21, u.GOLD)
		u.label(row, str(last.steps[i]), 20, u.TEXT)
		u.line(list)
	if last.source == "fallback":
		u.label(list, "未取得可用的联网规则，本次按本机规则处理。", 18, u.MUTED)
	u.line(page)
	var foot = u.row(page)
	u.btn(foot, "返回", d.back, "line", "short:back")
	u.spacer(foot)
	u.btn(foot, "调查足迹", d.push.bind("history", {"revision": int(f.revision)}), "gold", "short:history")


func _ending(d, root: Control) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var result: Dictionary = f.ending
	var title := str(result.title)
	var edition := "全庄园快案" if f.full else "经典六区"
	var page = u.page(root, "九点钟声", "%s    /    终章    ·    %s" % [edition, result.id], 1160., 730.)
	var body = u.row(page, 22)
	u.expand(body)
	var medallion = u.box(body, "ink", 20)
	medallion.get_parent().custom_minimum_size.x = 334
	u.spacer(medallion)
	var watch = Watch.new()
	medallion.add_child(watch)
	watch.configure(u.roman, int(f.time), 280.)
	Brief.center(u.heading(medallion, "%s    结案" % d.format_time(int(f.time)), 26))
	u.line(medallion)
	Brief.center(u.label(medallion, "%d 次行动    ·    %d 份材料" % [int(f.revision), f.evidence.size()], 19, u.MUTED))
	u.spacer(medallion)
	var letter = u.box(body, "paper", 27)
	u.expand(letter.get_parent())
	if result.id == "F9":
		u.label(letter, "社区故事   /   " + str(f.pack_title), 18, u.RUST)
	else:
		u.label(letter, "乌 木 庄 园    /    结 案 手 记", 17, u.RUST, false)
	u.line(letter)
	var scroll = u.scroll(letter)
	var name_label = u.label(scroll, title, 36, u.INK)
	name_label.add_theme_font_override("font", u.serif)
	var text = u.label(scroll, result.text, 23, u.INK)
	text.add_theme_constant_override("line_spacing", 11)
	u.line(letter)
	u.label(letter, "打开调查足迹，选择先前的行动重查。原来的结局会保留。", 18, u.RUST)
	u.line(page)
	var foot = u.row(page)
	u.btn(foot, "返回主菜单", d.to_menu, "quiet", "short:menu")
	u.spacer(foot)
	u.btn(foot, "查阅案卷", d.push.bind("journal"), "line", "short:journal")
	u.btn(foot, "重新开案", d.go.bind("home"), "line", "short:new")
	u.btn(foot, "回顾调查与分支", d.push.bind("history"), "gold", "short:history")
