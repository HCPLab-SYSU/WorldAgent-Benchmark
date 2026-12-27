extends RefCounted
## The form lives only on this page. No secret or endpoint is stored in an argument,
## a save, a preference, a button tag, an error message or a persistent desk object.
const Registry = preload("res://detective/desk/registry.gd")
const ADDRESS = "https://newapi.x-era.com/v1"
const MODEL = "deepseek-flash"

static func _wipe(fields: Dictionary) -> void:
	# LineEdit.clear() is undoable. Replace the control so previous destinations
	# cannot share a secret through Undo after a preset switch.
	var old: LineEdit = fields.key
	var parent = old.get_parent()
	var slot = old.get_index()
	old.clear()
	var fresh: LineEdit = old.duplicate(0)
	parent.remove_child(old)
	old.queue_free()
	parent.add_child(fresh)
	parent.move_child(fresh, slot)
	fields.key = fresh

static func _preset(fields: Dictionary) -> void:
	_wipe(fields)
	fields.base_url.text = ADDRESS
	fields.model.text = MODEL
	fields.timeout.text = "20"
	fields.key.grab_focus()

static func _apply(d, response: Dictionary) -> void:
	for key in ["api_limit", "api_remaining", "api_timeout", "api_last"]:
		d.frame.erase(key)
	d.frame.merge(response, true)
	d.back()
	var text = "已清除模型连接。联网调查将使用本地回退。"
	if response.get("api_ready"):
		text = "已保存到本次会话。下一次联网行动才会连接服务。"
	d.toast(text)

static func _clear(d, fields: Dictionary) -> void:
	if d.review or d.busy:
		return
	_wipe(fields)
	d.request("config", {}, func(data): _apply(d, data))

static func _range(field: LineEdit, maximum: int) -> bool:
	var value = field.text.strip_edges()
	return value.is_valid_int() and value.to_int() >= 1 and value.to_int() <= maximum

static func _local(address: String) -> bool:
	var host = address.to_lower().get_slice("://", 1).get_slice("/", 0)
	if host.begins_with("["):
		return host == "[::1]" or host.begins_with("[::1]:")
	return host.get_slice(":", 0) in ["localhost", "127.0.0.1"]

static func _submit(d, fields: Dictionary) -> void:
	if d.review or d.busy:
		return
	var address = fields.base_url.text.strip_edges()
	var model = fields.model.text.strip_edges()
	if not address.begins_with("https://") and not (address.begins_with("http://") and _local(address)):
		d.toast("请输入 HTTPS 地址。本机回环服务也可以使用 HTTP。")
		fields.base_url.grab_focus()
		return
	if "?" in address or "#" in address or "@" in address:
		d.toast("服务地址不能包含密码、查询参数或锚点。")
		fields.base_url.grab_focus()
		return
	if model.is_empty():
		d.toast("请填写服务提供的模型名称。")
		fields.model.grab_focus()
		return
	if fields.key.text.strip_edges().is_empty() and not _local(address):
		d.toast("连接外部服务需要 API 密钥。")
		fields.key.grab_focus()
		return
	if not _range(fields.max_calls, 1000):
		d.toast("请求上限为 1 至 1000 次，请填写整数。")
		fields.max_calls.grab_focus()
		return
	if not _range(fields.timeout, 60):
		d.toast("单次超时为 1 至 60 秒，请填写整数。")
		fields.timeout.grab_focus()
		return
	var payload = {
		"base_url": address, "model": model, "key": fields.key.text.strip_edges(),
		"max_calls": fields.max_calls.text.to_int(), "timeout": fields.timeout.text.to_int()
	}
	_wipe(fields)
	d.request("config", payload, func(data): _apply(d, data))

static func _input_field(u, parent: Control, fields: Dictionary, tag: String, title: String, placeholder: String, secret := false) -> LineEdit:
	u.label(parent, title, 18, u.GOLD, false)
	var e = u.edit(parent, placeholder, secret)
	e.set_meta("qa", "config:" + tag)
	e.max_length = {"base_url": 2048, "model": 180, "key": 4096}.get(tag, 6)
	if secret:
		e.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_PASSWORD
		e.drag_and_drop_selection_enabled = false
	fields[tag] = e
	return e

static func build(d, root: Control) -> void:
	var u = d.ui
	var frame: Dictionary = d.frame
	var page = u.page(root, "模型设置", "本机会话　 /　 Chat Completions", 1380., 732.)
	var row = u.row(page, 26)
	u.expand(row)
	var left = u.col(row, 12)
	u.expand(left)
	left.size_flags_stretch_ratio = 1.26
	var fields = {}
	var preset = u.btn(left, "填入 X-Era　·　deepseek-flash　/　20 秒",
		_preset.bind(fields), "line", "config:preset")
	preset.tooltip_text = "填入服务地址、模型和超时，清空已经输入的密钥。"
	var url = _input_field(u, left, fields, "base_url", "服务地址", "https://…/v1")
	_input_field(u, left, fields, "model", "模型名称", "服务提供的模型 ID")
	_input_field(u, left, fields, "key", "API 密钥", "仅本机回环服务可留空", true)
	url.text_changed.connect(func(_text):
		if not fields.key.text.is_empty() or fields.key.has_undo() or fields.key.has_redo():
			_wipe(fields)
			d.toast("服务地址改变，已清空密钥。")
	)
	var budget = u.row(left, 18)
	var n = u.col(budget)
	u.expand(n, false)
	var calls = _input_field(u, n, fields, "max_calls", "请求上限　/　次", "1–1000")
	calls.text = str(int(frame.get("api_limit", 30)))
	calls.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
	var t = u.col(budget)
	u.expand(t, false)
	var seconds = _input_field(u, t, fields, "timeout", "单次超时　/　秒", "1–60")
	seconds.text = str(int(frame.get("api_timeout", 20)))
	seconds.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
	u.label(left, "更改服务地址或使用预设会清空已填密钥。请核对地址后再输入。", 17, u.MUTED)
	var right = u.col(row, 16)
	u.expand(right)
	var summary = u.box(right, "gold", 20)
	u.heading(summary, "当前连接", 22, u.GOLD)
	u.label(summary, Registry.network(frame), 20, u.TEXT)
	if frame.get("api_ready"):
		Registry.receipt(u, summary, frame)
		u.label(summary, "保存后替换当前配置并重置请求次数。", 17, u.MUTED)
		u.btn(summary, "清除当前配置", _clear.bind(d, fields), "danger", "config:clear")
	else:
		u.label(summary, "断网也能完整游玩。只有联网调查会向服务发送当前行动所需的信息。", 18, u.TEXT)
	var notes = u.box(right, "panel", 20)
	u.heading(notes, "一次调查如何使用模型", 22)
	u.label(notes, "模型编排动作与复查条件。打开调查足迹，可查看每步规则的来源和执行结果。", 18)
	u.label(notes, "侦探和其他人物共用次数。一次行动中的人物决策另共用一份超时。超时或次数用尽时由本机接续。", 18, u.TEXT)
	u.label(notes, "初次体验建议上限 2 次。服务可能收费，请求上限不等于金额上限。", 18, u.GOLD)
	u.line(page)
	var footer = u.row(page, 20)
	u.btn(footer, "取消", func(): d.back(), "line", "config:back")
	var note = u.label(footer, "密钥仅供本次游戏使用，不写入案卷。保存时不会发起模型请求。", 17, u.MUTED)
	note.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var apply = u.btn(footer, "保存配置", _submit.bind(d, fields), "gold", "config:save")
	apply.custom_minimum_size.x = 176
	apply.disabled = d.review
