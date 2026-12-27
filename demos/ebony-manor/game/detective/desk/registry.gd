extends RefCounted
const Lang = preload("res://locale/language.gd")
## Saves only expose a public summary. The original run and later branches stay independent.

static func series(row: Dictionary) -> String:
	if row.get("campaign"):
		return Lang.text("雪夜长卷")
	return Lang.text("全庄园快案") if row.get("full") else Lang.text("经典六区")

static func chapter(row: Dictionary) -> String:
	if row.get("ending"):
		return Lang.text("已结案")
	if row.get("campaign"):
		return Lang.text("第 %d 章") % int(row.get("chapter", 1))
	return Lang.text("调查中")

static func location(d, row: Dictionary) -> String:
	var room = row.get("room")
	var place = Lang.text(d.room_name(room)) if room else Lang.text("途中")
	return "%s　·　%s" % [d.format_time(int(row.get("time", 0))), place]

static func number(row: Dictionary) -> String:
	return str(row.get("run_id", "")).left(6).to_upper()

static func network(frame: Dictionary) -> String:
	if not frame.get("api_ready"):
		return Lang.text("未配置模型")
	var label = str(frame.get("model", "")).left(30)
	return Lang.text("%s　·　剩余 %d / %d 次") % [
		label, int(frame.get("api_remaining", 0)), int(frame.get("api_limit", 0))
	]

static func receipt(u, col: Control, frame: Dictionary) -> void:
	var last = frame.get("api_last")
	if not last is Dictionary or last.is_empty() or not frame.get("api_ready"):
		return
	var color = u.GREEN if last.get("source") == "online" else u.GOLD
	var info = "最近一次　·　" + str(last.get("reason", ""))
	info += "　%.2f 秒" % (float(last.get("elapsed_ms", 0)) / 1000.)
	if last.get("tokens") != null:
		info += "　%d tokens" % int(last.tokens)
	u.label(col, info, 17, color)

static func will_fallback(frame: Dictionary) -> bool:
	return not frame.get("api_ready") or int(frame.get("api_remaining", 0)) <= 0

static func imported(row: Dictionary) -> String:
	if row.get("pack") is Dictionary:
		return row.pack.get("title", "")
	return row.get("pack_title", "")

static func _date(stamp: String) -> String:
	if stamp.length() < 19:
		return ""
	var sec = Time.get_unix_time_from_datetime_string(stamp.left(19))
	sec += int(Time.get_time_zone_from_system().bias) * 60
	return Time.get_datetime_string_from_unix_time(sec, true).left(16)

static func load_save(d, run_id: String) -> void:
	if d.busy or d.review or run_id.is_empty():
		return
	d.request("load", {"run_id": run_id, "request_id": d.id()}, func(data): d.adopt(data))

static func _show_save(d, entries: Control, item: Dictionary) -> void:
	var u = d.ui
	var active = d.frame.get("run_id") == item.run_id
	var card = u.box(entries, "gold" if active else "panel", 18)
	var row = u.row(card, 24)
	var ticket = u.col(row, 6)
	ticket.custom_minimum_size.x = 205
	var label = Lang.text("当前案卷") if active else (Lang.text("分支案卷") if item.get("parent_id") else Lang.text("独立案卷"))
	u.heading(ticket, label + "   " + number(item), 21, u.GOLD)
	u.label(ticket, _date(item.get("updated", "")), 17, u.MUTED, false)
	var body = u.col(row, 6)
	u.expand(body, false)
	var title = Lang.text("%s　·　%s　·　第 %d 步") % [
		series(item), chapter(item), int(item.revision)
	]
	u.heading(body, title, 25, u.TEXT)
	var detail = location(d, item)
	if item.get("parent_id"):
		detail += Lang.text("　·　从 %s 第 %d 步重查") % [
			str(item.parent_id).left(6).to_upper(), int(item.fork_revision)
		]
	var pack = imported(item)
	if pack:
		detail += "　·　《" + pack + "》"
	if item.get("community"):
		detail += Lang.text("　·　第十三个名字")
	u.label(body, detail, 18, u.MUTED)
	var status = Lang.text("联网调查" if item.get("mode") == "api" else "离线调查")
	if item.get("mode") == "api" and will_fallback(d.frame):
		status += " · Fallback" if Lang.en else " · 本地回退"
	if item.get("timing_enabled"):
		status += " · Timed" if Lang.en else " · 计时"
	var mode = u.label(row, status, 17, u.MUTED, false)
	mode.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var caption = Lang.text("回顾结案") if item.get("ending") else Lang.text("继续调查")
	var action = u.btn(row, caption, load_save.bind(d, item.run_id),
		"gold" if active else "line", "saves:" + item.run_id)
	action.disabled = d.review
	action.size_flags_vertical = Control.SIZE_SHRINK_CENTER

static func _filter(d, scope: String) -> void:
	d.arg["scope"] = scope
	d.redraw()

static func build(d, root: Control) -> void:
	var u = d.ui
	var page = u.page(root, Lang.text("案件存档"), Lang.text("本机案卷　 /　 按保存时间排列"), 1430., 810.)
	var top = u.row(page)
	var scope = d.arg.get("scope", "all")
	for option in [["all", Lang.text("全部案卷")], ["opened", Lang.text("调查中")], ["closed", Lang.text("已结案")], ["branch", Lang.text("重查分支")]]:
		var current = scope == option[0]
		u.btn(top, option[1], _filter.bind(d, option[0]),
			"selected" if current else "line", "saves:filter:" + option[0])
	u.spacer(top)
	u.btn(top, Lang.text("刷新"), func(): d.refresh_saves(func(): d.redraw()), "quiet", "saves:refresh")
	var list = u.scroll(page)
	var count = 0
	for item in d.saves:
		if scope == "opened" and item.get("ending"):
			continue
		if scope == "closed" and not item.get("ending"):
			continue
		if scope == "branch" and not item.get("parent_id"):
			continue
		_show_save(d, list, item)
		count += 1
	if count == 0:
		var empty = u.box(list, "panel", 35)
		u.heading(empty, Lang.text("没有符合条件的案卷") if d.saves.size() else Lang.text("还没有案卷"), 26)
		u.label(empty, Lang.text("选择其他分类查看。") if d.saves.size() else Lang.text("开始一次调查后，每次行动都会自动保存。"), 19)
	u.line(page)
	var footer = u.row(page)
	var note = Lang.text("共 %d 份　·　从足迹中的旧节点重新选择，会保留原案并建立分支。") % count
	if d.review:
		note = Lang.text("正在回看。返回当前进度后才能切换案卷。")
	var info = u.label(footer, note, 18, u.MUTED)
	info.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	u.btn(footer, Lang.text("返回"), func(): d.back(), "gold", "saves:back")
