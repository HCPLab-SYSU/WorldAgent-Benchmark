extends "res://ui/engraving.gd"
## Interactive title over the original hall clock. Nothing here advances the case.
const Art = preload("res://ui/frontispiece.gd")
const Registry = preload("res://detective/desk/registry.gd")
var _rows: Array = []
var _boxes: Array[Rect2] = []
var _picked := 0
var _saved := false
var _stamp := ""
var _detail := ""
var _network := ""
var _api := false
var _kit
var _k := 1.
var _offset := Vector2.ZERO
var _time := 0.
var _alpha := 0.

func bind(d,customize:Callable,start:Callable):
	configure()
	_kit = d.ui
	if not Lang.en:
		song = d.ui.serif
		title_face = d.ui.serif
		sans = d.ui.sans
		roman = d.ui.roman
	var f: Dictionary = d.frame
	_saved = f.get("run_id") != null and f.run_id != ""
	_api = f.get("api_ready",false)
	_network = Registry.network(f) if _api else "仅联网调查需要配置模型，使用时可能产生费用。"
	if _saved:
		_stamp = "%s    /    %s" % [Registry.series(f),Registry.chapter(f)]
		_detail = Lang.text("%s    ·    第 %d 步") % [Registry.location(d,f),int(f.revision)]
		if f.mode == "api":
			_detail += Lang.text("    ·    联网回退" if Registry.will_fallback(f) else "    ·    联网")
		_add("continue","回顾结案" if f.get("ending") else "继续调查",Registry.load_save.bind(d,f.run_id),Rect2(110,393,464,78))
	else:
		_add("quick","开始调查",start,Rect2(110,393,464,78))
	_add("saves","案件存档",d.push.bind("saves"),Rect2(110,497,221,60))
	_add("new","新的调查" if _saved else "自选案卷",customize,Rect2(343,497,231,60))
	_add("back","庄园主菜单",d.to_menu,Rect2(110,762,175,56))
	_add("guide","调查指南",d.push.bind("pause",{"guide":true}),Rect2(297,762,138,56))
	_add("config","模型设置",d.push.bind("config"),Rect2(441,762,143,56))
	resized.connect(_arrange)
	_arrange()
	queue_redraw()

func _add(id:String,title:String,activate:Callable,area:Rect2):
	title = Lang.text(title)
	var i=_rows.size()
	var b = Button.new()
	b.mouse_default_cursor_shape=Control.CURSOR_POINTING_HAND
	b.flat=true
	b.focus_mode=Control.FOCUS_ALL
	b.set_meta("qa","home:"+id)
	b.accessibility_name=title
	var blank=StyleBoxEmpty.new()
	for st in ["normal","hover","pressed","hover_pressed","focus","disabled"]:
		b.add_theme_stylebox_override(st,blank)
	b.mouse_entered.connect(_focus.bind(i))
	b.focus_entered.connect(_focus.bind(i))
	b.pressed.connect(activate)
	_rows.append({"node":b,"id":id,"title":title,"activate":activate})
	_boxes.append(area)
	add_child(b)

func _arrange():
	_k = minf(size.x/1600.,size.y/900.)
	_offset=Vector2((size.x-1600.*_k)*.095,(size.y-900.*_k)*.5)
	for i in _rows.size():
		var box = _boxes[i]
		var n = _rows[i].node
		n.position=_offset+box.position*_k
		n.size=box.size*_k
	queue_redraw()

func _focus(i:int):
	if _picked!=i:
		_picked=i
		_alpha=0.
		queue_redraw()

func handle(event: InputEventKey) -> bool:
	match event.keycode:
		KEY_UP,KEY_W:
			_focus(posmod(_picked-1,_rows.size()))
		KEY_DOWN,KEY_S:
			_focus(posmod(_picked+1,_rows.size()))
		KEY_ENTER,KEY_KP_ENTER,KEY_SPACE:
			_rows[_picked].activate.call()
		KEY_N:
			for row in _rows:
				if row.id=="new":
					row.activate.call()
					break
		_:
			return false
	return true

func _process(dt):
	_time += minf(dt,.08)
	_alpha = minf(1.,_alpha+dt*6.5)
	queue_redraw()

func _draw():
	if not _kit:
		return
	Art.backdrop(self,true)
	# Tiny reflective dust over the warm glass, kept clear of the menu column.
	for i in 33:
		var x = size.x * (.41+.60*fposmod(i*.61803+.009*sin(_time*.28+i),1.))
		var y = size.y * fposmod(i*.3713-.015*_time*(.65+.28*sin(i)),1.)
		draw_circle(Vector2(x,y),(.9+.6*cos(i)) * _k,Color(Art.BRIGHT,.18+.13*sin(_time+i)),true,-1,true)
	draw_set_transform(_offset,0.,Vector2.ONE*_k)
	if Lang.en:
		Art.masthead(self,Vector2(338,171),"The Ninth Bell","E B O N Y    M A N O R",true,true)
	else:
		Art.masthead(self,Vector2(338,171),"九 点 钟 声","T H E    N I N T H    B E L L",true)
	var center=Vector2(338,302)
	if _saved:
		word(_stamp,center.x,291,25,Art.BONE,song,1,-1,true)
		word(_detail,center.x,332,18,Art.GOLD,sans,1,-1,true)
	else:
		word("九点，商人在房里等你。",center.x,297,23,Art.BONE,song,1,-1,true)
		word("同一时刻，有人正要烧掉那本账。",center.x,335,23,Art.BONE,song,1,-1,true)
	for i in _rows.size():
		var box=_boxes[i]
		var row=_rows[i]
		var hot=_picked==i
		var p=box.get_center()
		var utility = row.id in ["back","config","guide"]
		if not utility:
			Art.band(self,box,hot,i==0)
		elif hot:
			edge(Vector2(box.position.x+8,p.y+20),Vector2(box.end.x-10,p.y+20),Art.GOLD)
		var offset = 7.*smoothstep(0.,1.,_alpha) if hot else 0.
		var inset = 19. if utility else 31.
		Art.icon(self,"detective" if row.id=="quick" else row.id,Vector2(box.position.x+inset+offset,p.y),Art.BRIGHT if hot else Art.GOLD)
		var fs=33 if i==0 else (18 if utility else 23)
		var tint = Art.BRIGHT if hot else (Art.STILL if utility else Art.BONE)
		# Only the controls are translated here. Keep the case text intact.
		var face: Font = sans if utility else song
		var pos=Vector2(box.position.x+inset*2+offset,p.y+(face.get_ascent(fs)-face.get_descent(fs))*.5)
		draw_string(face,pos,row.title,HORIZONTAL_ALIGNMENT_LEFT,-1,fs,tint)
		if row.id=="quick":
			word("离线长篇",box.end.x-93,p.y,18,Art.GOLD,sans,2)
		if row.id=="config" and _api:
			draw_circle(Vector2(box.end.x-15,p.y),4.,Color("8fdbc4"),true,-1,true)
	edge(Vector2(121,744),Vector2(558,744),Art.FINE)
	Art.jewel(self,Vector2(115,744),3.,Art.GOLD)
	Art.jewel(self,Vector2(564,744),3.,Art.GOLD)
	draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)
	var base = Vector2(size.x-_k*73,size.y-_k*77)
	draw_set_transform(base,0.,Vector2.ONE*_k)
	word("侦 探 篇     /     乌 木 庄 园",0,-40,21,Art.BONE,song,2,-1,true)
	var hints = {
		"quick":"从大厅座钟开始，逐章调查。每一步都会自动保存。",
		"continue":"上次调查的进度已保存。",
		"saves":"查看以前的调查与结案记录。",
		"new":"选择长篇或快案，也可以导入故事、开启联网调查。",
		"back":"返回庄园，选择其他玩法。",
		"guide":"查看调查方法和操作按键。",
		"config":_network,
	}
	word(hints[_rows[_picked].id],0,0,17,Art.GOLD,sans,2,600,true)
	draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)
