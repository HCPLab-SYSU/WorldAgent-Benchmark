extends RefCounted
const Threads = preload("threads.gd")
const Lang = preload("res://locale/language.gd")
const Record = preload("record.gd")
const GOLD = Color("f3cb88")
const COOL = Color("78dcd6")
const PALE = Color("f8eed9")
const DIM = Color("a3babb")
var paths = preload("branches.gd").new()
var rec = Record.new()
var scale := 1.
var origin := Vector2.ZERO
var bounds := []

func tr2(zh:String,en:String) -> String:
	return en if Lang.en else zh

func _refit(g,rect:Rect2,id:String) -> bool:
	return g.register(Rect2(origin+rect.position*scale,rect.size*scale),id)

func _text(g,msg:String,at:Vector2,fs:int,tint:Color,font:Font,align:=0,maxw:=9999.):
	while fs>13 and font.get_string_size(msg,HORIZONTAL_ALIGNMENT_LEFT,-1,fs).x>maxw:
		fs-=1
	var p=Vector2(at.x,at.y+(font.get_ascent(fs)-font.get_descent(fs))*.5)
	if align:
		p.x-=minf(maxw,font.get_string_size(msg,HORIZONTAL_ALIGNMENT_LEFT,-1,fs).x)*(.5 if align==1 else 1.)
	g.draw_string(font,p.round(),msg,HORIZONTAL_ALIGNMENT_LEFT,maxw,fs,tint)

func draw(g,f,a):
	g.draw_rect(Rect2(0,0,g.w,g.h),Color("07141b"))
	scale=minf(g.w/1600.,g.h/900.)
	origin=(Vector2(g.w,g.h)-Vector2(1600,900)*scale)*.5
	g.draw_set_transform(origin,0.,Vector2.ONE*scale)
	if a.mode==0:
		paths.draw(g,f,self,a)
		g.draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)
		return
	paths.sky(g)
	var n=rec.chapter
	var zoom:float=a.zoom
	var pivot=Vector2(800.,420.)
	g.draw_set_transform(origin+scale*(pivot*(1.-zoom)+a.pan),0.,scale*Vector2.ONE*zoom)
	match a.mode:
		1: _world(g,f,a)
		2: _echo(g,f,a)
	g.draw_set_transform(origin,0.,Vector2.ONE*scale)
	paths.chrome(g,f,self,a)
	g.draw_set_transform(Vector2.ZERO,0.,Vector2.ONE)

func _wire(g,points:PackedVector2Array,progress:float,tint:Color):
	var length=0.
	for i in range(1,points.size()):
		length+=points[i].distance_to(points[i-1])
	var remaining=progress*length
	g.draw_polyline(points,Color("355056"),1.4,true)
	if progress<=0.: return
	for i in range(1,points.size()):
		var start=points[i-1]
		var end=points[i]
		var size=start.distance_to(end)
		var head=start.move_toward(end,remaining)
		g.edge(start,head,Color(tint,.11),7.)
		g.edge(start,head,tint,2.2)
		if remaining<size:
			g.draw_circle(head,10.,Color(tint,.22))
			g.draw_circle(head,4.,PALE)
			return
		remaining-=size
	var tip=points[-1]
	g.draw_colored_polygon(PackedVector2Array([tip,tip+Vector2(-9,-5),tip+Vector2(-9,5)]),tint)

func _world(g,f,a):
	bounds.clear()
	var en=int(Lang.en)
	var count=rec.rows.size()
	var elapsed=a.world_age
	var left=Vector2(57,232)
	var right=Vector2(1543,232)
	_text(g,tr2("原案时钟","Case time")+"    /    "+Record.date(rec.start),left+Vector2(0,-39),20,DIM,g.sans)
	_text(g,Record.date(rec.end),right-Vector2(0,39),20,DIM,g.sans,2)
	_wire(g,PackedVector2Array([left,right]),clampf(elapsed/4.,0.,1.),GOLD)
	var cells=maxi(1,count)
	var pitch=1476./cells
	if count==0:
		_text(g,tr2("这一段没有新的关键事件记录","No new key events in this interval"),Vector2(801,284),24,DIM,g.song,1)
	for i in count:
		var e=rec.rows[i]
		var x=62.+pitch*(i+.5)
		var p=Vector2(x,232)
		var progress = smoothstep(4.*(i+.1)/cells,4.*(i+.1)/cells+.25,elapsed)
		var col=GOLD if progress>0 else Color("617675")
		g.rhombus(p,6,col)
		var box=Rect2(x-minf(pitch-16,286.)*.5,211,minf(pitch-16,286.),114)
		bounds.append([box,i])
		var lit=a.selected==i or box.has_point(a.graph_cursor(g.cursor))
		if lit:
			paths._halo(g,p,58.,Color(GOLD,.34))
			g.draw_arc(p,15,0,TAU,48,GOLD,1.,true)
		_text(g,Record.TAGS[e.id][en],Vector2(x,274),22,col,g.song,1,box.size.x-12)
		_text(g,"#%d    ·    %s"%[e.seq,Record.date(e.time).right(5)],Vector2(x,303),17,DIM,g.roman,1,box.size.x-14)
	var s=rec.before
	var t=rec.after
	var names=[tr2("燃料余量","Fuel"),tr2("供电","Power"),tr2("天气","Weather")]
	for i in 3:
		var p=Vector2(61,349+i*95)
		var off=tr2("中断","Off")
		var on=tr2("正常","On")
		var snow=tr2("暴雪","Storm")
		var clear=tr2("放晴","Clear")
		var v=[str(s.fuel),on if s.powered else off,snow if s.storm else clear][i]
		var u=[str(t.fuel),on if t.powered else off,snow if t.storm else clear][i]
		var bright=COOL if u!=v else DIM
		g.edge(p+Vector2(18,77),p+Vector2(505,77),Color("b2c3d141"))
		_text(g,names[i],p+Vector2(21,38),20,PALE,g.sans)
		_text(g,v,p+Vector2(209,38),25,DIM,g.song,1)
		_wire(g,PackedVector2Array([p+Vector2(269,39),p+Vector2(364,39)]),smoothstep(.6+i*.5,1.7+i*.5,elapsed),bright)
		_text(g,u,p+Vector2(446,38),26,bright,g.song,1)
	g.edge(Vector2(584,355),Vector2(584,604),Color("b2c3d141"))
	var ids=rec.movements.keys()
	_text(g,tr2("人物行程","Recorded journeys"),Vector2(659,381),23,PALE,g.song)
	_text(g,tr2("选取已出场人物    /    横条为移动时段","Selected cast    /    Bars mark travel"),Vector2(1513,380),16,DIM,g.sans,2)
	var base=Vector2(843,412)
	var span=maxf(1.,rec.end-rec.start)
	for i in 7:
		g.edge(base+Vector2(110*i,-7),base+Vector2(110*i,169),Color("24404a"))
	if ids.is_empty():
		_text(g,tr2("尚无可展示的已完成路段","No completed journeys to display"),Vector2(1084,489),22,DIM,g.sans,1)
	for j in mini(4,ids.size()):
		var id=ids[j]
		var name=Lang.text(f.data.cast[id].name)
		var y=428.+44*j
		g.face(id,Vector2(671,y),15.)
		_text(g,name,Vector2(700,y),18,PALE,g.sans,0,132.)
		g.edge(Vector2(843,y),Vector2(1503,y),Color("395158"))
		var tip=smoothstep(1.3,5.2,elapsed)
		for leg in rec.movements[id]:
			var a0=clampf((leg[0]-rec.start)/span,0.,1.)
			var a1=minf(tip,(leg[1]-rec.start)/span)
			if a1<=a0: continue
			var x=843+a0*660
			g.draw_rect(Rect2(x,y-4,maxf(3,(a1-a0)*660),8),COOL)
			g.draw_circle(Vector2(x,y),4.,GOLD)
	_text(g,Record.date(rec.start).right(5),Vector2(843,595),16,DIM,g.roman,1)
	_text(g,Record.date(rec.start+0.5*span).right(5),Vector2(1173,595),16,DIM,g.roman,1)
	_text(g,Record.date(rec.end).right(5),Vector2(1503,595),16,DIM,g.roman,1)
	_text(g,tr2("事件按原始序号排列，同刻状态按整批结算。","Event order follows the recording. Simultaneous changes share one snapshot."),Vector2(60,646),17,DIM,g.sans)

func _echo(g,f,a):
	bounds.clear()
	var tie=Threads.ECHOES[rec.chapter]
	var en=int(Lang.en)
	for lane in 2:
		var y=299+lane*236
		var tint=GOLD if lane==0 else COOL
		g.rhombus(Vector2(70,y-101),4,tint)
		_text(g,tie[1+lane*2+en],Vector2(88,y-102),18,tint,g.sans)
		for step in 3:
			var i=lane*3+step
			var box=Rect2(61+step*363,y-77,287,171)
			var start=step*1.03+lane*.28
			var u=smoothstep(start,start+.55,a.world_age)
			if step:
				var v=Vector2(box.position.x,y)
				_wire(g,PackedVector2Array([v-Vector2(76,0),v]),smoothstep(start-.58,start+.04,a.world_age),tint)
			if u<=0.:continue
			var item=rec.comparison[i]
			var cut=f.data.cuts[item[0]]
			var label="%02d"%[int(cut.chapter)+1]
			var p=box.position
			bounds.append([box,i])
			var hot=a.selected==i or box.has_point(a.graph_cursor(g.cursor))
			g.draw_rect(Rect2(p+Vector2(7,7),Vector2(273,111)).grow(2.),tint if hot else Color("a38b64"),false,1.)
			var still=rec.photo(item[0])
			if still:
				g.draw_texture_rect_region(still,Rect2(p+Vector2(7,7),Vector2(273,111)),Rect2(0,26,480,195))
			g.draw_rect(Rect2(p+Vector2(7,7),Vector2(125,25)),Color("061017e5"))
			_text(g,"CH "+label+"    "+rec.stamp(cut.start/30.),p+Vector2(68,20),16,tint,g.roman,1)
			_text(g,item[1+en],p+Vector2(143,143),18,PALE,g.song,1,262)
			if u<1.:g.draw_rect(box,Color("081523",1.-u))
		var mid=418
		var s=1 if lane==0 else -1
		var path=PackedVector2Array([Vector2(1074,y),Vector2(1127,y),Vector2(1140,y+13*s),Vector2(1140,mid-s*14),Vector2(1154,mid),Vector2(1204,mid)])
		_wire(g,path,smoothstep(2.8,3.85,a.world_age),tint)
	if a.world_age<3.65:return
	var cx=1374
	paths._halo(g,Vector2(cx,412),220,Color("8566442b"))
	g.crest(Vector2(cx,336),25.)
	_text(g,tr2("对照结果","Reading the links"),Vector2(cx,398),24,GOLD,g.song,1)
	var msg=tie[5+en]
	var rows=[]
	var text=""
	for part in msg.split(" " if Lang.en else "",false):
		var next=text+(" " if Lang.en and text else "")+part
		if g.song.get_string_size(next,HORIZONTAL_ALIGNMENT_LEFT,-1,21).x>276:
			rows.append(text)
			text=part
		else:text=next
	rows.append(text)
	for i in rows.size():
		_text(g,rows[i],Vector2(cx,443+i*31),21,PALE,g.song,1,290)


