extends RefCounted
## Six-room and expanded short investigations. All actions are offered by the kernel.
const Brief = preload("res://detective/short/brief.gd")
const Wait = preload("res://detective/short/wait.gd")
const Statement = preload("res://detective/short/statement.gd")
const Result = preload("res://detective/short/result.gd")
const Timeline = preload("res://detective/short/timeline.gd")
const Watch = preload("res://detective/short/watch.gd")

var _wait = Wait.new()
var _statement = Statement.new()
var _result = Result.new()


func wish(frame: Dictionary) -> String:
	return Brief.wish(frame)


func build(d, root: Control) -> void:
	var f: Dictionary = d.frame
	if d.page == "short_result" or d.arg.get("detail", false):
		_result.build(d, root)
		return
	if not d.review and not f.get("ending"):
		for a in f.get("actions", []):
			if a.id != d.arg.get("id", ""):
				continue
			match a.id:
				"wait":
					_wait.build(d, root)
				"accuse":
					_statement.build(d, root)
				_:
					_confirm(d, root, a)
			return
	var page = d.ui.page(root, "行动不可用", "调查手记", 730., 380.)
	d.ui.label(page, "回到当前案卷，查看此刻可以进行的行动。")
	d.ui.spacer(page)
	d.ui.btn(page, "返回", d.back, "line", "short:back")


func key(d, event: InputEventKey) -> bool:
	if d.busy or not event.pressed:
		return false
	if d.page == "short_result":
		if d.frame.get("ending"):
			return false
		if event.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and not event.echo:
			if d.get_viewport().gui_get_focus_owner() == null:
				d.go("field")
				return true
	if d.page == "short" and not d.review and not d.frame.get("ending"):
		match d.arg.get("id", ""):
			"wait":
				return _wait.key(event)
			"accuse":
				return _statement.key(d, event)
	return false


func _confirm(d, root: Control, a: Dictionary) -> void:
	var u = d.ui
	var f: Dictionary = d.frame
	var moving: bool = a.id.begins_with("move:")
	var target: String = a.target if moving else f.room
	var end := int(f.time) + int(a.minutes)
	var kicker := "%s    /    %s" % [d.room_name(f.room), "跨区移动" if moving else "现场行动"]
	if a.id.begins_with("extra:"):
		kicker = "%s    /    社区故事" % d.room_name(f.room)
	var page = u.page(root, a.label, kicker, 1080. if a.id.begins_with("extra:") else 1000., 606.)
	var body = u.row(page, 26)
	u.expand(body)
	var profile = u.box(body, "ink", 14)
	profile.get_parent().custom_minimum_size.x = 250
	u.spacer(profile)
	if a.target in Brief.PEOPLE:
		Brief.portrait(d, profile, a.target, Vector2(206, 250))
		u.line(profile)
		Brief.center(u.heading(profile, d.person_name(a.target), 24))
	else:
		var clock = Watch.new()
		profile.add_child(clock)
		clock.configure(u.roman, int(f.time), 218.)
		clock.show_time(mini(end, 360))
		Brief.center(u.label(profile, "预计抵达" if moving else "预计完成", 17, u.MUTED))
		Brief.center(u.heading(profile, d.format_time(mini(end, 360)), 28))
	u.spacer(profile)
	var notes = u.scroll(body)
	var route = u.box(notes, "paper", 18)
	var times = u.row(route, 18)
	u.heading(times, d.format_time(int(f.time)), 29, u.INK)
	u.spacer(times)
	u.label(times, "经过 %d 分钟" % int(a.minutes), 19, u.RUST, false)
	u.spacer(times)
	u.heading(times, d.format_time(mini(end, 360)), 29, u.INK)
	u.line(route)
	if a.id.begins_with("extra:"):
		u.label(route, "《%s》" % f.pack_title, 18, u.RUST)
	u.label(route, str(a.description), 22, u.INK)
	if moving:
		u.label(notes, Brief.ROOMS.get(target, ""), 20, u.TEXT)
	if a.id.begins_with("assign:") and f.assignment != "none":
		var old := "守门" if f.assignment == "guard" else "取账"
		u.label(notes, "本次委托生效后，将取消先前的「%s」安排。" % old, 20, u.GOLD)
	Brief.show_alerts(u, notes, Brief.warnings(d, end, target, a.id))
	u.line(notes)
	var strip = Timeline.new()
	notes.add_child(strip)
	strip.configure(u, int(f.time), end)
	Brief.center(u.label(notes, Brief.status(d), 17, u.MUTED))
	u.line(page)
	var foot = u.row(page)
	u.btn(foot, "取消", d.back, "quiet", "short:back")
	u.spacer(foot)
	u.label(foot, "确认后，庄园里的人也会继续行动。", 17, u.MUTED, false)
	var ok = u.btn(foot, "动身" if moving else "确认行动", d.act.bind(a.id), "gold", "short:commit")
	ok.custom_minimum_size.x = 176
