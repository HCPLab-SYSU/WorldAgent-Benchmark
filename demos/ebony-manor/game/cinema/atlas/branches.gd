extends RefCounted
const Alt=preload("possibilities.gd")
const Threads=preload("threads.gd")
const Lang=preload("res://locale/language.gd")
const Record=preload("record.gd")
const GOLD=Color("e5b976")
const PEARL=Color("ffebbc")
const MIST=Color("b6cbd3")
const DUSK=Color("758b9e")
const JADE=Color("88e9d7")
const NIGHT=Color("081523")
const LINE=Color("a0afbf50")
const NUM=["I","II","III","IV","V","VI","VII","VIII"]
var winter:Texture2D
var haze:GradientTexture2D
var stamp:GradientTexture2D
var epoch=0.
const WIDTH=1600.
const CENTER=Vector2(800,420)
const X=[102.,284.,465.,646.,827.,1008.,1189.,1448.]
const Y=[436.,410.,458.,435.,408.,450.,418.,437.]
# [source, lane, column indexes, merge target or -1]. The two outer paths
# depart from earlier *alternatives*, so examining them reveals a second fork.
const PLAN=[[0,-1,[1,2],3],[1,1,[2,3],4],[8,-2,[2,3,4,7],-1],[10,2,[3,4,5,7],-1],[4,-1,[5,6,7],-1],[4,1,[5,6,7],-1]]
const FIRST=[8,10,12,16,20,23]
const FINISH=[15,22,7,25,19]
const FILM=[0,1,2,3,4,5,6,7]
const NAV_BOTTOM=114.
var pages={}
var boxes=[]
var edges=[]
var owner=[]
var current=-1
var highlighted=-1
var branch := -1
var diverges_at := 0
var en=false
var layouts={}
var active_path=[]
var overview=false
var show_branch=-1

func text(zh:String,english:String)->String:
	return english if Lang.en else zh

func _init():
	for i in 8:
		var extent=Vector2(228,116) if i==7 else (Vector2(155,113) if i in [0,3,6] else Vector2(149,61))
		boxes.append(Rect2(Vector2(X[i],Y[i])-extent*.5,extent))
		owner.append(-1)
		if i:edges.append([i-1,i,-1])
	for r in PLAN.size():
		var plan=PLAN[r]
		var previous=plan[0]
		for col in plan[2]:
			var i=boxes.size()
			var y=437.+plan[1]*131.
			if col!=7:y+=[-6.,9.,-10.,7.,2.,-7.,12.,0.][col]
			var extent=Vector2(228,116) if col==7 else Vector2(146,57)
			boxes.append(Rect2(Vector2(X[col],y)-extent*.5,extent))
			owner.append(r)
			edges.append([previous,i,r])
			previous=i
		if plan[3]>=0:edges.append([previous,plan[3],r])

func layout(n:int)->Array:
	if layouts.has(n):return layouts[n]
	var result=boxes.duplicate()
	var offsets=[
		[0,23,-30,-18,39,-14,21,0],
		[0,-27,12,27,-18,-8,-23,0],
		[0,20,-35,-24,40,8,6,0],
		[0,0,0,0,0,0,0,0],
		[0,12,-15,23,26,-33,-16,0],
		[0,38,-28,22,-13,-32,17,0],
		[0,25,6,-22,30,-15,32,0],
		[0,-18,10,18,-20,19,-14,0]
	]
	# Keep the same route IDs when projecting the whole archive at smaller scale.
	for i in result.size():
		var r:Rect2=result[i]
		if i<8:
			r.position.y+=offsets[n][i]
		elif not i in FINISH:
			r.position.y+=sin(float(n*29+i*7))*15.
		if i in [13,14] and n in [0,2,5,6]:
			r.position.x+=181.
		if i==14 and n in [1,4,7]:r.position.x+=362.
		if i==18 and n in [2,4,6]:r.position.x+=181.
		if i in [16,17] and n in [0,5]:r.position.x+=70.
		if n in [1,2,5,7]:
			r.position.y=874.-r.end.y
		result[i]=r
	layouts[n]=result
	return result

func make_page(n:int):
	if en!=Lang.en:
		pages.clear()
		en=Lang.en
	if pages.has(n):return pages[n]
	var real=Threads.CHAPTERS[n].duplicate()
	real.sort_custom(func(left,right):return left[0]<right[0])
	var names=[]
	for c in real:names.append(c[2 if Lang.en else 1])
	for path in Alt.ROUTES[n]:names.append_array(Array(path[int(Lang.en)].split("|")))
	var page={"real":real,"names":names}
	pages[n]=page
	return page

func choose(n:int):
	current=n
	highlighted=-1
	branch=-1
	diverges_at=0
	overview=false
	active_path=[]
	show_branch=-1

func chain(i:int)->Array:
	var route=[i]
	while route[0]>0:
		var head=route[0]
		for e in edges:
			if e[1]==head:
				route.push_front(e[0])
				break
	return route

func focus(n:int,i:int):
	current=n
	highlighted=i
	branch=-1
	diverges_at=0
	if i<8:
		active_path=[]
		return
	branch=owner[i]
	var plan=PLAN[branch]
	var last=FIRST[branch]+plan[2].size()-1
	active_path=chain(last)
	while active_path[diverges_at]<8:
		diverges_at+=1
	if plan[3]>=0:
		for k in range(plan[3],8):active_path.append(k)

func route() -> Array:
	return FILM if branch < 0 else active_path

# Changing the cursor must not discard the chosen route at a shared node.
# E.g. the fuel hypothesis goes through node 8, which also starts route 0.
func step(direction: int) -> int:
	var path := route()
	var at := path.find(highlighted)
	if at < 0:
		at = -1 if direction > 0 else 0
	highlighted = path[posmod(at + direction, path.size())]
	return highlighted

func release():
	winter=null
	haze=null
	stamp=null
	pages.clear()
	choose(-1)

func _ink(b,g,label:String,p:Vector2,sz:int,color:Color,font:Font,align:=0,w:=2000.):
	b._text(g,label,p,sz,color,font,align,w)



func sky(g):
	if not haze:
		winter=Record.webp("res://cinema/atlas/winter.webp")
		haze=GradientTexture2D.new()
		haze.gradient=Gradient.new()
		haze.gradient.offsets=PackedFloat32Array([0.,.27,.65,1.])
		haze.gradient.colors=PackedColorArray([Color("040e1aee"),Color("081b2bbc"),Color("061527ed"),Color("040e1af9")])
		haze.width=4
		haze.height=512
		haze.fill_from=Vector2.ZERO
		haze.fill_to=Vector2.DOWN
		stamp=GradientTexture2D.new()
		stamp.gradient=Gradient.new()
		stamp.gradient.colors=PackedColorArray([Color.WHITE,Color.TRANSPARENT])
		stamp.fill=GradientTexture2D.FILL_RADIAL
		stamp.fill_from=Vector2(.5,.5)
		stamp.fill_to=Vector2(1.,.5)
	epoch=Time.get_ticks_msec()*.001
	var full=Rect2(-80,-55,1760,990)
	if winter:g.draw_texture_rect(winter,full,false,Color("8baacc"))
	g.draw_texture_rect(haze,full,false)
	# The clock is etched into the night sky, never a panel around the controls.
	var c=Vector2(800,433)
	for radius in [287.,302.,312.,385.]:
		g.draw_arc(c,radius,0,TAU,180,Color("ccddec16"),1.,true)
	for i in 120:
		var v=Vector2.from_angle(i*TAU/120.)
		g.edge(c+v*302,c+v*(315 if i%5==0 else 307),Color("dfb87f26"),1.)
	for i in 128:
		var at=Vector2(1600*fposmod(i*.754877+.005*sin(epoch*.18+i),1.),900*fposmod(i*.56984+epoch*(.003+i%5*.0006),1.))
		g.draw_circle(at,.55+i%4*.23,Color(MIST,.14+.11*sin(epoch*.65+i)),true,-1,true)

func _halo(g,point:Vector2,r:float,col:Color):
	g.draw_texture_rect(stamp,Rect2(point-Vector2.ONE*r,Vector2.ONE*r*2),false,col)

func _star(g,p:Vector2,r:float,col:Color):
	var pts=PackedVector2Array()
	for i in 8:
		pts.append(p+Vector2.from_angle(i*PI/4.)*r*(.29 if i%2 else 1.))
	g.draw_colored_polygon(pts,col)

func _curve(g,p:Vector2,q:Vector2,col:Color,progress:float,thin:=false):
	var trace=PackedVector2Array()
	var dx=Vector2((q.x-p.x)*.48,0)
	var total=32
	for j in total+1:
		trace.append(p.bezier_interpolate(p+dx,q-dx,q,j/float(total)))
	g.draw_polyline(trace,Color("93afbc80"),1.12,true)
	if progress<=0.:return
	var end=clampi(ceili(progress*total),1,total)
	var pts=trace.slice(0,end+1)
	if not thin:g.draw_polyline(pts,Color(col,.105),6.,true)
	g.draw_polyline(pts,col,1.3 if thin else 2.,true)
	if progress<1.:
		_halo(g,pts[-1],22.,Color(col,.8))
		_star(g,pts[-1],6.,PEARL)

func _photo(g,img,p:Vector2,r:float,col:Color,lit:bool,oval:=false):
	# Circular cameo, fine inner rim and two interrupted outer arcs.
	_halo(g,p,r*1.6,Color(col,.26 if lit else .10))
	g.draw_circle(p,r+2,NIGHT,true,-1,true)
	var stretch=1.6 if oval else 1.
	var ring=PackedVector2Array()
	var uv=PackedVector2Array()
	for i in 72:
		var dir=Vector2.from_angle(TAU*i/72.)
		ring.append(p+dir*r*Vector2(stretch,1))
		uv.append(Vector2(.50,.48)+dir*Vector2(.267*stretch,.474))
	if img:g.draw_polygon(ring,PackedColorArray([Color.WHITE if lit else Color("8897a8")]),uv,img)
	for extra in [2.,5.]:
		var frame=PackedVector2Array()
		for i in 81:
			var angle=TAU*i/80.
			frame.append(p+Vector2.from_angle(angle)*Vector2(r*stretch+extra,r+extra))
		g.draw_polyline(frame,col if extra==2. else Color(col,.5),1.1,true)
	for signum in [-1,1]:
		g.rhombus(p+Vector2(signum*(r*stretch+6),0),2.9,col)

func _label(g,s:String,p:Vector2,color:Color,fs:int,font:Font,w:float):
	while fs>13 and font.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,fs).x>w:fs-=1
	var start=Vector2(p.x-minf(w,font.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,fs).x)*.5,p.y+(font.get_ascent(fs)-font.get_descent(fs))*.5).round()
	g.draw_string_outline(font,start,s,HORIZONTAL_ALIGNMENT_LEFT,w,fs,4,Color("041122bd"))
	g.draw_string(font,start,s,HORIZONTAL_ALIGNMENT_LEFT,w,fs,color)

func _point(tile:Rect2)->Vector2:
	return tile.get_center()+Vector2(0,-8)

func paint_chapter(g,f,b,a,n:int,off:Vector2):
	var tiles=layout(n)
	var page=make_page(n)
	var t=a.age if n==b.rec.chapter else 12.
	var pick=highlighted if n==current else -1
	var trace=active_path if n==current else []
	if n<a.unlocked:
		_curve(g,_point(tiles[7])+off,Vector2(WIDTH,0)+_point(layout(n+1)[0])+off,GOLD,1.,true)
	var left = CENTER.x+(off.x-CENTER.x)*a.zoom+a.pan.x
	if left >= WIDTH or left + WIDTH*a.zoom <= 0.:return
	for pass_id in 2:
		for edge in edges:
			var i=edge[0]
			var j=edge[1]
			var real=edge[2]<0
			var hot=not real and trace.has(i) and trace.has(j)
			if (pass_id==0)==(real or hot):continue
			var u=smoothstep(.17+(j-1)*.85,.95+(j-1)*.85,t) if real else (1. if hot else 0.)
			_curve(g,_point(tiles[i])+off,_point(tiles[j])+off,JADE if hot else GOLD,u)
	for i in tiles.size():
		var p=_point(tiles[i])+off
		# A neighbouring chapter can contribute a single connecting line
		# without any of its illustrated nodes entering the viewport.
		var screen_x = CENTER.x+(p.x-CENTER.x)*a.zoom+a.pan.x
		if screen_x < -90.*a.zoom or screen_x > WIDTH+90.*a.zoom:continue
		var real=i<8
		var lit=real and t>=i*.85
		var end=i in FINISH
		var picture=i in [0,3,6] or end
		var r=(36. if i==7 else 27.) if end else 28.
		var above=not picture and i in [1,8,10]
		var box=Rect2(p-Vector2(83,44 if picture or above else 18),Vector2(166,114 if picture else 61))
		b.bounds.append([box,100*n+i])
		var hover=box.has_point(a.graph_cursor(g.cursor))
		var chosen=hover or i==pick
		var color=PEARL if lit else MIST
		if not real and (trace.has(i) or chosen):color=JADE
		if chosen:_halo(g,p,60,Color(color,.20))
		if picture:
			var plate=page.real[i][0] if real else Alt.PLATES[n][FINISH.find(i)]
			_photo(g,b.rec.photo(plate),p,r,color if lit or chosen or trace.has(i) else DUSK,lit or chosen or trace.has(i),true)
		else:
			var fork=i in [1,4,8,10]
			var q=9 if fork else 6
			g.draw_circle(p,q+3,NIGHT,true,-1,true)
			if lit or chosen or i in trace:_halo(g,p,24,Color(color,.32))
			if fork:
				g.rhombus(p,q,color,false)
				g.rhombus(p,3.5,color)
			else:
				g.draw_circle(p,q,color,false,1.2,true)
				g.draw_circle(p,2.5,color,true,-1,true)
			if chosen:g.draw_arc(p,15,0,TAU,40,color,1.,true)
		var caption=p+Vector2(0,r+21 if picture else 25)
		if above:caption.y-=50.
		_label(g,page.names[i],caption,color,17 if lit or end else 15,g.song if real or end else g.sans,169)
		if end:
			var key=text("正片","FILM") if real else text("假设","WHAT IF")
			_label(g,key,p+Vector2(0,-r-16),GOLD if real else color,13,g.sans,90)
		if lit and t-i*.85<.63:
			var k=(t-i*.85)/.63
			g.draw_arc(p,(r if picture else 9.)+k*22.,0,TAU,50,Color(GOLD,1.-k),1.,true)


func _tab(g,b,x:float,y:float,width:float,title:String,cmd:String,lit:=false):
	var hot=b._refit(g,Rect2(x-width*.5,y-18,width,36),"atlas/"+cmd)
	_ink(b,g,title,Vector2(x,y),15,PEARL if hot or lit else MIST,g.sans,1,width-5)
	if hot or lit:
		g.edge(Vector2(x-23,y+17),Vector2(x+23,y+17),GOLD)
		g.rhombus(Vector2(x,y+17),3.,GOLD)

# Each alternative has a distinct first decision, including the two secondary
# forks. Choosing one directly avoids hunting for a barely visible silver dot.
func _routes(g,b,n:int):
	var page=make_page(n)
	g.draw_rect(Rect2(-5000,67,12000,NAV_BOTTOM-67),Color("0b1a29f5"))
	g.edge(Vector2(41,NAV_BOTTOM),Vector2(1559,NAV_BOTTOM),LINE)
	_tab(g,b,78,90,76,text("正片","Film"),"route/-1",branch<0)
	g.edge(Vector2(125,79),Vector2(125,101),LINE)
	_ink(b,g,text("↑ ↓  假设路线","↑ ↓  What if"),Vector2(195,90),15,JADE,g.sans,1,122)
	for r in PLAN.size():
		var x=350.+181.*r
		var box=Rect2(x-88.,72.,176.,36.)
		var hover=b._refit(g,box,"atlas/route/"+str(r))
		var selected=r==branch
		if hover or selected:
			g.draw_rect(box,Color(JADE,.11 if selected else .05))
		if selected:
			g.edge(box.position+Vector2(0,36),box.end,JADE)
		_ink(b,g,page.names[FIRST[r]],Vector2(x,90),16,JADE if selected else (PEARL if hover else MIST),g.sans,1,168)
	g.edge(Vector2(1351,79),Vector2(1351,101),LINE)
	_tab(g,b,1406,90,98,text("← 上一步","← Prev"),"previous")
	_tab(g,b,1509,90,98,text("下一步 →","Next →"),"next")

func _route_text(page: Dictionary) -> String:
	# Show the complete hypothetical detour, including any shared early fork
	# and stopping at the first return to the real film.
	var labels := PackedStringArray()
	for i in range(diverges_at-1,active_path.size()):
		var node=active_path[i]
		labels.append(page.names[node])
		if i>=diverges_at and node<8:break
	return "   →   ".join(labels)

func chrome(g,f,b,a):
	if a.minimal:return
	var n=current if a.mode==0 else b.rec.chapter
	g.draw_rect(Rect2(-5000,-4000,12000,4067),Color("071321"))
	g.edge(Vector2(41,66),Vector2(1559,66),LINE)
	g.crest(Vector2(62,33),16.)
	_ink(b,g,"CHAPTER   "+NUM[n],Vector2(102,19),13,GOLD,g.roman)
	_ink(b,g,Lang.text(f.data.chapters[n].title),Vector2(101,44),21,Color("fbebcb"),g.song,0,302.)
	for i in 8:
		var p=Vector2(479+i*48.,33)
		if i<7:g.edge(p+Vector2(14,0),p+Vector2(34,0),LINE)
		var cmd="atlas/chapter/"+str(i) if i<=a.unlocked else "atlas/locked"
		var hot=b._refit(g,Rect2(p-Vector2(20,18),Vector2(40,36)),cmd) and i<=a.unlocked
		if i==n or hot:
			_halo(g,p,25,Color("e4ba7133"))
			g.draw_arc(p,15,0,TAU,36,GOLD,1.,true)
		_ink(b,g,NUM[i],p,14,PEARL if hot or i==n else (MIST if i<=a.unlocked else Color("506070")),g.roman,1)
	_ink(b,g,text("1–8 换章","1–8 Chapter"),Vector2(941,33),14,MIST,g.sans,1,145)
	var modes=[text("全案 A","Archive A"),text("分支","Paths"),text("世界记录","World log"),text("关联溯源","Links")]
	for i in 4:
		var command=["all","story","world","trace"][i]
		_tab(g,b,1091+90*i,33,88,modes[i],command,(a.mode==0 and overview) if not i else (a.mode==i-1 and not (a.mode==0 and overview)))
	g.edge(Vector2(1425,20),Vector2(1425,46),LINE)
	var back=text("返回主菜单","Main menu") if a.gallery else text("继续放映  ›","Continue  ›")
	_tab(g,b,1494,33,119,back,"continue",false)
	if a.mode==0 and not overview and not a.automatic:
		_routes(g,b,n)
	g.draw_rect(Rect2(-5000,812,12000,5000),Color("071321"))
	g.edge(Vector2(41,812),Vector2(1559,812),LINE)
	if a.automatic:
		var end=Vector2(41+1518*clampf(a.timer/a.span(),0.,1.),812)
		g.edge(Vector2(41,812),end,GOLD,1.)
		g.rhombus(end,3.,GOLD)
	_tab(g,b,78,872,92,text("暂停","Pause") if a.automatic else text("自动","Auto"),"pause")
	_tab(g,b,166,872,80,text("重演","Replay"),"replay")
	_tab(g,b,247,872,75,text("复位","Fit"),"fit")
	if not a.gallery:
		_tab(g,b,359,872,138,text("章末展示 · 开","Recaps on") if a.enabled else text("章末展示 · 关","Recaps off"),"toggle")
	if a.mode==0 and not overview:
		var guide=text("金线为正片，银线为可能的分支。","Gold follows the film. Silver shows alternatives.")
		if a.automatic:
			guide=text("按空格暂停，查看六条假设路线。","Press Space to pause and explore six alternatives.")
		if branch>=0:
			var page=make_page(n)
			guide=text("分歧处的正片为「%s」。青色路线只是假设。","On film · %s. The teal route is hypothetical.")%page.names[diverges_at]
		_ink(b,g,guide,Vector2(729,872),15,JADE if branch>=0 else MIST,g.sans,1,578)
	elif not overview:
		_tab(g,b,611,872,135,text("← 上一项","← Previous"),"previous")
		_tab(g,b,792,872,135,text("下一项 →","Next →"),"next")
	var help=text("拖动平移   ·   滚轮缩放   ·   Tab 切页   ·   H 隐藏   ·   G 收起","Drag   /   Zoom   /   Tab Views   /   H Hide   /   G Close")
	if overview:help=text("方向键选章    ·    回车打开    ·    G 收起","Arrows Select   /   Enter Open   /   G Close")
	_ink(b,g,help,Vector2(1554,872),14,MIST,g.sans,2,523)
	var key=text("正片","Film")
	var message=""
	if a.mode==0:
		var page=make_page(n)
		var i=highlighted
		if i<0 and a.automatic and a.age<6.8:i=clampi(int(a.age/.85),0,7)
		if overview:
			key=text("全案","Archive")
			message=text("选择章节，查看其中的分歧。","Select a chapter to explore its branches.")
		elif i>=8:
			key=text("假设路线","What if")
			message=_route_text(page)
		elif i>=0:
			var cut=f.data.cuts[page.real[i][0]]
			message="%02d:%02d     "%[int(cut.start)/1800,(int(cut.start)/30)%60]+Lang.line(cut.id,cut.text)
		else:
			key=text("章节分支","Paths")
			message=text("金线是正片。点选银色节点，追踪另一种可能。","Gold follows the film. Select a silver node to trace a possibility.")
		var status=text("已展开 %d 章    /    %d 个节点","%d chapters    /    %d nodes")%[a.unlocked+1,(a.unlocked+1)*boxes.size()]
		if not overview and highlighted>=0:
			status=text("第 %d / %d 步","Step %d / %d")%[route().find(highlighted)+1,route().size()]
		_ink(b,g,status,Vector2(1554,837),14,MIST,g.sans,2,206)
	elif a.mode==1:
		key=text("原案记录","World log")
		message=b.rec.trace(f,a.selected) if a.selected>=0 and a.selected<b.rec.rows.size() else text("点击事件查看该时刻的状态变化。","Select a recorded event to inspect the change.")
	else:
		key=text("证词对照","Compare")
		message=b.rec.quote(f,a.selected,true) if a.selected>=0 and a.selected<6 else Threads.ECHOES[n][5+int(Lang.en)]
	if a.locked_hint>0.:
		key=text("尚未开放","Locked")
		message=text("仅可浏览已展开的章节。","Only available chapters can be viewed.")
	var accent=JADE if a.mode==0 and highlighted>=8 else GOLD
	_star(g,Vector2(49,837),6.,accent)
	_ink(b,g,key,Vector2(68,837),16,accent,g.song,0,120)
	_ink(b,g,message,Vector2(193,837),16,Color("eee9db"),g.sans,0,1147 if a.mode==0 else 1350)

func draw(g,f,b,a):
	if current<0:choose(b.rec.chapter)
	b.bounds.clear()
	sky(g)
	if overview:
		_gallery(g,f,b,a)
	else:
		g.draw_set_transform(b.origin+b.scale*(CENTER*(1.-a.zoom)+a.pan),0.,b.scale*Vector2.ONE*a.zoom)
		for n in range(a.unlocked+1):
			var off=Vector2((n-b.rec.chapter)*WIDTH,0)
			var start=(off.x-800)*a.zoom+a.pan.x+800
			if start>1610 or start+WIDTH*a.zoom < -10:continue
			paint_chapter(g,f,b,a,n,off)
	g.draw_set_transform(b.origin,0.,Vector2.ONE*b.scale)
	chrome(g,f,b,a)

func _gallery(g,f,b,a):
	var count=a.unlocked+1
	var cols=1 if count==1 else 2
	var rows=ceili(float(count)/cols)
	var slot=Vector2(1500./cols,675./rows)
	for n in count:
		var pos=Vector2(53+slot.x*(n%cols),107+slot.y*floori(float(n)/cols))
		var area=Rect2(pos,slot-Vector2(22,12))
		var hot=(not a.minimal and b._refit(g,area,"atlas/open/"+str(n))) or current==n
		g.draw_rect(area,Color("243543b5") if hot else Color("07192a80"))
		g.edge(area.position,Vector2(area.end.x,pos.y),GOLD if hot else LINE)
		var cap=pos+Vector2(20,26)
		_ink(b,g,NUM[n],cap,17,GOLD,g.roman)
		_ink(b,g,Lang.text(f.data.chapters[n].title),cap+Vector2(45,0),18,PEARL,g.song,0,310.)
		if current==n and not a.minimal:
			_ink(b,g,text("回车打开","Enter to open"),Vector2(area.end.x-24,cap.y),15,GOLD,g.sans,2)
		var tiles=layout(n)
		var center=pos+Vector2(65,(area.size.y+37)*.5)
		_photo(g,b.rec.photo(make_page(n).real[0][0]),center,39.,GOLD if hot else DUSK,true)
		var local=area.size-Vector2(146,57)
		var base=pos+Vector2(121,44)
		var factor=local/Vector2(1600,660)
		for e in edges:
			var left=base+(tiles[e[0]].get_center()-Vector2(0,107))*factor
			var right=base+(tiles[e[1]].get_center()-Vector2(0,107))*factor
			_curve(g,left,right,GOLD,1. if e[2]==-1 else 0.,true)
		for i in tiles.size():
			var p=base+(tiles[i].get_center()-Vector2(0,107))*factor
			g.rhombus(p,4 if i in FINISH else 3,GOLD if i<8 else MIST)

