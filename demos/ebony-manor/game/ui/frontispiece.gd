extends RefCounted
## Hand-drawn brass furniture shared by the two title pages.
const BRIGHT = Color("ffdfa2")
const BONE = Color("f6edd6")
const GOLD = Color("d4ac6a")
const FINE = Color("bc985d99")
const STILL = Color("c4c8bc")
const SHADE = Color("030d18f9")

static func jewel(g, p: Vector2, r: float, tint: Color):
	g.rhombus(p, r, tint, false)
	g.rhombus(p, r*.53, tint)

static func _stroke(g,points:Array,color:Color,weight:=1.5):
	g.draw_polyline(PackedVector2Array(points),color,weight,true)

static func _ring(g,center:Vector2,r:float,color:Color,weight:=1.4):
	g.draw_arc(center,r,0,TAU,60,color,weight,true)

static func backdrop(g,interior:bool):
	var w = g.size.x
	var h = g.size.y
	var k = minf(w/1600.,h/900.)
	var start = Color("100e13ff") if interior else SHADE
	g.fade(Rect2(0,0,1040*k,h),start,Vector2(.18,0),Vector2.RIGHT,.44)
	g.fade(Rect2(0,0,w,h*.24),Color("03101bd4"),Vector2.ZERO,Vector2.DOWN,.30)
	g.fade(Rect2(0,h*.67,w,h*.33),Color("020912ef"),Vector2.DOWN,Vector2.ZERO,.27)
	if interior:
		g.fade(Rect2(0,0,980*k,h),Color("130c0ea6"),Vector2(.23,0),Vector2.RIGHT,.25)
	else:
		g.fade(Rect2(0,0,898*k,h),Color("031320c5"),Vector2(.21,0),Vector2.RIGHT,.22)
	g.fade(Rect2(w-120*k,0,120*k,h),Color("070f1785"),Vector2.RIGHT,Vector2.ZERO,.39)
	# Corners are inset, leaving the depth of the landscape visible.
	for i in [-1,1]:
		for j in [-1,1]:
			var a=Vector2(k*i,0)
			var b=Vector2(0,k*j)
			var p=Vector2(28*k if i==1 else w-28*k,28*k if j==1 else h-28*k)
			_stroke(g,[p+a*142,p+a*24,p+b*24,p+b*118],FINE,1.)
			_stroke(g,[p+a*60+b*6,p+a*33+b*6,p+a*6+b*33,p+a*6+b*60],FINE,1.)
			g.rhombus(p+(a+b)*5,3*k,GOLD)
			g.rhombus(p+(a+b)*12,4*k,GOLD,false)
			g.rhombus(p+a*146,2*k,GOLD)
			g.rhombus(p+b*122,2*k,GOLD)

static func crown(g,c:Vector2,clock:bool):
	# A fanlight and the two tapered roofs of the manor.
	var tint = BRIGHT
	for side in [-1,1]:
		var x = Vector2(side,0)
		var y = Vector2.DOWN
		g.edge(c+x*45.,c+x*178.,FINE)
		g.edge(c+x*66.+y*5.,c+x*125.+y*5.,FINE)
		jewel(g,c+x*53.,4.,GOLD)
		jewel(g,c+x*181.,3.,GOLD)
		g.rhombus(c+x*135.,2.6,GOLD)
		_stroke(g,[c+x*43.+y*15.,c+x*65.+y*15.,c+x*81.-y*1.],GOLD,1.)
		for h in range(3):
			var p = c+x*(85.+h*11.)
			_stroke(g,[p,p+x*6.-y*(9.-h*2.),p+x*11.],FINE,1.)
	if clock:
		_ring(g,c,33.,GOLD,1.2)
		_ring(g,c,28.,FINE,1.)
		for i in range(60):
			var v=Vector2.UP.rotated(TAU*i/60.)
			g.edge(c+v*26,c+v*(20. if i%5==0 else 24.),tint if i%5==0 else FINE,1.35)
		for v in [Vector2.UP,Vector2.LEFT]:
			var b = c+v*(18. if v==Vector2.UP else 15.)
			g.edge(c-v*4,b,tint,1.6)
			g.rhombus(b,2.,tint)
		jewel(g,c,3,tint)
		for v in [Vector2.LEFT,Vector2.RIGHT,Vector2.UP,Vector2.DOWN]:
			jewel(g,c+v*33.,3.,BRIGHT)
		return
	g.draw_arc(c+Vector2.DOWN*9,36,PI,TAU,48,FINE,1.,true)
	g.draw_arc(c+Vector2.DOWN*9,40,PI+.13,TAU-.13,48,GOLD,1.,true)
	for signum in [-1,1]:
		var a=Vector2(signum,0)
		var b=Vector2.DOWN
		_stroke(g,[c-b*21,c+a*15-b*5,c+a*12-b*5,c+a*12+b*16],tint)
		_stroke(g,[c+a*12+b*3,c+a*23-b*8,c+a*32+b*3,c+a*29+b*3,c+a*29+b*16],GOLD)
		for x in [18.,23.,27.]:
			g.edge(c+a*x+b*6.,c+a*x+b*13.,FINE)
		g.edge(c+a*34+b*16,c+b*16,tint)
		g.edge(c+a*29+b*21,c+a*9+b*21,FINE)
		g.edge(c+a*7+b*21,c+b*28,GOLD)
		g.edge(c+a*5+b*15,c+a*5+b*5,tint)
	g.draw_arc(c+Vector2.DOWN*5,5,PI,TAU,18,tint,1.4,true)
	jewel(g,c+Vector2.UP*10,3.4,tint)
	jewel(g,c+Vector2.UP*29,3.,GOLD)

static func masthead(g,c:Vector2,main:String,sub:String,clock:=false,english:=false):
	crown(g,c+Vector2.UP*90,clock)
	var font = g.roman if english else g.title_face
	var fs = 55 if english else 73
	g.word(main,c.x+1,c.y+3,fs,Color("261605"),font,1)
	g.word(main,c.x,c.y,fs,BONE,font,1,-1.,true)
	g.word(sub,c.x,c.y+59.,17,GOLD,g.roman if not english else g.sans,1)
	for signum in [-1,1]:
		g.edge(c+Vector2(signum*153,59),c+Vector2(signum*213,59),FINE,1.)
		g.rhombus(c+Vector2(signum*147,59),2.7,GOLD)

static func icon(g,id:String,p:Vector2,tint:Color):
	var a=Vector2.RIGHT
	var b=Vector2.DOWN
	match id:
		"gallery":
			var left = p - a*12.
			for side in [-1., 1.]:
				var right = p + a*11. + b*side*8.
				_stroke(g,[left, p - a*5., p + a*3. + b*side*8., right],tint,1.5)
				_ring(g,right,3.,tint,1.4)
			_ring(g,left,3.,tint,1.4)
		"detective","new":
			_ring(g,p-Vector2(3,3),8.8,tint,1.8)
			g.draw_arc(p-Vector2(3,3),5.6,PI,PI*1.48,12,tint,1.1,true)
			g.edge(p+Vector2(4,4),p+Vector2(12,12),tint,3.)
			g.edge(p+Vector2(8,12),p+Vector2(12,8),tint,1.2)
		"story","guide":
			for signum in [-1,1]:
				var x = a*signum
				_stroke(g,[p+b*9,p+x*6+b*6,p+x*13+b*6,p+x*13-b*9,p+x*6-b*9,p-b*6,p+b*9],tint)
				g.edge(p+x*4-b*3,p+x*10-b*5,tint,1.)
				g.edge(p+x*4+b,p+x*10-b,tint,1.)
		"cinema","resume","story_continue","continue":
			_ring(g,p,11.5,tint)
			if id in ["story_continue","continue","resume"]:
				g.edge(p,p-b*7,tint,1.6)
				g.edge(p,p+a*5+b*2,tint,1.6)
				g.draw_circle(p,1.9,tint)
			else:
				g.draw_colored_polygon(PackedVector2Array([p-Vector2(3.5,6),p+Vector2(6,0),p+Vector2(-3.5,6)]),tint)
		"observe":
			for q in [-1.,1.]:
				var points=[]
				for i in range(19):
					var u=i/18.
					points.append(p+Vector2(28.*u-14.,sin(PI*u)*q*8.))
				_stroke(g,points,tint)
			_ring(g,p,5.,tint,1.)
			g.draw_circle(p,2.2,tint)
		"wander","config":
			_ring(g,p,10.5,tint)
			for v in [a,-a,b,-b]:
				g.edge(p+v*8.,p+v*14.,tint,1.)
			if id=="wander":
				_stroke(g,[p+Vector2(6,-7),p+Vector2(2,2),p+Vector2(-6,7),p+Vector2(-2,-2),p+Vector2(6,-7)],tint)
			else:
				for v in [a+b,b-a,-a-b,a-b]:
					g.edge(p+v*4.8,p+v*8.6,tint,2.)
				_ring(g,p,3.8,tint)
		"salon","saves":
			if id=="salon":
				_ring(g,p+Vector2(-6,5),5.5,tint,1.8)
				g.edge(p-Vector2(2,-1),p+Vector2(11,-12),tint,2.)
				for i in [6,10]:
					g.edge(p+Vector2(i,-i-1),p+Vector2(i+3,-i+2),tint,1.8)
			else:
				_stroke(g,[p+Vector2(-12,-8),p+Vector2(-3,-8),p+Vector2(0,-5),p+Vector2(12,-5),p+Vector2(12,9),p+Vector2(-12,9),p+Vector2(-12,-8)],tint)
				g.edge(p-a*12-b,p+a*12-b,tint,1.)
				g.edge(p-a*3+b*4,p+a*3+b*4,tint,1.6)
		"back":
			_stroke(g,[p+Vector2(-2,-7),p-9*a,p+Vector2(-2,7)],tint,1.9)
			g.edge(p-a*9,p+a*12,tint,1.9)
		"quit":
			g.draw_arc(p,10.8,-1.15,PI*1.37,40,tint,1.7,true)
			g.edge(p-b*14,p-b,tint,1.8)
		_: jewel(g,p,5.8,tint)

static func band(g,r:Rect2,hot:bool,emphasis:=false):
	var c = r.get_center()
	var a = r.position.x
	var z = r.end.x
	var ink = Color("e2ba6c") if hot else Color("997c5299")
	if hot:
		g.fade(r,Color("ba813947"),Vector2(.16,0),Vector2.RIGHT,.51)
		for v in [-1.,1.]:
			var y = c.y+v*(r.size.y*.5-2)
			g.edge(Vector2(a,y),Vector2(z-22,y),Color("cca46385"))
			g.rhombus(Vector2(z-19,y),2.15,ink)
			g.edge(Vector2(a,y),Vector2(a+17,y-v*5),ink)
		g.edge(Vector2(a+2,r.position.y+9),Vector2(a+2,r.end.y-9),FINE,1.)
		jewel(g,Vector2(a+2,c.y),5.,BRIGHT)
		var p=Vector2(z-28,c.y)
		_stroke(g,[p-Vector2(8,7),p,p+Vector2(-8,7)],ink,1.65)
		g.edge(p-Vector2(29,0),p,ink,1.)
	elif emphasis:
		g.fade(r,Color("32626745"),Vector2(.12,0),Vector2.RIGHT,.42)
		g.edge(Vector2(a+2,r.position.y+8),Vector2(a+2,r.end.y-8),FINE,1.)

