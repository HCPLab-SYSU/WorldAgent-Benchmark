extends RefCounted
## 挂钟后找到的是十三号唱片套。灰桶里找到的是后来封进菜单剪纸的红封套。
const Papers = preload("res://cinema/evidence/papers.gd")
const CINDERS := 344
var numbered: Node3D
var recovered: Node3D


func build(w, root: Node3D):
	Papers.cover(w,root)
	numbered = w.group(root,"Clock")
	recovered = w.group(root,"Cinders")
	_split(w,numbered)
	remnant(w,recovered)
	_ashes(w,recovered)


func sample(index: int) -> bool:
	recovered.visible = index == CINDERS
	numbered.visible = not recovered.visible
	return recovered.visible


static func _split(w, root: Node3D):
	# 同一条断面贯穿溢蜡、压圈和印面。带编号的上半片随搭舌上移，下半片留在袋身。
	var crack := PackedVector2Array([
		Vector2(-.5,.074),Vector2(-.302,.038),Vector2(-.243,.084),Vector2(-.188,.057),
		Vector2(-.123,.126),Vector2(-.091,.101),Vector2(-.057,.114),Vector2(-.022,.084),
		Vector2(.056,.129),Vector2(.101,.112),Vector2(.113,.131),Vector2(.185,.096),
		Vector2(.204,.112),Vector2(.221,.071),Vector2(.266,.081),Vector2(.308,.026),
		Vector2(.5,.013)])
	var upper: Node3D = w.group(root,"Stamp",Vector3(-.046,.071,-.049))
	var lower: Node3D = w.group(root,"Shard",Vector3(.042,.042,.147))
	lower.rotation.y = -.114
	for piece in [upper,lower]:
		var clip := crack.duplicate()
		var edge := -.5 if piece == upper else .5
		clip.append(Vector2(.5,edge))
		clip.append(Vector2(-.5,edge))
		var base := .0
		for layer in [[.365,.031,"wax"],[.328,.028,"fracture"],[.309,.018,"wax"],
				[.283,.002,"seal"],[.263,.004,"wax"],[.255,.002,"seal"]]:
			var contour := PackedVector2Array()
			for j in 96:
				var a := TAU*j/96.
				var radius: float = layer[0]
				if base == 0.:
					radius += .026*sin(5.*a)+.013*cos(8.*a)+.011*sin(13.*a)
				contour.append(Vector2(sin(a),cos(a))*radius)
			for polygon in Geometry2D.intersect_polygons(contour,clip):
				w.cut(piece,layer[2],polygon,base,layer[1])
			base += layer[1]
	w.lettering(upper,"XIII",Vector3(0,.091,-.031),.211,Papers.GOLD,"roman")
	w.ball(lower,"wax",Vector3(-.337,.012,.126),Vector3(.113,.035,.091))
	w.ball(lower,"wax",Vector3(-.412,.007,.184),Vector3(.051,.022,.053))
	# 沿断面从纸面揭起的几片蜡。
	for p in [Vector2(-.168,.063),Vector2(.021,.091),Vector2(.155,.074)]:
		w.cut(root,"fracture",[p,p+Vector2(.052,-.014),p+Vector2(.029,.024)],.071,.012)


static func remnant(w, root: Node3D):
	# 07_034 的碎蜡只在边上剩了一点红。大厅宣读时仍是这块残蜡。
	var wax: Node3D = w.group(root,"Remnant",Vector3(0,.073,.08))
	w.cut(wax,"wax",[
		Vector2(-.354,.125),Vector2(-.379,.049),Vector2(-.346,-.048),Vector2(-.29,-.143),
		Vector2(-.256,-.127),Vector2(-.296,-.061),Vector2(-.291,-.017),
		Vector2(-.327,.045),Vector2(-.306,.083),Vector2(-.314,.132)
	],-.031,.045)
	w.ball(wax,"wax",Vector3(-.351,.006,.131),Vector3(.099,.034,.071))
	w.ball(wax,"wax",Vector3(-.432,.002,.212),Vector3(.056,.018,.061))
	w.ball(wax,"wax",Vector3(-.432,-.014,.212),Vector3(.049,.036,.053))


static func _ashes(w, root: Node3D):
	# 残蜡左沿露出压痕和脱色的纸纤维，纸灰聚在搭舌折缝两边。
	var dust: Node3D = w.group(root,"Ash")
	w.cut(dust,"seam",[Vector2(-.396,.119),Vector2(-.351,.071),Vector2(-.287,.064),
		Vector2(-.303,.093),Vector2(-.281,.091),Vector2(-.315,.124),Vector2(-.293,.161),
		Vector2(-.313,.151),Vector2(-.286,.217),Vector2(-.354,.198),Vector2(-.383,.235),
		Vector2(-.382,.211),Vector2(-.412,.225),Vector2(-.377,.16)],.042,.028)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7034
	for patch in [Vector2(-.46,.316),Vector2(-.6,-.287),Vector2(.45,.35)]:
		for i in 32:
			var p: Vector2 = patch+Vector2(rng.randfn(0.,.132),rng.randfn(0.,.052))
			var r := rng.randf_range(.006,.032) if i < 9 else rng.randf_range(.002,.009)
			var axis := Vector2.from_angle(rng.randf_range(-.65,.65))*r
			var side := axis.orthogonal()*rng.randf_range(.31,.72)
			var fold := .12-maxf(absf(p.x)-.235,0.)*1.06/1.39
			if absf(p.y-fold) < r*1.6:
				continue
			var h := .071 if p.y < fold else .042
			w.cut(dust,"ash" if i%3 else "soot",[p-axis,p+side,p+axis,p+axis*.38-side],h,r*.32)
