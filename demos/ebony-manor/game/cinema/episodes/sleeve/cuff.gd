extends RefCounted
const Linen = preload("linen.gd")
const Papers = preload("res://cinema/evidence/papers.gd")
const SIGNATURE := Vector3(.064,.019,.187)
const CORNER := Vector3(.39,.015,.596)


static func build(w, root: Node3D) -> Node3D:
	var sheet: Node3D = w.group(root, "HalfSheet")
	sheet.rotation.y = -.068
	var pulp: StandardMaterial3D = w._mats.paper.duplicate()
	pulp.albedo_color = Color("ebd5ac")
	pulp.roughness = .87
	pulp.normal_scale = .244
	w._mats["rag"] = pulp
	# 撕口在另一端，一直藏于袖内。只给末行做字，不构造正文、年份或其他签署信息。
	var paper := PackedVector2Array([Vector2(-.495,.624),Vector2(-.495,-.487)])
	for k in 54:
		var z := -.5 + .008*sin(2.4*k) + .014*cos(.72*k) + .008*sin(8.41*k)
		paper.append(Vector2(-.489+.018*k,z))
	paper.append_array(PackedVector2Array([Vector2(.477,-.485),Vector2(.477,.549),Vector2(.417,.624)]))
	w.cut(sheet,"rag",paper,.003,.012)
	var fold: Node3D = w.cut(sheet,"folio",[Vector2(.477,.549),Vector2(.417,.624),Vector2(.404,.538)],.015,.003)
	fold.name = "TurnedCorner"
	# 被夹过的纸面保留横折和折峰，两端纸边仍在桌面上。
	w.line(sheet,"folio",Vector3(-.493,.015,.422),Vector3(.474,.015,.409),.0019)
	w.line(sheet,"rag",Vector3(-.493,.016,.419),Vector3(.474,.016,.406),.0026)
	var ink: Node3D = w.group(sheet,"Signature",SIGNATURE)
	ink.rotation.y = .049
	var sign_name: Label3D = w.lettering(ink,"Vera",Vector3.ZERO,.225,Papers.INK,"script")
	sign_name.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	ink.hide()
	# 这里只是外套的一截袖口，深蓝细条纹与费恩的上衣相呼应。
	var sleeve: Node3D = w.group(root,"CoatSleeve")
	var lining: StandardMaterial3D = w._mats.lining.duplicate()
	lining.albedo_color = Color("1a1d33")
	lining.roughness = .54
	w._mats["satin"] = lining
	w.block(sleeve,"satin",Vector3(0.,.05,-1.614),Vector3(1.574,.064,3.177))
	Linen.grid(w, sleeve, "worsted", Rect2(-.809,-3.22,1.618,3.22), _height, 94, 108)
	# 袖口包边沿布面走，暗扣眼与珠光纽扣分别建模。
	for row in 2:
		var z := -.021 if row == 0 else -.046
		for i in 50:
			var x := -.799 + .032*i
			var end := x + (.032 if row == 0 else .019)
			var a := Vector3(x,_height(x,z),z)
			var b := Vector3(end,_height(end,z),z)
			w.line(sleeve,"thread",a,b,.0029 if row == 0 else .0018)
	for i in 3:
		var z := -.139 - i*.176
		var x := -.568 + .038*z
		var slot := Vector3(x+.062, _height(x,z)+.004,z)
		w.ball(sleeve,"jet",slot,Vector3(.235,.008,.021))
		var button: Node3D = Linen.button(w, sleeve,Vector3(x,_height(x,z)-.002,z),true)
		button.rotation.y = .52 + i*.92
		button.rotation.x = -.034 + .053*i
	for i in 24:
		var z := -.014 - .055*i
		var x := -.71 + .028*z
		w.line(sleeve,"thread",Vector3(x,_height(x,z),z),Vector3(x-.001,_height(x-.001,z-.055),z-.055),.003)
	return sleeve


static func _height(x: float, z: float) -> float:
	var cloth := .171 + .019 * sin(10.4*x + 1.57*z) + .012 * sin(22.41*x - 4.14*z)
	var creased := .032*exp(-absf(x + .309 - .07*z)*19.) + .026 * exp(-absf(x - .483 + .16*z)*21.)
	var shaped := cloth + creased + .024 * sin(3.4*z) + .012 * exp(-absf(x+.71-.028*z)*92.)
	var turned := lerpf(shaped, .075, smoothstep(.701,.818,absf(x)))
	var close := .059 + .013 * sin(7.15*x) + .008 * cos(13.4*x)
	return lerpf(turned, close, smoothstep(-.054,.001,z))
