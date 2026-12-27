extends RefCounted
const Lang = preload("res://locale/language.gd")
const Art = preload("res://ui/frontispiece.gd")
const EXPLORATION = [
	["salon", "会客室试走", "以侦探的身份走动、查看与交谈"],
	["observe", "自由观察", "含剧透    ·    俯瞰庄园，跟随任一人物"],
	["wander", "步行游览", "含剧透    ·    从雪中的大门出发，步行探索庄园"],
	["cinema", "全知放映", "含剧透    ·    回放原案 154 小时"],
	["explore_back", "返回主菜单", ""]
]
const OPTIONS = [
	["settings", "设置与操作", "画质、声音与按键"],
	["quit", "退出游戏", ""]
]
var choice := 0
var latest = Vector2(-100., -100.)
var exploring := false


func focus_story(game):
	# 有进度时回车接着看。返回前停在按钮上的鼠标要等实际移动后再改变选项。
	exploring = false
	choice = 1 if game.feature.resume_time > 0. else 0
	latest = game.panel.cursor


func focus_title(game):
	focus_story(game)
	if game.feature.resume_time <= 0.:
		navigate(game, -1)


func show_exploration(game, opened: bool):
	exploring = opened
	choice = 0
	if not opened:
		var entries := options(game)
		for i in entries.size():
			if entries[i][0] == "explore":
				choice = i
				break
	latest = game.panel.cursor
	game.panel.hits.clear()
	game.panel.queue_redraw()


func options(game) -> Array:
	if exploring:
		return EXPLORATION + OPTIONS
	var total := roundi(game.feature.duration)
	var runtime := "%02d:%02d" % [floori(total / 60.), total % 60]
	var entries := [["story", "剧情放映", Lang.text("《雪夜回响》   ·   自动放映 %s") % runtime]]
	var elapsed: float = game.feature.resume_time
	if elapsed > 0.:
		var stamp := "%02d:%02d" % [floori(elapsed / 60.), floori(elapsed) % 60]
		entries.append(["story_continue", "继续剧情", stamp])
	entries.append(["gallery", "章节图谱", "分支、世界记录与关联溯源"])
	if game.marked:
		var label := "返回会客室" if game.back == "walk" else "返回原镜头"
		if game.back == "watch" and game.reel.film:
			label = "继续全知放映"
		entries.append(["resume", label, ""])
	elif game.reading.latest:
		var point = game.reading.latest
		var caption = Lang.text(game.stage.label(point.rig.room)) + "    ·    " + game.book.stamp(point.time)
		var label := "继续步行" if point.roaming else "继续观察"
		if point.rig.mode == "film":
			label = "继续全知放映"
		entries.append(["resume", label, caption])
	entries.append(["explore", "探索庄园", "会客室试走、自由观察、步行游览与全知放映"])
	return entries + OPTIONS + [["detective", "扮演侦探", "九点钟声    /    八章调查"]]


static func language_button(g, rect: Rect2):
	var hot = g.register(rect, "language")
	g.cartouche(rect, Color("263736ed") if hot else g.BG, g.GOLD if hot else g.RULE, 5.)
	var p := rect.get_center()
	g.word("中文", p.x - 39., p.y, 16, g.TEXT if Lang.en else g.GOLD, g.sans, 1)
	g.word("/", p.x - 10., p.y, 16, g.BRASS, g.sans, 1)
	g.word("English", p.x + 31., p.y, 16, g.GOLD if Lang.en else g.TEXT, g.sans, 1)


# Keep the canonical order for story bookmarks. Pointer and keys use visual order.
func order_for(list: Array) -> Array:
	if exploring:
		return range(list.size())
	var ids: Array = [list.size()-1]
	for i in list.size()-1:
		ids.append(i)
	return ids


func navigate(game, direction: int):
	var order := order_for(options(game))
	choice = order[posmod(order.find(choice)+direction,order.size())]
	latest = game.panel.cursor


func draw(g,game):
	Art.backdrop(g,false)
	var w: float = g.w
	var h: float = g.h
	var k = minf(w/1600.,h/900.)
	var left = (w-1600.*k)*.095
	var top = (h-900.*k)*.5
	var corner = Vector2(left,top)
	var list = options(game)
	var ids = order_for(list)
	var moved = g.cursor != latest
	var rows = {}
	var y := 300.
	var step := 68.
	for idx in ids:
		var code = list[idx][0]
		var r: Rect2
		match code:
			"settings": r=Rect2(113,780,228,60)
			"quit": r=Rect2(370,780,197,60)
			_:
				var big = code in ["story","detective"]
				var height = 79. if big else (46. if code in ["resume","story_continue"] else step)
				if code in ["gallery","explore_back"]:
					y+=20.
				r=Rect2(114,y,454,height)
				y+=height
		rows[idx] = r
		var hit = g.register(Rect2(corner+r.position*k,r.size*k),code)
		if moved and hit:
			choice=idx
	choice=clampi(choice,0,list.size()-1)
	latest = g.cursor
	g.draw_set_transform(corner,0.,Vector2.ONE*k)
	if Lang.en:
		Art.masthead(g,Vector2(338,171),"EBONY MANOR","乌  木  庄  园",false,true)
	else:
		Art.masthead(g,Vector2(338,171),"乌 木 庄 园","E B O N Y     M A N O R")
	for i in ids:
		_entry(g,list[i],rows[i],choice==i)
	g.edge(Vector2(118,762),Vector2(552,762),Art.FINE)
	g.rhombus(Vector2(113,762),3.,Art.GOLD)
	g.rhombus(Vector2(557,762),3.,Art.GOLD)
	g.edge(Vector2(343,798),Vector2(343,823),Art.FINE)
	g.draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)
	var pos = Vector2(w-73*k,h-95*k)
	g.draw_set_transform(pos,0.,Vector2.ONE*k)
	_caption(g,list[choice])
	g.draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)
	g.word("v" + str(ProjectSettings.get_setting("application/config/version")), w-287*k, 53*k+21, 18, Art.BONE, g.roman, 2, -1., true)
	language_button(g,Rect2(w-263*k,53*k,148,42))
	g.medallion("sound","mute" if game.muted else "sound",Vector2(w-75*k,53*k+21))


func _entry(g,item:Array,box:Rect2,hot:bool):
	var p = box.get_center()
	var key = item[0]
	var large = key in ["story","detective"]
	var utility = key in ["settings","quit"]
	var emphasis = key == "detective"
	var face = g.roman if Lang.en else g.song
	var ink = Art.BRIGHT if hot else Art.BONE
	if not utility:
		Art.band(g,box,hot,emphasis)
	var icon = {"settings":"config","explore":"wander","explore_back":"back"}.get(key,key)
	Art.icon(g,icon,Vector2(box.position.x+(23 if utility else 37),p.y),Art.BRIGHT if hot else Art.GOLD)
	var x = box.position.x+(48. if utility else 76.)
	var size = 21 if utility else (31 if large else 24)
	if utility and hot:
		g.edge(Vector2(x,p.y+19),Vector2(x+103,p.y+19),Art.GOLD)
	g.word(item[1],x,p.y,size,ink,face,0,-1.,true)
	if not Lang.en and large:
		g.word("九点钟声" if emphasis else "雪夜回响",box.position.x+338,p.y+2,17,Art.GOLD,g.song,2,150,true)
	if key=="story_continue":
		g.word(str(item[2]),box.end.x-74,p.y,19,Art.GOLD,g.roman,2)
	elif hot and key in ["detective", "gallery"]:
		var pos = Vector2(box.end.x-74,p.y)
		g.cartouche(Rect2(pos-Vector2(14,13),Vector2(28,26)),Color("06131a66"),Art.FINE,3.)
		g.word("D" if key == "detective" else "G",pos.x,pos.y,15,Art.BRIGHT,g.roman,1)


func _caption(g,entry:Array):
	var key = entry[0]
	var title = ""
	var detail = ""
	match key:
		"detective":
			title = "The Ninth Bell" if Lang.en else "九点钟声"
			detail = "Eight chapters    /    Dialogue and puzzles in Chinese" if Lang.en else "亲手查验证物，与证人对质，重建这一夜的真相。"
		"story","story_continue":
			title = "Echoes in the Snow" if Lang.en else "雪夜回响"
			if key=="story":
				detail = "Eight chapters    /    32 min 53 sec" if Lang.en else "八章有声剧情    /    约 33 分钟"
			else:
				detail = ("Resume from   " if Lang.en else "从这里继续   ")+str(entry[2])
		"quit":
			title = "Farewell" if Lang.en else "离开庄园"
			detail = "Your progress is saved locally." if Lang.en else "进度会保留在这台电脑上。"
		_:
			title = Lang.text(entry[1])
			detail = Lang.text(entry[2])
	g.word(title,0,-19,31,Art.BONE,g.roman if Lang.en else g.song,2,-1.,true)
	g.edge(Vector2(-300,11),Vector2(0,11),Art.FINE)
	Art.jewel(g,Vector2(-306,11),3.,Art.GOLD)
	g.word(detail,0,38,18,Art.BONE,g.sans,2,705.,true)
