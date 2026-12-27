extends RefCounted
## The visitor's folio, indexed by live camera and timeline. No event text ahead of time.
const Book = preload("res://camera/marks.gd")
const Lang = preload("res://locale/language.gd")
const Trails = preload("res://ui/trails.gd")
const Atlas = preload("res://ui/atlas.gd")
const Moments = preload("res://ui/moments.gd")
const TABS = {
	"atlas": "庄园平面图",
	"people": "人物名册",
	"trails": "人物行踪",
	"moments": "时刻与书签",
	"entries": "庄园纪事",
	"objects": "陈设图录",
	"settings": "设置与操作",
	"credits": "制作与致谢"
}
const ACTORS = [
	"detective",
	"butler",
	"pianist",
	"host",
	"writer",
	"merchant",
	"old_lady",
	"doctor",
	"nurse",
	"hunter",
	"gardener",
	"cook",
	"maid"
]
const ART = ["铜墨水瓶、吸墨纸与黄铜台灯", "木制箱体与外露唱臂", "铸铁灶圈与红铜烧水壶", "圆形键帽和金属字杆", "琥珀色酒瓶与白瓷茶杯", "黑漆机身上的描金花纹"]
const INDEX = {
	"atlas": "地图", "people": "人物", "trails": "行踪", "entries": "纪事",
	"objects": "陈设", "moments": "时刻", "settings": "设置", "credits": "致谢"
}
const STORY_KEYS = [
	["空格  /  Enter", "暂停或播放，按 Enter 进入下一句"],
	["↑、↓  /  ←、→", "上一句、下一句，或快退、快进 10 秒"],
	["Tab  /  J  /  P", "章节、侦探手记、切换自动与逐句演绎"],
	["C  /  V", "开关字幕、配音"],
	["F6  /  F7", "切换界面与字幕语言、切换配音语言"],
	["Esc  /  F11  /  F12", "返回、全屏、拍照"]
]
const HOW = [
	["V  /  F", "步行游览或自由飞行，再按一次返回"],
	["WASD  /  Shift", "移动，按住 Shift 加快"],
	["拖动鼠标  /  Q、E", "环视，步行时转身，飞行时升降"],
	["右键拖动  /  滚轮", "观察时平移镜头，滚轮变焦"],
	["单击人物  /  1、2", "跟随、随身视角与特写，退格键返回"],
	["空格  /  R  /  ↑、↓", "暂停、倒放与变速，移至底边展开时间轴"],
	["←、→  /  [、]", "步进十分钟，或跳转到相邻事件"],
	["T  /  B  /  Alt + ←", "定位到秒、收藏镜头与返回原镜头"],
	["C  /  G  /  K", "全知与观察、全馆与外景、重演关键场面"],
	["Tab  /  P、L、J、O", "地图、人物、行踪、纪事与陈设"],
	["H  /  M  /  F12", "隐藏界面、静音或保存照片"],
	["Esc  /  F1  /  F11", "菜单、帮助与全屏"]
]
var stills = {}
var journal = preload("res://ui/chronicle.gd").new()
var trails = Trails.new()
var atlas = Atlas.new()
var moments = Moments.new()


func take():
	for slug in Book.ITEMS:
		var path = "res://portraits/" + slug + ".webp"
		if not FileAccess.file_exists(path):
			continue
		var image = Image.load_from_file(path)
		image.generate_mipmaps()
		stills[slug] = ImageTexture.create_from_image(image)


func draw(g, a):
	var key = a.sheet
	if not TABS.has(key):
		return
	var r = Rect2((g.w - 1160.) * .5, (g.h - 764.) * .5, 1160., 764.)
	g.hits.clear()
	g.register(Rect2(0, 0, g.w, g.h), "close")
	g.draw_rect(Rect2(0, 0, g.w, g.h), Color("07121bc1"))
	g.register(r, "block")
	g.cartouche(r, Color("0c1a21fb"), g.BRASS, 13.)
	g.cartouche(r.grow(-7.), Color.TRANSPARENT, Color("a6834e5a"), 9.)
	var x = r.position.x + 45.
	var y = r.position.y + 51.
	g.crest(Vector2(x + 21, y + 1), 24.)
	var heading: Font = g.roman if Lang.en else g.song
	g.word(TABS[key], x + 65., y, 29, g.PAPER, heading)
	var nav = ["settings", "credits"]
	if a.screen == "watch" and key != "credits":
		nav = ["atlas", "people", "trails", "entries", "objects", "moments", "settings"]
	var px = r.end.x - 102. - nav.size() * 89.
	for tab in nav:
		var b = Rect2(px, y - 22., 88., 44.)
		var hot = g.register(b, tab if tab != key else "block")
		var center = b.get_center()
		g.word(INDEX[tab], center.x, y, 18, g.GOLD if hot or tab == key else g.TEXT, heading, 1)
		if key == tab:
			g.flour(center + Vector2(0, 23.), 30., g.GOLD)
		elif hot:
			g.rhombus(center + Vector2(0, 23.), 3., g.BRASS)
		px += 89.
	g.medallion("close", "close", Vector2(r.end.x - 55., y))
	g.edge(Vector2(x, y + 45.), Vector2(r.end.x - 45., y + 45.), g.RULE)
	var rect = Rect2(x, y + 67., r.size.x - 90., r.size.y - 157.)
	match key:
		"atlas":
			atlas.draw(g, a, rect)
		"moments":
			moments.draw(g, a, rect)
		"people":
			_cast(g, a, rect)
		"trails":
			trails.draw(g, a, rect)
		"entries":
			journal.draw(g, a, rect)
		"objects":
			_furniture(g, a, rect)
		"credits":
			_about(g, a, rect)


func _fit(face: Font, label: String, size: int, width: float) -> int:
	var text := Lang.text(label)
	while size > 11 and face.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
		size -= 1
	return size


func _cast(g, a, r):
	var cell = Vector2(144., 233.)
	for i in ACTORS.size():
		var id = ACTORS[i]
		var row = floori(i / 7.)
		var p = r.position + Vector2((i % 7) * 154. + 77. * row, 11. + row * 251.)
		var rect = Rect2(p, cell)
		var hot = g.register(rect, "person/" + id)
		var focus = hot or id == a.rig.subject
		g.cartouche(
			rect, Color("344848") if focus else Color("182e34"), g.GOLD if focus else Color("826e4daa"), 7.
		)
		if g.portraits.has(id):
			g.draw_texture_rect(g.portraits[id], Rect2(p + Vector2(7., 4.), Vector2(130., 162.5)), false)
		g.fade(
			Rect2(p + Vector2(1., 109.), Vector2(142, 62)), Color("112129fa"), Vector2(0, 1), Vector2(0, 0), .32
		)
		var status = a.state.poses[id].status
		var title = a.cast.LABELS[id]
		var face: Font = g.roman if Lang.en else g.song
		var stacked: bool = Lang.en and status == "dead"
		g.word(title, p.x + 72, p.y + (175. if stacked else 181.), _fit(face, title, 20, 134.),
			g.GOLD if focus else g.PAPER, face, 1)
		var location = a.stage.label(a.places[id])
		if status == "out":
			location = "已离开"
		if stacked:
			g.word("已故", p.x + 72., p.y + 219., 14, Color("e2ae8a"), g.sans, 1)
		elif status == "dead":
			location += "  ·  " + Lang.text("已故")
		g.word(location, p.x + 72, p.y + (198. if stacked else 211.), _fit(g.sans, location, 14, 134.),
			g.MUTE if status != "dead" else Color("e2ae8a"), g.sans, 1)
	g.flour(Vector2(r.get_center().x, r.end.y - 69.), 139.)
	g.word("选择一位人物跟随    ·    按 1 切换随身视角，按 2 查看近景", r.get_center().x, r.end.y - 26., 17, g.MUTE, g.sans, 1)


func _furniture(g, a, r):
	var keys = Book.ITEMS.keys()
	for i in keys.size():
		var id = keys[i]
		var item = Book.ITEMS[id]
		var p = r.position + Vector2(361. * (i % 3), floori(i / 3.) * 274.)
		var box = Rect2(p, Vector2(346., 258.))
		var hot = g.register(box, "object/" + id)
		g.cartouche(box, Color("253b3c") if hot else Color("14282f"), g.GOLD if hot else g.RULE)
		if stills.has(id):
			g.draw_texture_rect(stills[id], Rect2(p + Vector2(8, 8), Vector2(330., 185.625)), false)
		var face: Font = g.roman if Lang.en else g.song
		var room := Lang.text(a.stage.label(item[1]))
		var room_width: float = g.sans.get_string_size(room, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
		g.word(item[0], p.x + 19., p.y + 209., _fit(face, item[0], 20, 298. - room_width), g.GOLD, face)
		g.word(room, p.x + 327., p.y + 209., 15, g.MUTE, g.sans, 2)
		g.word(ART[i], p.x + 19, p.y + 236., _fit(g.sans, ART[i], 14, 308.), g.TEXT)
	g.word("选择陈设进入所在房间，拖动旋转，滚轮缩放。", r.get_center().x, r.end.y - 25., 17, g.MUTE, g.sans, 1)


func _about(g, a, r):
	var x = r.get_center().x
	var y = r.position.y
	g.crest(Vector2(x, y + 53.), 40.)
	g.word("乌 木 庄 园", x, y + 156., 42, g.PAPER, g.roman if Lang.en else g.title_face, 1)
	g.word("雪夜回响" if Lang.en else "E  B  O  N  Y     M  A  N  O  R", x, y + 208., 22, g.GOLD, g.roman, 1)
	g.flour(Vector2(x, y + 251.), 165.)
	var lines = [
		"改编自 World Agent 的 manor_night 推理案例",
		"三维演出与镜头    Codex     ·     六件室内陈设    Dot 协作组",
		"演员造型    Microsoft Rocketbox、Mint 及独立制作",
		"室内陈设与材质    Poly Haven、博物馆开放馆藏及独立制作",
		"夜曲《雪下》与环境音    程序合成     ·     引擎    Godot 4.5.1",
		"完整署名与许可见发行目录中的 licenses 文件夹。"
	]
	for i in lines.size():
		g.word(lines[i], x, y + 293. + 39. * i, 17, g.MUTE if i == 5 else g.TEXT, g.sans, 1)
	g.button(Rect2(x - 119., r.end.y - 60., 238., 44.), "返回设置", "settings")
