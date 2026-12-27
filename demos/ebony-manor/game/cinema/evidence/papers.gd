extends RefCounted
## 同一份烫金版式在初版书封、手稿和晚宴纸品上呼应。
const Whale = preload("whale.gd")
const GOLD := "ffdb8e"
const INK := "442729"


static func border(w, root, width: float, length: float, h: float, r: float, mat: String):
	for signum in [-1., 1.]:
		w.block(root, mat, Vector3(0,h,signum*length), Vector3(width*2,r,r))
		w.block(root, mat, Vector3(signum*width,h,0), Vector3(r,r,length*2))
		for s in [-1., 1.]:
			var p := Vector3(s*width,h,signum*length)
			var size := .068 if length >= 1. else .036
			w.ring(root, mat, p, size, r*.55)
			w.block(root, mat, p, Vector3(size*.69,r,size*.69)).rotation.y = PI*.25


static func sleeve(w, root: Node3D, opened: bool):
	cover(w,root,opened)
	if opened:
		return
	var seal: Node3D = w.group(root, "Seal", Vector3(0,.07,.08))
	w.turn(seal,"wax",[Vector2(.255,-.021),Vector2(.337,-.02),Vector2(.369,-.006),
		Vector2(.362,.014),Vector2(.316,.052),Vector2(.284,.064),Vector2(.244,.035)],.052)
	w.ball(seal,"wax",Vector3(-.343,-.008,.146),Vector3(.118,.049,.129))
	w.ball(seal,"wax",Vector3(-.432,-.012,.212),Vector3(.056,.039,.061))
	w.disk(seal,"seal",Vector3(0,.048,0),.32,.073,.294)
	w.ring(seal,"wax",Vector3(0,.073,0),.304,.024)
	w.ring(seal,"wax",Vector3(0,.086,0),.26,.006)
	w.lettering(seal,"XIII",Vector3(0,.091,0),.215,GOLD,"roman")


static func cover(w, root: Node3D, opened := false):
	w.block(root, "wine", Vector3(0,.021,0), Vector3(3.25,.042,3.25))
	border(w,root,1.55,1.55,.044,.015,"brass")
	if opened:
		var hinge := Vector3(0,.04,-1.606)
		var flap: Node3D = w.group(root, "Open", hinge)
		flap.rotation.x = .25
		w.cut(flap,"red",[Vector2(-1.627,0),Vector2(1.627,0),Vector2(.24,-1.52),
			Vector2(-.24,-1.52)],0.,.02)
		_menu(w,root)
		return
	w.cut(root,"red",[Vector2(-1.625,-1.625),Vector2(1.625,-1.625),Vector2(1.625,-.94),
		Vector2(.235,.12),Vector2(-.235,.12),Vector2(-1.625,-.94)],.043,.028)
	for s in [-1.,1.]:
		w.line(root,"brass",Vector3(s*1.62,.071,-1.02),Vector3(0,.071,.17),.007)
		w.line(root,"patina",Vector3(s*1.62,.052,1.6),Vector3(0,.052,-.11),.009)


static func _menu(w, root: Node3D):
	var card: Node3D = w.group(root,"Dinner",Vector3(.025,.055,-.28))
	card.rotation.y = -.073
	w.block(card,"paper",Vector3.ZERO,Vector3(2.3,.024,2.82))
	border(w,card,1.041,1.306,.014,.009,"brass")
	border(w,card,.984,1.25,.014,.006,"patina")
	w.lettering(card,"Dinner Menu",Vector3(0,.022,-.562),.205,INK)

	for z in [-.364,.858]:
		for s in [-1.,1.]:
			w.block(card,"brass",Vector3(.393*s,.018,z),Vector3(.55,.007,.01))
		w.block(card,"brass",Vector3(0,.018,z),Vector3(.061,.006,.061)).rotation.y = PI*.25
	w.lettering(card,"EBONY MANOR",Vector3(0,.022,1.032),.102,INK)
	var whale: Node3D = w.group(card,"Whale",Vector3(0,.022,.192))
	whale.rotation.y = .045
	Whale.build(w,whale)
	w.cut(root,"wine",[Vector2(-1.625,1.615),Vector2(-1.625,.816),Vector2(-1.04,.929),
		Vector2(1.04,.929),Vector2(1.625,.816),Vector2(1.625,1.615)],.071,.022)


static func volume(w,root: Node3D,draft: bool):
	var paper_height := .0
	if draft:
		for i in 6:
			var leaf: Node3D = w.block(root,"paper" if i%2 else "folio",Vector3(0,.009+.018*i,0),
				Vector3(2.19,.018,2.91))
			leaf.rotation.y = 0. if i==5 else sin(i*2.9)*.071
		paper_height = .109
		border(w,root,.938,1.294,.11,.008,"patina")
		var pen: Node3D = w.group(root,"Pen",Vector3(1.081,.194,.218))
		pen.rotation.y = .222
		w.line(pen,"ebony",Vector3(0,0,-.773),Vector3(0,0,.491),.079)
		for z in [-.75,-.437,-.41,.419,.492]:
			w.line(pen,"gold",Vector3(0,0,z),Vector3(0,0,z+.022),.082)
		w.ball(pen,"ebony",Vector3(0,0,-.773),Vector3(.158,.158,.151))
		w.line(pen,"brass",Vector3(0,.079,-.728),Vector3(0,.088,-.461),.016)
		w.cut(pen,"gold",[Vector2(-.064,.49),Vector2(.064,.49),Vector2(.08,.604),
			Vector2(0,.797),Vector2(-.08,.604)],0.,.021)
		w.line(pen,"ink",Vector3(0,.021,.612),Vector3(0,.021,.788),.005)
		w.disk(pen,"ink",Vector3(0,.023,.612),.016,.007)
	else:
		w.block(root,"green",Vector3(0,.033,0),Vector3(2.22,.066,2.95))
		w.block(root,"folio",Vector3(0,.204,0),Vector3(2.13,.296,2.866))
		w.block(root,"green",Vector3(0,.379,0),Vector3(2.22,.068,2.95))
		w.line(root,"green",Vector3(-1.037,.211,-1.472),Vector3(-1.037,.211,1.472),.211)
		for z in [-1.26,-1.16,-.727,.727,1.16,1.26]:
			w.line(root,"brass",Vector3(-1.037,.211,z),Vector3(-1.037,.211,z+.029),.218)
		paper_height = .414
		border(w,root,.779,1.276,.415,.018,"gold")
		border(w,root,.717,1.217,.415,.007,"brass")
		for s in [-1.,1.]:
			for corner in [-1.,1.]:
				for i in 5:
					var p := Vector3(s*(.636-.055*i),.418,corner*(1.114-.032*i))
					w.ball(root,"brass",p,Vector3(.059,.009,.154)).rotation.y = s*corner*(.75-i*.263)
	var tint := INK if draft else GOLD
	w.lettering(root,"Winter Garden",Vector3(0,paper_height+.01,-.284),.237 if draft else .191,tint,"roman")
	w.lettering(root,"Vera" if draft else "Cole",Vector3(0,paper_height+.012,.479),.275 if draft else .223,tint,
		"script" if draft else "song")
	var edge := "patina" if draft else "gold"
	for side in [-1.,1.]:
		w.block(root,edge,Vector3(.289*side,paper_height+.004,.155),Vector3(.372,.007,.012))
	w.block(root,edge,Vector3(0,paper_height+.004,.155),Vector3(.071,.007,.071)).rotation.y = PI*.25
	if draft:
		w.lettering(root,"MANUSCRIPT",Vector3(0,paper_height+.012,-.878),.139,INK)
		w.line(root,"ink",Vector3(-.352,.119,.68),Vector3(.392,.119,.612),.005)
	else:
		for i in 6:
			var twig := Vector3.BACK.rotated(Vector3.UP,i*PI/3)
			var base := Vector3(0,.419,-.876)
			w.line(root,"gold",base,base+twig*.18,.008)
			for side in [-1.,1.]:
				w.line(root,"gold",base+twig*.088,base+twig*.088+twig.rotated(Vector3.UP,side*.82)*.069,.006)
