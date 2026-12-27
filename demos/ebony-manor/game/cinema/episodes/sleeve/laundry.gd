extends RefCounted
const Linen = preload("linen.gd")
const STAIN := Vector3(-.304, .135, .033)
const REST := Vector3(.704, .014, .065)
const RADIUS := .157
const LAND := 72.


static func build(w, root: Node3D) -> Node3D:
	var cloth: Node3D = w.group(root, "WhiteShirt")
	w.block(cloth,"cotton",Vector3(-1.117,.032,.087),Vector3(2.976,.061,3.82))
	Linen.grid(w, cloth, "stained", Rect2(-2.62,-1.84,3.015,3.86), _height)
	# 沿衣襟走向单独包一层双线棉布，纽扣伏在扣眼的上缘。
	Linen.grid(w, cloth, "cotton", Rect2(-1.119,-1.65,.317,3.64), _placket, 21, 92)
	for x in [-1.101,-.822]:
		for i in 57:
			var z := -1.58 + .062 * i
			w.line(cloth,"salt",Vector3(x,_placket(x,z)+.001,z),
				Vector3(x,_placket(x,z+.04)+.001,z+.04),.0021)
	for z in [-1.061, -.139, .78, 1.697]:
		var p := Vector3(-.964, _placket(-.964,z), z)
		w.ball(cloth,"salt",p,Vector3(.021,.006,.184))
		Linen.button(w, cloth, p,false)
	# 立体领尖只在拉开画面后出现，远离红斑。
	for s in [-1.,1.]:
		w.cut(cloth,"cotton",[Vector2(-.956,-1.31),Vector2(-.956 + s*.604,-1.73),
			Vector2(-.956 + s*1.044,-1.459),Vector2(-.956 + s*.433,-.763)],.165,.031)
		w.line(cloth,"salt",Vector3(-.956+s*.015,.198,-1.304),Vector3(-.956+s*.433,.198,-.772),.0031)
	_iron(w, root)
	return _silver(w, root)


static func _height(x: float, z: float) -> float:
	var fold := .009 * cos(8.7*x+1.87*z) + .006 * sin(15.*x - 3.87*z)
	fold += .022 * exp(-absf(x + .671 - .21*z) * 27.) + .011 * exp(-absf(x - .187 + .04*z) * 38.)
	var edge := smoothstep(.29,.409,x)
	return .136 + fold - edge * .068


static func _placket(x: float, z: float) -> float:
	return _height(x,z) + .023 - .014 * smoothstep(.129,.16,absf(x+.96))


static func _iron(w, root: Node3D):
	var iron: Node3D = w.group(root,"Flatiron",Vector3(1.67,.003,-.097))
	iron.rotation.y = -.77
	var outline := PackedVector2Array()
	for i in 49:
		var a := -PI*.5 + PI*i/48.
		var s := sin(a)
		outline.append(Vector2(.51 * s, .924 - 1.33 * pow(absf(s),1.54)))
	outline.append_array(PackedVector2Array([Vector2(.48,-.577),Vector2(.396,-.628),
		Vector2(-.396,-.628),Vector2(-.48,-.577)]))
	for layer in [["steel",0.,.036,1.],["pewter",.036,.042,.984],
			["soot",.078,.305,.967],["pewter",.383,.021,.943],["soot",.404,.025,.889]]:
		var shell: Node3D = w.cut(iron,layer[0],outline,layer[1],layer[2])
		shell.scale = Vector3(layer[3],1.,layer[3])
	# 铸铁底座上嵌两只黄铜座，铆接乌木隔热握把。
	for side in [-1., 1.]:
		var hinge := Vector3(.0,.43,side*.394+.012)
		w.disk(iron,"patina",hinge,.129,.043)
		w.disk(iron,"brass",hinge+Vector3.UP*.035,.086,.035,.071)
		w.line(iron,"soot",hinge + Vector3.UP*.052,hinge+Vector3.UP*.449,.053)
		w.ring(iron,"brass",hinge+Vector3.UP*.144,.056,.012)
		w.ball(iron,"brass",hinge+Vector3.UP*.443,Vector3(.147,.147,.16))
		for s in [-1.,1.]:
			var pin := hinge + Vector3(s*.104,.026,0.)
			w.disk(iron,"steel",pin,.018,.009)
			w.line(iron,"ink",pin+Vector3(-.011,.005,0),pin+Vector3(.011,.005,0),.0018)
	var grip: Node3D = w.group(iron,"EbonyGrip",Vector3(0,.873,-.336))
	grip.rotation.x = PI*.5
	w.turn(grip,"ebony",[Vector2(0,0),Vector2(.092,.009),Vector2(.105,.059),Vector2(.092,.117),
		Vector2(.081,.214),Vector2(.086,.356),Vector2(.081,.502),Vector2(.091,.587),
		Vector2(.105,.64),Vector2(.089,.697),Vector2(0,.697)])
	for h in [.032,.053,.643,.664]:
		w.ring(grip,"brass",Vector3.UP*h,.102,.007)
	for i in 8:
		w.ring(grip,"soot",Vector3.UP*(.214+.037*i),.084,.003)


static func _silver(w, root: Node3D) -> Node3D:
	var coin: Node3D = w.group(root, "Silver")
	w.disk(coin,"pewter",Vector3.ZERO,RADIUS,.024)
	w.disk(coin,"silver",Vector3.UP*.012,RADIUS-.004,.004)
	w.ring(coin,"steel",Vector3.UP*.016,.148,.005)
	w.ring(coin,"pewter",Vector3.UP*.014,.118,.003)
	# 花饰无币值、年号和地名。
	for i in 48:
		var a := TAU * i / 48.
		var radial := Vector3.BACK.rotated(Vector3.UP,a)
		w.ball(coin,"silver",radial*.134 + Vector3.UP*.016,Vector3(.009,.006,.009))
		w.disk(coin,"steel",radial*RADIUS,.0021,.023)
	for i in 8:
		var a := i * PI*.25
		var along := Vector3.BACK.rotated(Vector3.UP,a)
		w.ball(coin,"pewter",along*.061+Vector3.UP*.015,Vector3(.036,.007,.082)).rotation.y = a
		w.ball(coin,"silver",along*.059+Vector3.UP*.018,Vector3(.024,.008,.074)).rotation.y = a+.082
	w.disk(coin,"steel",Vector3.UP*.018,.028,.007)
	w.ring(coin,"silver",Vector3.UP*.023,.022,.004)
	return coin


static func drop(coin: Node3D, frame: float):
	var t := frame - LAND
	coin.visible = t >= -6.
	var descent := clampf((t+6.)/6.,0.,1.)
	var bounce := 0.
	if t < 0.:
		bounce = 1.96 * (1. - descent * descent)
	elif t < 3.6:
		bounce = .0544 * t * (3.6 - t)
	elif t < 5.2:
		bounce = .0544 * (t - 3.6) * (5.2 - t)
	var turn := 1. - smoothstep(0., 19., t)
	var pitch := .415 * turn * cos(.938 * t)
	var slide := (1. - clampf(t / 13., 0., 1.)) ** 2
	coin.rotation = Vector3(pitch, .36 + .127 * minf(t,0.) - 1.91*slide, 0.)
	coin.position = REST + Vector3(.123 * (1.-descent) + .049 * slide,
		bounce + RADIUS * absf(sin(pitch)), -.483 * (1.-descent) - .128 * slide)
