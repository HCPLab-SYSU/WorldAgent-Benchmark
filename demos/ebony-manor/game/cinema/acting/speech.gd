extends RefCounted
## 剧情和侦探篇共用。保留原来的眼部通道，给十位配角的头部加下颌、圆唇。
## 使用绑定空间中的唇线中点（毫米），不依赖头部与帽饰的顶点顺序。
const Host = preload("host.gd")
const FacePose = preload("res://actors/face/expression.gd")
# 按 PP、AA、E、O、CH 排列。横向为颌动，纵向为圆唇，负值稍展唇角。
const MOUTH := [
	Vector2(.08, .0), Vector2(.96, .04), Vector2(.54, -.29),
	Vector2(.71, .83), Vector2(.36, .35)
]
const LIPS := {
	"cook": Vector3(4., 1421., 130.), "doctor": Vector3(-6., 1621., 165.),
	"gardener": Vector3(2.5, 1555., 119.), "hunter": Vector3(-3., 1591., 136.),
	"maid": Vector3(3.5, 1475., 151.), "merchant": Vector3(-7., 1561., 154.),
	"nurse": Vector3(-4., 1483., 141.), "writer": Vector3(7., 1598., 146.),
	# 维克多在晚宴和书房回忆中有现场对白。原案的倒地模型没有口型。
	"host": Vector3(-8.5, 1639., 128.),
	"old_lady": Vector3(4., 1473., 58.)
}
var _part: MeshInstance3D
var _original: ArrayMesh
var _talking: ArrayMesh
var _face
var _start: int
var _seed: int
var _eyes := -1
var _cornea: ShaderMaterial
var _original_finish: Variant


func _init(actor: Node3D, id: String, face) -> void:
	_face = face
	_seed = id.hash() % 97
	for part: MeshInstance3D in actor.find_children("*", "MeshInstance3D", true, false):
		if not part.mesh:
			continue
		for surface in part.mesh.get_surface_count():
			var mat := part.mesh.surface_get_material(surface)
			if not mat:
				continue
			if mat.resource_name.ends_with("_head") or mat.resource_name == "Material_0.001":
				_part = part
				_original = part.mesh
				_start = _original.get_blend_shape_count()
				_build(surface, id)
				return
	push_error("未找到对白头部 " + id)


func _build(head: int, id: String) -> void:
	_talking = ArrayMesh.new()
	_talking.blend_shape_mode = _original.blend_shape_mode
	for i in _start:
		_talking.add_blend_shape(_original.get_blend_shape_name(i))
	_talking.add_blend_shape(&"cinema_jaw")
	_talking.add_blend_shape(&"cinema_round")
	if id == "host":
		_eyes = _talking.get_blend_shape_count()
		for name in Host.CHANNELS:
			_talking.add_blend_shape("cinema_" + name)
	# Godot 4.5.1 的无图形驱动无法读回 surface_get_blend_shape_arrays。
	# 复制 ArrayMesh 自身的序列化表面，只追加两个归一化姿态，原眼睑、眼球、
	# 法线切线、材质、UV 与蒙皮权重均保持原字节。先验证布局，防止升级时误写。
	var surfaces: Array = _original.get("_surfaces")
	for s in surfaces.size():
		var record: Dictionary = surfaces[s]
		var base: PackedByteArray = record.vertex_data
		var shapes: PackedByteArray = record.get("blend_shapes", PackedByteArray())
		var arrays := _original.surface_get_arrays(s)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var count := 12 * vertices.size()
		if _original.blend_shape_mode != Mesh.BLEND_SHAPE_MODE_NORMALIZED or (
			base.slice(0, count) != vertices.to_byte_array() or shapes.size() != _start * base.size()
		):
			push_error("非预期的面部顶点布局 " + id)
			_talking = null
			return
		if s == head:
			var jaw := vertices.duplicate()
			var lips := vertices.duplicate()
			_sculpt(arrays, jaw, lips, id)
			var normals := base.slice(count)
			shapes.append_array(jaw.to_byte_array())
			shapes.append_array(normals)
			shapes.append_array(lips.to_byte_array())
			shapes.append_array(normals)
			if _eyes >= 0:
				var extra := Host.poses(arrays, base)
				if extra.size() != base.size() * Host.CHANNELS.size():
					_talking = null
					return
				shapes.append_array(extra)
		else:
			for k in _talking.get_blend_shape_count() - _start:
				shapes.append_array(base)
		record.blend_shapes = shapes
	_talking.set("_surfaces", surfaces)


static func _sculpt(arrays: Array, hinge: PackedVector3Array, round_lip: PackedVector3Array, id: String) -> void:
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var texture: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
	var center: Vector3 = LIPS[id]
	var single := id == "old_lady"
	var welded := {}
	for i in vertices.size():
		var p := vertices[i] * 1000. - center
		if p.y > 18. or p.y < -84. or absf(p.x) > 65. or p.z < -74.:
			continue
		# 口腔与皮肤 UV 分岛处存在同一顶点的多份拷贝，位移必须相同。
		if welded.has(vertices[i]):
			var twin: int = welded[vertices[i]]
			hinge[i] = hinge[twin]
			round_lip[i] = round_lip[twin]
			continue
		welded[vertices[i]] = i
		var width := absf(p.x)
		var skin := smoothstep(-74., -21., p.z) * (1. - smoothstep(23., 65., width))
		var chin := smoothstep(-84., -47., p.y) * (1. - smoothstep(-26., 9., p.y))
		var seam := 1. - smoothstep(-2., 2., p.y)
		# 原头部的上下唇有重叠。以口腔 UV 接缝区分两侧，后方牙齿则按高度分配。
		if not single and absf(texture[i].x - .5) < .12 and absf(texture[i].y - .405) < .05:
			seam = smoothstep(.4036, .4057, texture[i].y)
		var lip := (1. - smoothstep(5., 18., absf(p.y))) * (1. - smoothstep(13., 39., width))
		var aperture := lerpf(chin, seam, lip)
		var hinge_weight := skin * aperture * (.007 if single else .013)
		hinge[i] += Vector3(0., -1., -.18 + .005 * p.y) * hinge_weight
		# 单层闭合的老妇人头部只做抿唇与颌动，避免撕开原本相连的网格。
		round_lip[i] += Vector3(-.00017 * p.x, .00055 * (1. - 2. * seam), .0037) * lip * smoothstep(-13., 1., p.z)


func _swap(to: ArrayMesh) -> void:
	var overrides: Array[Material] = []
	for s in _part.mesh.get_surface_count():
		overrides.append(_part.get_surface_override_material(s))
	_part.mesh = to
	for s in overrides.size():
		_part.set_surface_override_material(s, overrides[s])
	# 更换网格会清空实例权重，原表情驱动会跳过与上一帧数值相等的通道。
	_face._prev.fill(-5.)


func _soften(enabled: bool):
	# 只调整维克多这一实例。晚宴的灯正对右眼，扩散反光后仍保留角膜上的小亮点。
	if enabled and not _cornea:
		_cornea = _part.get_surface_override_material(0) as ShaderMaterial
		if _cornea:
			_original_finish = _cornea.get_shader_parameter(&"eye_surface")
			_cornea.set_shader_parameter(&"eye_surface", Vector2(.62, .072))
	elif not enabled and _cornea:
		_cornea.set_shader_parameter(&"eye_surface", _original_finish)
		_cornea = null


static func articulation(local: float, amplitude: float, seconds: float, seed: int, dead: bool) -> Vector2:
	if dead or local < 0. or amplitude <= 0.:
		return Vector2.ZERO
	var gain := minf(amplitude, 1.)
	var line := roundi((seconds - local) * 10.)
	var beat := FacePose.speech_beat(local, seed, line)
	var n := floori(beat)
	var first: Vector2 = MOUTH[FacePose.speech_slot(n, seed, line) - 6]
	var second: Vector2 = MOUTH[FacePose.speech_slot(n + 1, seed, line) - 6]
	# 圆唇比下颌略早就位。只预备唇形，不跨越包络的停顿。
	var jaw := lerpf(first.x, second.x, smoothstep(.024, .979, beat - n))
	var lips := lerpf(first.y, second.y, smoothstep(0., .76, beat - n))
	# 响亮元音不应因节拍表中的闭唇占位而消失。
	jaw = lerpf(jaw, maxf(.46, jaw), smoothstep(.28, .87, gain))
	return Vector2(jaw, lips) * gain


func sample(local: float, amplitude: float, seconds: float, eyes, dead: bool) -> void:
	if not _part or not _talking:
		return
	if _part.mesh != _talking:
		_swap(_talking)
	var mouth := articulation(local, amplitude, seconds, _seed, dead)
	_part.set_blend_shape_value(_start, mouth.x)
	_part.set_blend_shape_value(_start + 1, mouth.y)
	if _eyes >= 0:
		_soften(not dead)
		Host.pose(_part, _eyes, _face, eyes, seconds, dead)


func reset() -> void:
	_soften(false)
	if _part and _part.mesh == _talking:
		_swap(_original)
