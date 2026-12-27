extends Node3D
## 可倒伏的提带。铆钉、横梁和握住横梁的手在同一转轴下，跳播也不松手。
const GRIP := Vector3(-.287, .826, .181)
const HANDLE := Vector3(0., .53, 0.)
var _loop: Node3D
var _hand: Node3D


func build(w, cast):
	position = Vector3(.895, .453, 1.095)
	_loop = w.group(self, "Tab")
	for side in [-1., 1.]:
		var pin := Vector3(.64 * side, 0., 0.)
		w.disk(self, "hide", pin - Vector3.UP * .042, .108, .066)
		w.line(self, "brass", pin - Vector3.RIGHT * .105, pin + Vector3.RIGHT * .105, .048)
		w.block(_loop, "hide", pin + HANDLE * .5, Vector3(.134, HANDLE.y, .071))
		w.ball(_loop, "hide", pin + HANDLE, Vector3(.147, .151, .148))
		w.line(_loop, "gold", pin + HANDLE, pin + HANDLE + Vector3.RIGHT * side * .081, .041)
	# 横梁半径依握拳后最近的指腹定位，端头包进两侧皮带。
	w.line(_loop, "hide", HANDLE - Vector3.RIGHT * .64, HANDLE + Vector3.RIGHT * .64, .094).name = "Grip"
	_hand = w.group(_loop, "Martin", HANDLE)
	_hand.rotation.x = .36
	# 按握把中轴取现成的握拳裁片，去掉骨骼权重，换成管家的白棉手套。
	var source := cast.nodes.detective.find_child("RCuffGrip*", true, false) as MeshInstance3D
	var glove := ArrayMesh.new()
	for surface in source.mesh.get_surface_count():
		var arrays := source.mesh.surface_get_arrays(surface)
		arrays[Mesh.ARRAY_BONES] = null
		arrays[Mesh.ARRAY_WEIGHTS] = null
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		for i in vertices.size():
			vertices[i] = (vertices[i] - GRIP) * 10.
		arrays[Mesh.ARRAY_VERTEX] = vertices
		glove.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var linen: StandardMaterial3D = w._mats.paper.duplicate()
	linen.albedo_color = Color("eeeae4")
	w._mats["linen"] = linen
	var wool: StandardMaterial3D = w._mats.lining.duplicate()
	wool.albedo_color = Color("161829")
	w._mats["wool"] = wool
	var fist: MeshInstance3D = w.mesh(_hand, glove, "linen")
	fist.name = "Glove"
	fist.rotation.y = -PI * .5
	# 原裁片是侦探握箱的右手。沿握把中轴镜像拇指，接上大厅里伸来的左手。
	fist.scale.x = -1.
	var cuff: Node3D = w.group(_hand, "Cuff", Vector3(.207, .849, -.02))
	cuff.rotation.z = -.78
	w.disk(cuff, "linen", Vector3.UP * .031, .471, .418)
	w.disk(cuff, "wool", Vector3.UP * 1.85, .505, 3.37, .612)
	w.ring(cuff, "wool", Vector3.UP * .188, .498, .014)


func hold(raised: bool):
	_hand.visible = raised
	_loop.rotation.x = 0. if raised else -PI * .5
	# 放下时软皮压平，厚度收进箱口缝线以下，底面贴着绗缝。
	_loop.scale.z = 1. if raised else .50
