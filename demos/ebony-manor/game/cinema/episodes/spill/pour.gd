extends RefCounted
## 以离开杯口的时刻取样。前缘有横向速度，碰桌后流出的余酒只落在杯口近旁。
var _jet: MeshInstance3D
var _ribbon := PackedVector3Array()
var _drops: Array[Node3D] = []
var _beads: Array[Node3D] = []


func build(w, root: Node3D):
	var splash: Node3D = w.group(root,"Burgundy")
	_jet = w.mesh(splash,ArrayMesh.new(),"claret")
	for i in 32:
		_drops.append(w.ball(splash,"claret",Vector3.ZERO,Vector3.ONE))
		_beads.append(w.ball(splash,"claret",Vector3.ZERO,Vector3.ONE))


func _point(lip: Callable, release: float, t: float) -> Vector3:
	var dt := t-release
	var p: Vector3 = lip.call(release)
	# 前沿以不同初速越过杯口，较慢的液滴稍晚打在袖口下方。余酒直落。
	var u := smoothstep(1.414,1.481,release)
	var flight := .112 + .055*u
	var drain := smoothstep(1.481,1.536,release)
	var vx := (1.878-p.x)/flight
	var vy := (.512-.107*u-p.y)/flight + 49.*flight
	p.x += dt*lerpf(vx,1.395,drain)
	p.y += dt*(lerpf(vy,-.68,drain) - 49.*dt)
	p.z += dt*.381*sin(79.*release)
	return p


func _sheet(t: float, lip: Callable):
	const N := 12
	var start := maxf(1.414,t-.183)
	var end := minf(1.747,t)
	_ribbon.clear()
	_jet.hide()
	if end <= start:
		return
	var widths := PackedFloat32Array()
	for i in 49:
		var born := lerpf(start,end,i/48.)
		var point := _point(lip,born,t)
		if point.x > 1.899 or point.y < 0.:
			continue
		var radius := .021+.042*smoothstep(1.414,1.46,born)-.057*smoothstep(1.515,1.746,born)
		_ribbon.append(point)
		widths.append(radius)
	if _ribbon.size()<2:
		return
	var out := SurfaceTool.new()
	out.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in _ribbon.size():
		var axis := _ribbon[maxi(0,i-1)].direction_to(_ribbon[mini(i+1,_ribbon.size()-1)])
		var side := axis.cross(Vector3.BACK).normalized()
		var across := side.cross(axis).normalized()
		for k in N:
			var phi := TAU*k/N
			var radial := side*cos(phi)+across*1.661*sin(phi)
			var v := _ribbon[i]+widths[i]*radial
			v.y = maxf(.003,v.y)
			out.set_normal(radial.normalized())
			out.add_vertex(v)
			if i:
				var a := i*N+k
				var b := i*N+(k+1)%N
				for n in [a-N,a,b,b,b-N,a-N]:
					out.add_index(n)
	_jet.mesh = out.commit()
	_jet.show()


func sample(t: float, lip: Callable):
	_sheet(t,lip)
	for i in _drops.size():
		var drop := _drops[i]
		var bead := _beads[i]
		var dt := t - (1.541 + .004*i)
		var phi := 2.4*i
		var velocity := Vector3(-1.24 + 2.*cos(phi),1.32 + 3.68*absf(sin(i*4.21)),5.17*sin(phi))
		var origin := Vector3(1.625,.042,.002+.004*i)
		var hit := (velocity.y+sqrt(velocity.y*velocity.y+196.*origin.y))/98.
		var size := .01 + .031*absf(sin(i*34.8))
		drop.visible = dt >= 0. and dt < hit
		bead.visible = dt >= hit and dt < hit+.45
		if drop.visible:
			drop.position = origin + velocity*dt - Vector3.UP*(49.*dt*dt)
			drop.quaternion = Quaternion(Vector3.UP,(velocity-Vector3.UP*(98.*dt)).normalized())
			drop.scale = Vector3(size,size*1.53,size)
		if bead.visible:
			bead.position = origin + velocity*hit
			bead.position.y = .002
			bead.scale = Vector3(size*1.42,.005,size*1.78)*(1.-smoothstep(hit+.08,hit+.45,dt))
