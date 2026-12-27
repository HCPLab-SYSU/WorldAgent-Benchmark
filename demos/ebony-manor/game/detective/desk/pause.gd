extends RefCounted
const Lang = preload("res://locale/language.gd")
const Guide = preload("res://detective/desk/guide.gd")
const Registry = preload("res://detective/desk/registry.gd")
const Timings = preload("res://detective/desk/timing_export.gd")

static func _switch(d) -> void:
	if d.review or d.busy or d.frame.get("ending"):
		return
	var mode = "offline" if d.frame.mode == "api" else "api"
	var args = {
		"run_id": d.frame.run_id, "revision": int(d.frame.revision),
		"mode": mode, "request_id": d.id()
	}
	d.request("mode", args, func(data):
		d.frame = data
		d.redraw()
		if data.mode == "offline":
			d.toast("已切换到离线调查。")
		elif Registry.will_fallback(data):
			d.toast("已选择联网。当前没有可用请求，先以本地规则继续。")
		else:
			d.toast("已切换到联网调查。")
	)

static func _alert(d, key: String) -> void:
	if key:
		d.arg["alert"] = key
	else:
		d.arg.erase("alert")
	d.redraw()

static func _confirm_forget(d, root: Control) -> void:
	var u = d.ui
	var col = u.page(root, "清除并停止计时？", "", 820., 325.)
	u.label(col, "本案已经累计的游玩时间将被清除，之后也不再计时。案卷、阅读位置和已导出的文件都将保留。", 21)
	u.spacer(col)
	var actions = u.row(col)
	u.btn(actions, "保留计时", _alert.bind(d, ""), "line", "pause:cancel")
	u.spacer(actions)
	u.btn(actions, "清除并停止", Timings.forget.bind(d), "danger", "pause:forget:confirm")

static func _clock(d, root: Control, pane: Control) -> void:
	var u = d.ui
	var timing = d.frame.get("timing_summary")
	if not d.frame.get("timing_enabled") or not timing is Dictionary:
		return
	var card = u.box(pane, "ink", 16)
	var row = u.row(card)
	u.heading(row, Lang.text("本案游玩时间"), 21, u.TEXT)
	u.spacer(row)
	var count = u.heading(row, Timings.elapsed(int(timing.get("total_ms", 0))), 24)
	count.add_theme_font_override("font", u.roman)
	u.label(card, "按章估算，不计暂停、回看和长时间闲置。导出文件只含用时统计。", 17, u.MUTED)
	var choices = u.row(card)
	u.expand(u.btn(choices, Lang.text("导出时长…"), Timings.begin.bind(d, root), "line", "pause:export"), false)
	u.expand(u.btn(choices, Lang.text("清除并停止…"), _alert.bind(d, "forget"), "quiet", "pause:forget"), false)

static func _network(d, pane: Control) -> void:
	var u = d.ui
	var frame: Dictionary = d.frame
	var online = frame.get("mode") == "api"
	var card = u.box(pane, "panel", 18)
	var top = u.row(card)
	u.heading(top, Lang.text("联网调查") if online else Lang.text("离线调查"), 24)
	u.spacer(top)
	var stats = frame.get("stats", {})
	u.label(top, Lang.text("采用联网 %d　·　本机 %d　·　回退 %d") % [
		int(stats.get("generated", 0)), int(stats.get("offline", 0)), int(stats.get("fallback", 0))
	], 17, u.MUTED, false)
	u.line(card)
	u.label(card, Registry.network(frame), 19)
	Registry.receipt(u, card, frame)
	var info = Lang.text("联网时会发送本次行动所需的信息。调查和人物决策可能产生费用。")
	if online and Registry.will_fallback(frame):
		info = Lang.text("当前没有可用请求次数，接下来的调查会使用本地规则。")
	u.label(card, info, 17, u.MUTED)
	var actions = u.row(card)
	u.expand(u.btn(actions, Lang.text("模型设置"), func(): d.push("config"), "line", "pause:config"), false)
	if not frame.get("ending"):
		var title = Lang.text("切换到离线调查") if online else Lang.text("切换到联网调查")
		u.expand(u.btn(actions, title, _switch.bind(d), "line", "pause:mode"), false)

static func _narrate(d) -> void:
	if d.review or not d.soundscape.narration_available():
		return
	d.soundscape.set_narration(not d.soundscape.narration_enabled)
	d.redraw()

static func _voice(d, pane: Control) -> void:
	var u = d.ui
	var row = u.row(pane, 16)
	var ready = d.soundscape.narration_available()
	var enabled = ready and d.soundscape.narration_enabled
	var caption = Lang.text("使用已安装的中文语音朗读台词。") if ready else Lang.text("未检测到本机中文语音，仍可阅读字幕。")
	var label = u.label(row, caption, 17, u.MUTED)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var button = u.btn(row, Lang.text("本机朗读 · ") + ((Lang.text("开") if enabled else Lang.text("关")) if ready else Lang.text("不可用")),
		_narrate.bind(d), "selected" if enabled else "line", "pause:narration")
	button.disabled = not ready
	button.custom_minimum_size.x = 180

static func _review(d, root: Control) -> void:
	var u = d.ui
	var col = u.page(root, Lang.text("暂停回看"), "历史节点　 /　 第 %d 步" % int(d.frame.revision), 760., 476.)
	u.label(col, "你正在查看较早的调查记录。返回当前进度后才可继续行动。", 20, u.MUTED)
	u.spacer(col)
	u.btn(col, Lang.text("继续回看"), func(): d.back(), "gold", "pause:resume")
	u.btn(col, Lang.text("游戏设置"), func(): d.open_settings(), "line", "pause:settings")
	u.btn(col, Lang.text("返回当前进度"), func(): d.exit_review(), "line", "pause:live")

static func build(d, root: Control) -> void:
	if d.arg.get("guide"):
		Guide.build(d, root)
		return
	if d.review:
		_review(d, root)
		return
	if d.arg.get("alert") == "forget" and d.frame.get("timing_enabled"):
		_confirm_forget(d, root)
		return
	var u = d.ui
	var f: Dictionary = d.frame
	var page = u.page(root, Lang.text("暂停调查"), Lang.text("案卷　 /　 ") + Registry.number(f), 1310., 688.)
	var row = u.row(page, 24)
	u.expand(row)
	var left = u.col(row, 13)
	left.custom_minimum_size.x = 430
	var ticket = u.box(left, "paper", 18)
	u.heading(ticket, Registry.series(f) + "　·　" + Registry.chapter(f), 25, u.INK)
	u.label(ticket, Registry.location(d, f) + Lang.text("　·　第 %d 步") % int(f.revision), 19, u.RUST)
	var pack = Registry.imported(f)
	if pack:
		u.label(ticket, "社区故事　《" + pack + "》", 17, u.INK)
	if f.get("community"):
		u.label(ticket, "内置支线　《第十三个名字》", 17, u.INK)
	u.btn(left, Lang.text("继续调查") if not f.get("ending") else Lang.text("返回结案"), func(): d.back(), "gold", "pause:resume")
	u.btn(left, Lang.text("调查足迹与重查"), func(): d.push("history"), "line", "pause:history")
	u.btn(left, Lang.text("案件存档"), func(): d.push("saves"), "line", "pause:saves")
	var guides = u.row(left)
	u.expand(u.btn(guides, Lang.text("调查指南"), func(): d.push("pause", {"guide": true}), "line", "pause:guide"), false)
	u.expand(u.btn(guides, Lang.text("游戏设置"), func(): d.open_settings(), "line", "pause:settings"), false)
	u.btn(left, Lang.text("返回侦探主菜单"), func(): d.go("home"), "quiet", "pause:home")
	var right = u.col(row, 17)
	u.expand(right)
	_network(d, right)
	_clock(d, root, right)
	_voice(d, right)
	u.line(page)
	u.label(page, Lang.text("每步行动后自动保存。想保留当前路线又尝试其他决定，可在调查足迹中从旧节点重查。"), 17, u.MUTED)
