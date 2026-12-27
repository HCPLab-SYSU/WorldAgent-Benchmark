extends RefCounted
const Lang = preload("res://locale/language.gd")
## A draft only lives for one visit to the setup desk. Return trips to model settings keep it.
const Volume = preload("res://detective/desk/edition.gd")
var portraits := {}
const Registry = preload("res://detective/desk/registry.gd")
const MAX_BYTES = 24 * 1024
const CHRONICLE = "manor.chronicle/1"
const SIDE_STORY = "manor.story/1"
const SCOPES = {
	"campaign": ["雪夜长卷", "八章长篇　·　十四处现场", "翻查实物，逐章推理。\n走访和重试不消耗案件时间。"],
	"full": ["全庄园快案", "自由调查　·　十四处现场", "在九点前安排人手与路线。\n移动、调查和等候都要花时间。"],
	"six": ["经典六区", "短篇重查　·　六处现场", "走访六个地点，查明行踪。\n留意每项行动的耗时。"]
}

var scope := "campaign"
var mode := "offline"
var community := false
var timing := false
var pack: Dictionary = {}
var filename := ""

func _scope(d, next: String) -> void:
	if next == scope:
		return
	var changed_format = (scope == "campaign") != (next == "campaign")
	scope = next
	if not pack.is_empty() and (changed_format or (next == "six" and not _fits_classic())):
		pack = {}
		filename = ""
		d.toast("原支线与新范围不符，已从草稿中移除。")
	d.redraw()

func _fits_classic() -> bool:
	if not pack.get("nodes") is Array:
		return false
	for node in pack.nodes:
		if not node is Dictionary or not node.get("room") in ["H", "S", "B", "R", "M", "G"]:
			return false
	return true

func _mode(d, next: String) -> void:
	if next != mode:
		mode = next
		d.redraw()

func _toggle(d) -> void:
	if scope == "campaign":
		timing = not timing
	else:
		community = not community
	d.redraw()

func _drop(d) -> void:
	pack = {}
	filename = ""
	d.redraw()

func _sample_path() -> String:
	var file = "borrowed-light.json" if scope == "campaign" else "snow-letter.json"
	var exe_path = OS.get_executable_path().get_base_dir().path_join("runtime/packs").path_join(file)
	var source = ProjectSettings.globalize_path("res://").path_join("../runtime/manor/packs").path_join(file).simplify_path()
	if OS.has_feature("editor") and FileAccess.file_exists(source):
		return source
	return exe_path

func _choose_file(d, root: Control) -> void:
	var chooser = FileDialog.new()
	chooser.title = "导入社区故事"
	chooser.access = FileDialog.ACCESS_FILESYSTEM
	chooser.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	chooser.filters = PackedStringArray(["*.json ; 社区故事"])
	chooser.use_native_dialog = true
	root.add_child(chooser)
	chooser.file_selected.connect(func(path):
		_select_file(d, path)
		chooser.queue_free()
	)
	chooser.canceled.connect(chooser.queue_free)
	chooser.popup_centered_ratio(0.70)

func _select_file(d, path: String) -> void:
	if d.page != "setup" or d.busy:
		return
	var error = load_story(path)
	if error:
		d.toast(error)
	else:
		d.redraw()

func load_story(path: String) -> String:
	if path.get_extension().to_lower() != "json":
		return "请选择 JSON 格式的故事文件。"
	var input = FileAccess.open(path, FileAccess.READ)
	if not input:
		return "无法读取故事文件，请检查文件位置和权限。"
	var raw = input.get_buffer(MAX_BYTES + 1)
	input.close()
	if raw.size() > MAX_BYTES:
		return "故事文件请控制在 24 KiB 以内。"
	var parser = JSON.new()
	if raw.size() >= 3 and raw[0] == 0xef and raw[1] == 0xbb and raw[2] == 0xbf:
		raw = raw.slice(3)
	var decoded = raw.get_string_from_utf8()
	if decoded.to_utf8_buffer() != raw:
		return "请将故事文件保存为 UTF-8 编码。"
	if parser.parse(decoded, false) != OK or not parser.data is Dictionary:
		return "无法识别故事文件，请检查 UTF-8 编码与 JSON 格式。"
	var story: Dictionary = parser.data
	var expected = CHRONICLE if scope == "campaign" else SIDE_STORY
	if story.get("format") != expected:
		return "当前案卷需要 %s 格式的故事。" % expected
	if not story.get("title") is String or story.title.strip_edges().is_empty():
		return "这份故事没有可识别的标题。"
	if story.title.length() > 24 or story.title.contains("\n") or story.title.contains("\r") or story.title.contains("\t"):
		return "请使用简短的单行故事标题。"
	pack = story
	filename = path.get_file()
	return ""

func _begin(d) -> void:
	if d.busy or d.review:
		return
	var payload = {"request_id": d.id(), "mode": mode}
	if scope == "campaign":
		payload["campaign"] = true
		payload["timing"] = timing
	else:
		payload["community"] = community
		payload["full"] = scope == "full"
	if not pack.is_empty():
		payload["pack"] = pack
	d.request("new", payload, func(data): d.adopt(data))

func _scope_box(d, col: Control) -> void:
	var u = d.ui
	var choices = u.row(col,17)
	var i = 0
	for code in SCOPES:
		var role = ["detective","pianist","butler"][i]
		if not portraits.has(role):
			var image = Image.load_from_file("res://cinema/portraits/"+role+".png")
			if image and not image.is_empty():
				image.generate_mipmaps()
				portraits[role]=ImageTexture.create_from_image(image)
		var volume = Volume.new()
		volume.set_meta("qa","setup:"+code)
		volume.setup(u,SCOPES[code].map(Lang.text),i,scope==code,portraits.get(role))
		volume.pressed.connect(_scope.bind(d,code))
		choices.add_child(volume)
		i+=1

func _network_box(d, col: Control) -> void:
	var u = d.ui
	u.heading(col, Lang.text("调查方式"), 24)
	var modes = u.row(col)
	for id in ["offline", "api"]:
		var b = u.btn(modes, Lang.text("离线调查") if id == "offline" else Lang.text("联网调查"), _mode.bind(d, id),
			"selected" if mode == id else "line", "setup:" + id)
		u.expand(b, false)
	var box = u.box(col, "ink", 18)
	var online = mode == "api"
	if online:
		var fallback = Registry.will_fallback(d.frame)
		u.label(box, Registry.network(d.frame), 19, u.GOLD if fallback else u.GREEN)
		if fallback:
			u.label(box, Lang.text("尚无可用请求次数。本次可先用本地规则，稍后在暂停菜单中配置模型。"), 18, u.TEXT)
		else:
			u.label(box, Lang.text("调查与人物决策会发送局部信息，模型按现场编写规则。请求可能计费，次数用尽后自动改用本地规则。"), 18, u.TEXT)
		u.btn(box, Lang.text("模型设置"), func(): d.push("config"), "line", "setup:config")
	else:
		u.label(box, Lang.text("本机推演全部事件，无需配置模型。"), 19, u.TEXT)
		u.label(box, Lang.text("调查途中可在暂停菜单里切换到联网。"), 17, u.MUTED)

func _story_box(d, col: Control, extra_col: Control, root: Control) -> void:
	var u = d.ui
	var long_form = scope == "campaign"
	u.heading(col, Lang.text("社区故事"), 24)
	var box = u.box(col, "panel", 18)
	if pack.is_empty():
		var sample = Lang.text("借一盏灯") if long_form else Lang.text("雪夜来信")
		u.label(box, Lang.text("随附故事《%s》") % sample, 21, u.TEXT)
		u.label(box, Lang.text("加入可选调查和额外的结案内容。"), 18, u.MUTED)
		var actions = u.row(box)
		u.expand(u.btn(actions, Lang.text("加入随附故事"), func(): _select_file(d, _sample_path()), "line", "setup:sample"), false)
		u.expand(u.btn(actions, Lang.text("导入文件…"), _choose_file.bind(d, root), "line", "setup:pack"), false)
		u.label(box, Lang.text("从本机导入 JSON    ·    最大 24 KiB"), 16, u.MUTED)
	else:
		u.label(box, "已选《" + pack.title + "》", 21, u.GOLD)
		u.label(box, filename.left(30), 17, u.MUTED)
		u.label(box, Lang.text("仅加入这次新局。进入庄园时会核对故事内容。"), 18, u.TEXT)
		u.btn(box, Lang.text("移除故事"), _drop.bind(d), "line", "setup:remove")
	u.heading(extra_col, Lang.text("本局偏好"), 24)
	var extra = u.box(extra_col, "panel", 18)
	var enabled = timing if long_form else community
	var text = Lang.text("估算本局游玩时间") if long_form else Lang.text("内置支线 · 第十三个名字")
	var hint = Lang.text("按章保存到本机，可导出或清除。暂停、回看和长时间闲置不计时。关闭后仍可断点续读。") if long_form else Lang.text("增加物证核验和结案选择，可与社区故事同时开启。")
	u.btn(extra, (Lang.text("已开启　") if enabled else Lang.text("未开启　")) + text, _toggle.bind(d),
		"selected" if enabled else "line", "setup:timing" if long_form else "setup:community")
	u.label(extra, hint, 17, u.MUTED)

func build(d, root: Control) -> void:
	var u = d.ui
	var page = u.page(root, Lang.text("选择案卷"), Lang.text("九 点 钟 声     /     新 的 调 查"), 1480., 752.)
	_scope_box(d,page)
	var pane = u.row(page,22)
	u.expand(pane)
	var network = u.col(pane,14)
	var stories = u.col(pane,14)
	var options = u.col(pane,14)
	for column in [network,stories,options]:
		u.expand(column)
	_network_box(d,network)
	_story_box(d,stories,options,root)
	u.line(page)
	var footer = u.row(page, 18)
	u.btn(footer, Lang.text("返回"), func(): d.back(), "line", "setup:back")
	var note = u.label(footer, Lang.text("新案单独保存，不会覆盖以前的调查。"), 18, u.MUTED)
	note.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fallback = mode == "api" and Registry.will_fallback(d.frame)
	var start = u.btn(footer, Lang.text("进入庄园 · 本地回退") if fallback else Lang.text("进入庄园    →"), _begin.bind(d), "gold", "setup:begin")
	start.custom_minimum_size = Vector2(234, 52)
