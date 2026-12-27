extends RefCounted
## 手掌沿拇指至小指方向竖起，拇指与食指分夹杯脚。各指沿近节、中节、末节分别放样。
var _wrist: Node3D
var _digits: Array[Node3D] = []


func build(w, root: Node3D):
	_wrist = w.group(root, "Victor")
	for key in ["skin","nail","crease","coat"]:
		var mat: StandardMaterial3D = w._mats.paper.duplicate()
		mat.albedo_color = Color({"skin":"bf826a","nail":"dfa38b","crease":"ad7058","coat":"352129"}[key])
		mat.roughness = .38 if key == "nail" else .73
		mat.normal_scale = .19 if key == "coat" else .062
		if key == "skin":
			mat.subsurf_scatter_enabled = true
			mat.subsurf_scatter_strength = .105
		w._mats[key] = mat
	# 截面依次为轴线 X、Y、Z、掌宽半径、厚度半径。
	_loft(w, _wrist, "skin", [
		[-1.68,-.057,.014,.303,.221],[-1.29,-.066,.012,.276,.196],
		[-1.13,-.072,.003,.318,.181],[-.916,-.093,-.013,.361,.187],
		[-.683,-.113,-.033,.38,.173],[-.552,-.101,-.048,.337,.142],
		[-.465,-.093,-.044,.242,.091],[-.437,-.084,-.036,.116,.036]])
	_loft(w, _wrist, "cotton", [[-2.05,-.06,0.,.373,.325],[-1.475,-.06,0.,.34,.297],
		[-1.417,-.06,0.,.338,.291],[-1.397,-.06,0.,.322,.277],[-1.413,-.06,0.,.284,.213]])
	_loft(w, _wrist, "coat", [[-4.,-.026,0.,.55,.475],[-2.51,-.045,0.,.45,.414],
		[-2.28,-.048,0.,.428,.391],[-2.15,-.05,0.,.451,.402],[-1.694,-.054,0.,.401,.367],
		[-1.66,-.054,0.,.386,.351],[-1.674,-.054,0.,.315,.285]])
	w.ball(_wrist,"gold",Vector3(-1.521,-.002,.289),Vector3(.147,.147,.056))
	w.ball(_wrist,"enamel",Vector3(-1.521,-.002,.305),Vector3(.111,.111,.041))
	for j in 3:
		w.ball(_wrist,"brass",Vector3(-1.826-j*.157,.031,.364+j*.008),Vector3(.114,.114,.042))
	# 关节处微鼓，指腹在接触杯脚处稍扁。
	for i in 4:
		var finger: Node3D = w.group(_wrist, ["Index","Middle","Ring","Little"][i],
			Vector3([-.61,-.586,-.617,-.692][i], .137-i*.171,-.086))
		var size: float = [1.,1.031,.967,.822][i]
		var curl: float = [.004,.041,.108,.187][i]
		finger.scale = Vector3(size, size, size)
		_loft(w, finger, "skin", [
			[-.074,0.,0.,.117,.109],[.067,0.,-.022,.108,.101],[.189,-.008,-.05,.089,.084],
			[.276,-.023,-.061,.092,.093],[.309,-.029,-.062,.096,.094],
			[.367,-.043,-.064,.084,.086],[.462,-.06,-.054+curl*.26,.077,.079],
			[.503,-.071,-.046+curl*.39,.082,.082],[.558,-.079,-.034+curl*.61,.073,.077],
			[.638,-.086,-.019+curl*.85,.077,.075],[.69,-.089,-.012+curl,.061,.059],
			[.72,-.09,-.009+curl,.034,.032],[.729,-.09,-.008+curl,.006,.006]])
		for j in 2:
			var crease := Vector3(.283+j*.028,-.031,-.062)
			_fold(w, finger, crease, .093)
		if i == 2:
			var band: Node3D = w.disk(finger, "brass",Vector3(.168,-.005,-.044),.098,.065)
			band.rotation.z = PI*.5
			for x in [.141,.196]:
				w.ring(finger,"gold",Vector3(x,-.005,-.044),.097,.005).rotation.z = PI*.5
		_digits.append(finger)
	var thumb: Node3D = w.group(_wrist,"Thumb",Vector3(-.968,.011,.088))
	_loft(w, thumb, "skin", [
		[-.119,-.024,-.022,.151,.086],[.097,-.045,.017,.223,.133],
		[.269,-.042,.068,.196,.135],[.384,-.008,.089,.15,.122],
		[.546,.019,.091,.115,.103],[.632,.026,.086,.108,.102],
		[.702,.029,.075,.115,.105],[.772,.027,.056,.098,.092],
		[.893,.018,.036,.108,.096],[.97,.012,.032,.092,.091],
		[1.012,.008,.031,.066,.068],[1.038,.006,.03,.013,.017]])
	var nail: Node3D = w.ball(thumb,"nail",Vector3(.913,.03,.124),Vector3(.158,.125,.022))
	nail.rotation.y = .136
	for j in 3:
		_fold(w, thumb, Vector3(.669+.027*j,.026,.081-.005*j),.104)
	_digits.append(thumb)


static func resting(w, wrist: Node3D):
	# 俯掌搁桌，尺骨侧微隆起，掌骨沿食指一侧展开。拇指从腕侧伸向杯口下方。
	_loft(w,wrist,"skin",[
		[-.173,.0,0.,.226,.274],[-.008,.002,0.,.219,.284],[.089,-.019,-.006,.201,.279],
		[.157,-.052,-.015,.214,.311],[.238,-.072,-.014,.208,.343],
		[.387,-.096,-.021,.203,.374],[.539,-.113,-.03,.181,.394],
		[.687,-.115,-.034,.167,.396],[.772,-.125,-.032,.145,.387],
		[.822,-.128,-.034,.101,.334],[.875,-.133,-.035,.041,.29]])
	_loft(w,wrist,"skin",[
		[.104,-.136,.15,.035,.044],[.164,-.135,.195,.116,.104],
		[.224,-.14,.228,.148,.135],[.342,-.158,.284,.147,.143],
		[.447,-.18,.344,.124,.128],[.57,-.207,.412,.102,.112],
		[.658,-.213,.445,.109,.111],[.732,-.226,.459,.097,.098],
		[.814,-.244,.452,.095,.1],[.901,-.255,.432,.088,.096],
		[.962,-.261,.411,.068,.081],[.997,-.261,.401,.037,.051],[1.011,-.261,.399,.01,.012]])
	var nail: Node3D = w.ball(wrist,"nail",Vector3(.894,-.192,.493),Vector3(.154,.023,.123))
	nail.rotation = Vector3(.788,.25,-.117)
	for i in 4:
		var finger: Node3D = w.group(wrist,"Finger",Vector3(.706,-.139,.245-.182*i))
		finger.rotation.y = -.095 + .064*i
		finger.scale = Vector3([1.,1.101,1.017,.816][i],1.,1.)
		_loft(w,finger,"skin",[
			[-.117,.0,.0,.099,.101],[.032,.0,.0,.113,.104],[.094,.006,.0,.129,.102],
			[.169,-.003,.0,.111,.095],[.318,-.065,.0,.093,.09],[.377,-.083,.0,.1,.093],
			[.47,-.121,.0,.084,.08],[.556,-.153,.0,.082,.081],[.643,-.158,.0,.078,.077],
			[.707,-.166,.0,.068,.068],[.744,-.162,.0,.033,.042],[.752,-.16,.0,.01,.01]])
		w.ball(finger,"nail",Vector3(.653,-.094,0.),Vector3(.131,.019,.112)).rotation.z = -.119


static func _fold(w, digit: Node3D, p: Vector3, r: float):
	for i in range(-3,3):
		var a := Vector3(.003*cos(i),0.,r).rotated(Vector3.RIGHT,.18*i)
		var b := Vector3(.003*cos(i+1),0.,r).rotated(Vector3.RIGHT,.18*(i+1))
		w.line(digit,"crease",p+a,p+b,.0019)


static func _loft(w, parent: Node3D, mat: String, sections: Array):
	const N := 24
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in sections.size():
		var a: Array = sections[i]
		var b: Array = sections[maxi(0,i-1)]
		var c: Array = sections[mini(sections.size()-1,i+1)]
		for j in N:
			var u := cos(j*TAU/N)
			var v := sin(j*TAU/N)
			var tangent := Vector3(c[0]-b[0], c[1]-b[1]+u*(c[3]-b[3]), c[2]-b[2]+v*(c[4]-b[4]))
			out.set_normal(Vector3(0.,-a[3]*v,a[4]*u).cross(tangent).normalized())
			out.add_vertex(Vector3(a[0],a[1]+a[3]*u,a[2]+a[4]*v))
			if i:
				var n := i*N+j
				var m := i*N+(j+1)%N
				for k in [n-N,n,m,m,m-N,n-N]:
					out.add_index(k)
	for end in 2:
		var start := end*(sections.size()-1)*N
		for j in range(1,N-1):
			out.add_index(start)
			out.add_index(start+j+end)
			out.add_index(start+j+1-end)
	w.mesh(parent, out.commit(), mat)


func sample(t: float, grip: Vector3, angle: float):
	var let_go := smoothstep(1.097,1.376,t)
	var startle := smoothstep(1.179,1.58,t)
	var withdraw := smoothstep(1.491,2.336,t)
	_wrist.position = grip + Vector3(-.271*startle-1.62*withdraw, .069*startle+.128*withdraw, .084*withdraw)
	_wrist.rotation.z = -.35*angle + .043*startle
	_wrist.rotation.x = -.119*startle
	for i in 4:
		_digits[i].rotation = Vector3(0., let_go*(.139-.065*i),let_go*(.091-.079*i))
	_digits[4].rotation = Vector3(0.,-.219*let_go,.054*let_go)
	_wrist.visible = t < 2.36
