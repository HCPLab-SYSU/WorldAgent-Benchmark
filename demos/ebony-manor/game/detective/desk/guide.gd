extends RefCounted
## Field guide shared by the title desk, pause menu and historical view.

static func _keys(u, box: Control, keys: String, action: String) -> void:
	var row = u.row(box, 14)
	var tile = u.label(row, keys, 18, u.GOLD, false)
	tile.custom_minimum_size = Vector2(117, 40)
	tile.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tile.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	tile.add_theme_stylebox_override("normal", u.skin(Color("081a21"), u.RULE, 4))
	var text = u.label(row, action, 19, u.TEXT)
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

static func _chapter(u, pane: Control, title: String, items: Array) -> void:
	var box = u.box(pane, "panel", 18)
	u.expand(box.get_parent())
	u.heading(box, title, 23)
	u.line(box)
	for item in items:
		_keys(u, box, item[0], item[1])

static func build(d, root: Control) -> void:
	var u = d.ui
	var page = u.page(root, "调查指南", "随身手册　 /　 九点钟声", 1440., 714.)
	var columns = u.row(page, 18)
	u.expand(columns)
	_chapter(u, columns, "走访现场", [
		["W A S D", "移动侦探"],
		["左键", "点地面寻路，点人物或标记调查"],
		["右键拖动", "环视房间"],
		["Q  /  E", "旋转镜头"],
		["滚轮", "拉近或拉远"],
		["空格", "镜头回正"],
		["H", "收起或显示调查标记"],
		["Tab", "隐藏或恢复界面"],
	])
	_chapter(u, columns, "调查与推理", [
		["F", "现场行动与相邻地点"],
		["M  /  G", "追踪目的地 / 确认下一站"],
		["L", "长篇调查线索"],
		["J", "固定原文，关联材料写笔记"],
		["R", "查看足迹，从旧节点重查"],
		["Esc", "暂停调查或返回上一页"],
		["F1", "游戏设置"],
		["F11", "切换全屏"],
	])
	var notes = u.box(columns, "paper", 20)
	u.expand(notes.get_parent())
	u.heading(notes, "第一次走进大厅", 24, u.RUST)
	u.label(notes, "先查大厅座钟，再向钢琴家求证。按 L 看线索，在 M 地图选定目的地，回到现场按 G 逐段确认。", 20, u.INK)
	u.heading(notes, "留意案件钟", 24, u.RUST)
	u.label(notes, "长篇的章内移动和重试不耗时。快案里的调查、跨区移动与等候都要花时间。", 20, u.INK)
	u.heading(notes, "回到另一种可能", 24, u.RUST)
	u.label(notes, "按 R 打开足迹，查看每次调查的依据和结果。选择旧节点重查，会另立分支，保留原案。", 20, u.INK)
	u.line(page)
	var bottom = u.row(page, 16)
	var tip = u.label(bottom, "联网时，可从足迹的逐步记录查看模型生成的条件、执行顺序和实际回响。", 18, u.MUTED)
	tip.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	u.btn(bottom, "返回", func(): d.back(), "gold", "guide:back").custom_minimum_size.x = 158
