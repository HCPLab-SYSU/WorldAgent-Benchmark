extends RefCounted
## 信里只有这一句。01_014 只给出相对日期，落款处被信封盖住，不补写年月日或人名。
const MESSAGE := "Roy, come and hear the dead speak."


static func build(w, parent: Node3D) -> Node3D:
	var sheet: Node3D = w.group(parent,"Letter")
	_page(w,sheet)
	_ink(w,sheet)
	var cover: Node3D = w.group(sheet,"Envelope",Vector3(-.014,.019,.58))
	cover.rotation.y = .089
	# 深绿纸封翻过来垫在钥匙下面，保留封舌的厚度和折角的阴影。
	var paper: Material = w._mats.green.duplicate()
	paper.albedo_color = Color("28413d")
	paper.roughness = .81
	paper.normal_texture = w._mats.wine.normal_texture
	paper.normal_enabled = true
	paper.normal_scale = .21
	paper.uv1_triplanar = true
	paper.uv1_scale = Vector3.ONE * 2.
	w._mats["cover"] = paper
	w.block(cover,"cover",Vector3(0.,.004,0.),Vector3(2.28,.008,.845))
	w.cut(cover,"green",[Vector2(-1.14,.42),Vector2(-1.14,.277),Vector2(-.14,-.088),
		Vector2(.14,-.088),Vector2(1.14,.277),Vector2(1.14,.42)],.008,.002)
	w.cut(cover,"cover",[Vector2(-1.14,-.42),Vector2(1.14,-.42),Vector2(1.14,-.315),
		Vector2(.033,.062),Vector2(-.06,.059),Vector2(-1.14,-.315)],.01,.004)
	for signum in [-1., 1.]:
		w.line(cover,"patina",Vector3(signum*1.138,.014,-.336),Vector3(0,.014,.043),.0018)
		w.line(cover,"green",Vector3(signum*1.138,.014,-.354),Vector3(0,.014,.025),.0032)
	_broken_wax(w,cover)
	return cover


static func _height(x: float, z: float) -> float:
	var fold := .014 * exp(-absf(z + .327 + .008*x) * 36.)
	var trough := -.005 * exp(-absf(z - .087 - .005*x) * 44.)
	var curl := .026 * pow(absf(x) / 1.124, 7.) * smoothstep(.01,.71,-z)
	return .011 + fold + trough + curl + .0016 * sin(7. * x + 4.7 * z) + .0011 * cos(13. * z - 5. * x)


static func _page(w, parent: Node3D) -> void:
	# 每道折痕同时改变轮廓和法线。靠近信纸两侧的纤维边缘略有起伏。
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	const NX := 88
	const NZ := 180
	for row in NZ + 1:
		for column in NX + 1:
			var x := 1.124 * (2. * column / NX - 1.) + .0007 * sin(row * 3.2)
			var z := .741 * (2. * row / NZ - 1.) + .0004 * cos(column * 2.63)
			var h := _height(x,z)
			var left := _height(x-.001,z) - _height(x+.001,z)
			var front := _height(x,z-.001) - _height(x,z+.001)
			# A narrow pair of light and dark fibres follows the actual paper crease.
			var crease := z + .327 + .008 * x
			var fibre := .011 * sin(column * 57.12 + row * .42) + .009 * cos(row * 14.27)
			var tone := .96 + fibre - .095 * exp(-absf(crease-.012)*95.) + .039 * exp(-absf(crease+.01)*110.)
			out.set_color(Color(tone, tone, tone, 1.))
			out.set_normal(Vector3(left,.002,front).normalized())
			out.add_vertex(Vector3(x,h,z))
			if row and column:
				var n := row * (NX + 1) + column
				for i in [n-NX-2,n-NX-1,n,n,n-1,n-NX-2]:
					out.add_index(i)
	var cotton: Material = w._mats.paper.duplicate()
	cotton.albedo_color = Color("e2cba3")
	cotton.vertex_color_use_as_albedo = true
	cotton.normal_scale = .31
	cotton.uv1_scale = Vector3.ONE * 2.21
	cotton.roughness = .89
	cotton.cull_mode = BaseMaterial3D.CULL_DISABLED
	w._mats["cotton"] = cotton
	w.mesh(parent,out.commit(),"cotton").name = "Cotton"
	# 纸边的双线与正文分离，裁纸起翘时仍沿着纸面。
	for x in [-1.049,-1.033,1.033,1.049]:
		var start: float = -.327 - .008*x
		for i in range(-16, 32):
			var a: float = start + signf(i)*.00083*i*i
			var b: float = start + signf(i+1)*.00083*(i+1)*(i+1)
			w.line(parent,"patina",Vector3(x,_height(x,a)+.001,a),Vector3(x,_height(x,b)+.001,b),.00076)


static func _ink(w, parent: Node3D) -> void:
	var line: Node3D = w.group(parent, "Ink")
	# Shape complete words together to retain cursive joins across each line.
	var pen: Font = w._fonts["script"]
	var body := MESSAGE.trim_prefix("Roy, ")
	var width := pen.get_string_size(body,HORIZONTAL_ALIGNMENT_LEFT,-1,160).x
	var size := minf(.154,1.58 * 160. / maxf(width,1.))
	var greeting: Label3D = w.lettering(line,"Roy,",Vector3(-.749,.022,-.213),
		minf(.169, size * 1.14),"302021","script")
	greeting.rotation.y = .041
	var words: Label3D = w.lettering(line,body,Vector3(.079,.018,-.060),size,"251d22","script")
	words.rotation.y = .012
	for item: Label3D in [greeting, words]:
		item.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC


static func _broken_wax(w, parent: Node3D) -> void:
	var seal: Node3D = w.group(parent,"Wax",Vector3(0,.014,.014))
	# 裂开的两瓣沿同一条不规则边合拢，留一条能看见底纸的细缝。
	for side in [-1.,1.]:
		var half: Node3D = w.group(seal,"Piece",Vector3(side*.004,0,0))
		var edge := PackedVector2Array()
		for i in 41:
			var angle := i * PI / 40.
			var r := .116 + .006 * sin(angle*11.) + .005 * cos(angle*5.) + .004 * sin(angle*23.)
			edge.append(Vector2(side*r*sin(angle),r*cos(angle)))
		edge.append_array(PackedVector2Array([Vector2(.014,-.076),Vector2(.001,-.054),Vector2(.018,-.012),
			Vector2(-.01,.021),Vector2(-.008,.052),Vector2(.006,.083)]))
		w.cut(half,"wax",edge,.0,.019)
		for i in 22:
			var a := (i + .45) * PI / 23.
			var b := (i + 1.45) * PI / 23.
			for r in [.086,.097]:
				w.line(half,"wax",Vector3(side*r*sin(a),.018,r*cos(a)),Vector3(side*r*sin(b),.018,r*cos(b)),
					.004 if r < .09 else .008)
	for drop in [Vector3(.121,.006,.047),Vector3(.141,.004,.063),Vector3(-.084,.003,.096)]:
		w.ball(seal,"wax",drop,Vector3(.03,.014,.023) * (.5 if drop.x > .13 else 1.))
