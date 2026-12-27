extends RefCounted
const CupTest = preload("res://cinema/evidence/cup_test.gd")
const Papers = preload("res://cinema/evidence/papers.gd")
const Seals = preload("res://cinema/evidence/seals.gd")
const NEEDLE := Vector3(.94,.32,.93)
const PIVOT := Vector3(1.56,.826,-1.27)
var cups := CupTest.new()
var seals := Seals.new()
var platter: Node3D
var arm: Node3D
var scratch: Node3D


func build(w, root: Node3D, id: String):
	match id:
		"disc": _gramophone(w,root)
		"tea": _service(w,root)
		"case": _case(w,root)
		"weight": _weight(w,root)
		"menu": Papers.sleeve(w,root,true)
		"packet": seals.build(w,root)
		"draft", "book": Papers.volume(w,root,id=="draft")


func spin(id: String, phase: float, t: float):
	scratch.visible = id == "scratch"
	if scratch.visible:
		# 升格：接触一刻放在镜头的 53%，钢针沿支点短暂抬起后弹回。
		var beat := phase-.53
		var speed := .69*beat+5.5*beat*beat*beat
		platter.rotation.y = atan2(NEEDLE.x,NEEDLE.z)-speed
		var hop := clampf(beat/.136,0.,1.)
		var jump := sin(hop*PI)
		var echo := sin(PI*clampf((beat-.136)/.064,0.,1.))*.2
		arm.rotation.x = -.016*(jump+echo)
		arm.rotation.y = .012*smoothstep(0.,.136,beat)
	else:
		platter.rotation.y = -fposmod(t*TAU*78./60.,TAU)
		arm.rotation = Vector3(0,-.072*phase,0)


func _record(w, parent: Node3D) -> Node3D:
	var record: Node3D = w.group(parent,"Shellac")
	w.disk(record,"shellac",Vector3(0,-.025,0),1.5,.05)
	w.ring(record,"ebony",Vector3(0,-.016,0),1.49,.012)
	for r in [.427,.451,.67,.945,1.118,1.452]:
		w.ring(record,"ebony",Vector3.ZERO,r,.002)
	w.disk(record,"label",Vector3(0,.002,0),.42,.004)
	for r in [.375,.393]:
		w.ring(record,"gold",Vector3(0,.004,0),r,.004)
	w.lettering(record,"XIII",Vector3(0,.012,-.205),.18,"ffdb89","roman")
	w.lettering(record,"78",Vector3(0,.012,.208),.112,"ffdb89","roman")
	w.ring(record,"brass",Vector3(0,.005,0),.095,.006)
	return record


func _gramophone(w, root: Node3D):
	w.block(root,"walnut",Vector3(0,.059,0),Vector3(3.94,.118,3.78))
	Papers.border(w,root,1.841,1.765,.121,.022,"brass")
	w.disk(root,"ebony",Vector3(0,.16,0),1.547,.084)
	w.disk(root,"wine",Vector3(0,.235,0),1.514,.068)
	w.ring(root,"gold",Vector3(0,.189,0),1.535,.022)
	w.ring(root,"brass",Vector3(0,.15,0),1.54,.01)
	w.ring(root,"patina",Vector3(0,.118,0),1.609,.022)
	platter = _record(w,root)
	platter.position.y = NEEDLE.y
	scratch = w.group(platter,"Scratch")
	w.cut(scratch,"ebony",[Vector2(-.043,1.164),Vector2(-.009,1.27),Vector2(-.006,1.316),
		Vector2(.005,1.364),Vector2(.014,1.397),Vector2(.02,1.455),Vector2(.022,1.393),
		Vector2(.013,1.35),Vector2(.005,1.315),Vector2(.003,1.272)],.0003,.0006)
	w.cut(scratch,"nick",[Vector2(-.04,1.17),Vector2(-.009,1.271),Vector2(-.006,1.316),
		Vector2(.005,1.364),Vector2(.013,1.393),Vector2(.009,1.355),Vector2(-.001,1.313),
		Vector2(-.002,1.27)],.001,.00035)
	w.disk(root,"steel",Vector3(0,.365,0),.032,.131)
	w.ball(root,"steel",Vector3(0,.43,0),Vector3(.064,.045,.064))
	w.disk(root,"brass",Vector3(0,.337,0),.069,.026,.052)
	for part in [[.15,.037,.27],[.19,.062,.228],[.49,.582,.132],[.77,.096,.179],[.851,.112,.124]]:
		w.disk(root,"brass",Vector3(PIVOT.x,part[0],PIVOT.z),part[2],part[1])
	arm = w.group(root,"Pivot",PIVOT)
	var head := NEEDLE-PIVOT + Vector3(.147,.429,-.02)
	var elbow := Vector3(0,0,head.z-.32)
	w.line(arm,"brass",Vector3.ZERO,elbow,.122)
	for z in [.22,.265,.76,1.592,1.64]:
		w.line(arm,"gold",Vector3(0,0,z),Vector3(0,0,z+.04),.141)
	w.ball(arm,"gold",elbow,Vector3.ONE*.272)
	w.line(arm,"brass",elbow,head-Vector3.BACK*.128,.114)
	# 拾音头的同心压圈、螺钉、弹片和钢针独立于旋转唱盘。
	var drum: Node3D = w.group(arm,"Soundbox",head)
	for part in [[-.106,.13,.242,"brass"],[-.023,.076,.256,"gold"],[.017,.026,.219,"ebony"],[.032,.016,.176,"steel"]]:
		w.disk(drum,part[3],Vector3(0,0,part[0]),part[2],part[1]).rotation.x = PI*.5
	for r in [.108,.19,.24]:
		w.ring(drum,"brass",Vector3(0,0,.036),r,.011).rotation.x = PI*.5
	for i in 8:
		var a := TAU*i/8.
		var p := Vector3(cos(a)*.206,sin(a)*.206,.036)
		w.ball(drum,"gold",p,Vector3(.031,.031,.016))
		w.line(drum,"patina",p+Vector3(-.011,0,.008),p+Vector3(.011,0,.008),.002)
	w.line(drum,"brass",Vector3(0,0,.051),Vector3(-.09,-.288,.051),.03)
	w.ball(drum,"gold",Vector3(0,0,.051),Vector3.ONE*.084)
	var mount := NEEDLE-PIVOT+Vector3(.059,.147,.018)
	w.line(arm,"ebony",mount,head+Vector3(-.075,-.17,.058),.049)
	w.line(arm,"gold",mount+Vector3(0,0,.041),mount+Vector3(0,0,.085),.027)
	var tip := NEEDLE-PIVOT
	var shoulder := tip.lerp(mount,.36)
	w.line(arm,"steel",shoulder,mount,.01)
	var point: Node3D = w.disk(arm,"steel",(tip+shoulder)*.5,.0007,tip.distance_to(shoulder),.01)
	point.name = "Stylus"
	point.quaternion = Quaternion(Vector3.UP,tip.direction_to(shoulder))
	w.line(arm,"patina",mount+Vector3(-.019,-.008,.085),mount+Vector3(.019,.008,.085),.002)


func _service(w, root: Node3D):
	var tray: Node3D = w.group(root,"Salver")
	tray.scale.z = .597
	w.turn(tray,"steel",[Vector2(0,0),Vector2(1.78,0),Vector2(1.94,.075),Vector2(2.01,.196),
		Vector2(1.981,.204),Vector2(1.881,.12),Vector2(1.724,.046),Vector2(0,.046)])
	w.ring(tray,"gold",Vector3(0,.202,0),1.99,.026)
	w.ring(tray,"brass",Vector3(0,.054,0),1.749,.012)
	for side in [-1.,1.]:
		var cup: Node3D = w.group(root,"Porcelain",Vector3(side*.759,.049,side*.121))
		cup.rotation.y = -.18
		w.turn(cup,"ivory",[Vector2(0,0),Vector2(.372,.002),Vector2(.567,.075),Vector2(.674,.134),
			Vector2(.671,.149),Vector2(.567,.112),Vector2(.36,.063),Vector2(0,.054)])
		w.ring(cup,"brass",Vector3(0,.142,0),.668,.009)
		w.ring(cup,"enamel",Vector3(0,.117,0),.571,.008)
		var body: MeshInstance3D = w.turn(cup,"ivory",[Vector2(0,.062),Vector2(.23,.064),Vector2(.211,.126),
			Vector2(.353,.219),Vector2(.422,.319),Vector2(.469,.53),Vector2(.47,.668),
			Vector2(.49,.726),Vector2(.465,.729),Vector2(.44,.655),Vector2(.428,.53),
			Vector2(.39,.324),Vector2(.269,.207),Vector2(0,.153)])
		w.ring(cup,"gold" if side > 0 else "enamel",Vector3(0,.724,0),.479,.015)
		var foot: MeshInstance3D = w.ring(cup,"brass",Vector3(0,.089,0),.224,.011)
		var tea: MeshInstance3D = w.turn(cup,"tea",[Vector2(.441,.584),Vector2(.439,.613),Vector2(.433,.607),
			Vector2(.427,.604),Vector2(.419,.602),Vector2(0,.602)])
		for y in [.493,.54,.641]:
			w.ring(cup,"enamel",Vector3(0,y,0),.466 if y < .5 else .47,.009)
		for i in 24:
			var a := i*TAU/24.
			var p := Vector3.BACK.rotated(Vector3.UP,a)*.469 + Vector3.UP*.589
			w.ball(cup,"brass",p,Vector3(.044,.063,.021)).rotation = Vector3(0,a,.603)
		var handle: Node3D = w.group(cup,"Handle")
		handle.rotation.y = PI if side < 0 else 0.
		_handle(w,handle,"ivory",.036,0.)
		_handle(w,handle,"gold",.006,.035)
		cups.mount(w,root,cup,body,foot,tea)


func _weight(w, root: Node3D):
	w.disk(root,"enamel",Vector3(0,.022,0),.532,.044)
	w.turn(root,"brass",[Vector2(0,.04),Vector2(.535,.04),Vector2(.593,.065),
		Vector2(.614,.099),Vector2(.614,.139),Vector2(.586,.175),Vector2(.576,.205),
		Vector2(.576,.463),Vector2(.58,.49),Vector2(.594,.52),Vector2(.58,.553),
		Vector2(.542,.587),Vector2(.471,.604),Vector2(0,.604)])
	for y in [.181,.202,.46,.483]:
		w.ring(root,"patina",Vector3(0,y,0),.579,.007)
	w.ring(root,"gold",Vector3(0,.122,0),.612,.006)
	w.ring(root,"gold",Vector3(0,.529,0),.589,.008)
	w.ring(root,"brass",Vector3(0,.604,0),.463,.005)


func _case(w, root: Node3D):
	w.block(root,"hide",Vector3(0,.105,0),Vector3(4.56,.208,3.58))
	w.block(root,"lining",Vector3(0,.218,0),Vector3(4.273,.03,3.37))
	var record := _record(w,root)
	record.position = Vector3(-.304,.284,.007)
	record.rotation.y = -.196
	var pocket: Node3D = w.group(root,"Lining")
	w.block(pocket,"lining",Vector3(0,.315,.508),Vector3(4.256,.051,2.335))
	for x in range(-10,11):
		w.ball(pocket,"lining",Vector3(x*.201,.336,.55),Vector3(.274,.068,2.243))
	w.block(pocket,"hide",Vector3(0,.373,-.647),Vector3(4.26,.082,.158))
	w.line(pocket,"seam",Vector3(-2.128,.413,-.72),Vector3(2.128,.413,-.72),.021)
	for i in range(-23,24):
		w.block(pocket,"folio",Vector3(i*.088,.419,-.617),Vector3(.054,.007,.011))
	for side in [-1.,1.]:
		w.block(root,"hide",Vector3(side*2.19,.326,0),Vector3(.187,.45,3.57))
		w.block(root,"hide",Vector3(0,.326,side*1.72),Vector3(4.549,.45,.176))
		w.line(root,"seam",Vector3(-2.26,.541,side*1.638),Vector3(2.26,.541,side*1.638),.028)
		w.block(root,"brass",Vector3(side*1.415,.562,-1.725),Vector3(.385,.038,.226))
		w.line(root,"gold",Vector3(side*1.415-.21,.592,-1.826),Vector3(side*1.415+.21,.592,-1.826),.051)
		for step in [-1.,1.]:
			w.disk(root,"patina",Vector3(side*1.415+step*.125,.585,-1.681),.026,.014)
	# 打开的棕色皮盖与内侧缝线。
	var lid: Node3D = w.group(root,"Lid",Vector3(0,.547,-1.85))
	lid.rotation.x = 1.03
	w.block(lid,"hide",Vector3(0,-.077,-1.769),Vector3(4.56,.154,3.55))
	w.block(lid,"lining",Vector3(0,.013,-1.769),Vector3(4.21,.026,3.24))
	w.block(lid,"seam",Vector3(0,.031,-.218),Vector3(4.32,.012,.019))


func _handle(w, parent: Node3D, mat: String, radius: float, offset: float):
	# 只扫掠杯外的一段弧线，首尾都收进釉层，避免把手贯穿内壁。
	const A := Vector3(.457,.608,0)
	const B := Vector3(.856,.754,0)
	const C := Vector3(.783,.182,0)
	const D := Vector3(.401,.296,0)
	const RINGS := 40
	const SIDES := 14
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in range(RINGS+1):
		var t := float(i)/RINGS
		var p := A.bezier_interpolate(B,C,D,t)
		var tangent := A.bezier_derivative(B,C,D,t).normalized()
		var rim := Vector3.BACK.cross(tangent)
		for j in SIDES:
			var n := Vector3.BACK.rotated(tangent,TAU*j/SIDES)
			out.set_normal(n)
			out.add_vertex(p + n*radius + rim*offset)
			if i > 0:
				var a := i*SIDES+j
				var b := i*SIDES+(j+1)%SIDES
				for v in [a-SIDES,a,b,b,b-SIDES,a-SIDES]:
					out.add_index(v)
	w.mesh(parent,out.commit(),mat)
