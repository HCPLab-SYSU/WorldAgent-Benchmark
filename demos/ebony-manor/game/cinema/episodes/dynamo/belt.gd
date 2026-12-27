extends MultiMeshInstance3D
## 旧皮带的铜扣。沿 utility-engine.ts 中 transmission 的两段公切线和包角走带。
const LARGE := .976 * .92 + .011
const SMALL := .367
const SPAN := 1.956
const AXLE := Vector3(-15.45, 1.216, 21.218)
const SLOPE := asin((LARGE - SMALL) / SPAN)
const STRAIGHT := SPAN * cos(SLOPE)
const ARC := LARGE * (PI + 2. * SLOPE)
const RETURN := SMALL * (PI - 2. * SLOPE)
const LENGTH := ARC + RETURN + 2. * STRAIGHT
const SEAM := -.414 # 在最后一个静止镜头里停在轮缘外四十厘米处
const HIDE := Color("855436")
const COPPER := Color("b67749")
const BRASS := Color("deb674")


func _init() -> void:
	name = "BeltSplice"
	var metal := StandardMaterial3D.new()
	metal.vertex_color_use_as_albedo = true
	metal.roughness = .43
	metal.metallic = .48
	var box := BoxMesh.new()
	box.material = metal
	multimesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.use_colors = true
	multimesh.mesh = box
	multimesh.instance_count = 17
	for i in 17:
		multimesh.set_instance_color(i, HIDE if i < 6 else (COPPER if i < 13 else BRASS))


static func path(distance: float) -> Transform3D:
	var s := fposmod(distance, LENGTH)
	var a := PI * .5 - SLOPE
	var center := AXLE
	var radius := LARGE
	if s < ARC:
		a += s / LARGE
	elif s < ARC + STRAIGHT:
		a = -.5 * PI + SLOPE
		center += Vector3(cos(SLOPE), sin(SLOPE), 0.) * (s - ARC)
	elif s < LENGTH - STRAIGHT:
		a = -.5 * PI + SLOPE + (s - ARC - STRAIGHT) / SMALL
		center.x += SPAN
		radius = SMALL
	else:
		center += Vector3(cos(SLOPE), -sin(SLOPE), 0.) * (LENGTH - s)
	var normal := Vector3(cos(a), sin(a), 0.)
	return Transform3D(Basis(Vector3.BACK, a + PI * .5), center + radius * normal)


func drive(distance: float) -> void:
	# 皮带的接缝在小轮处也随包角贴合。每片的局部 X 为切向，-Y 为外法向。
	var s := SEAM + distance
	for i in 6:
		var patch := path(s + (float(i) - 2.5) * .019)
		_piece(i, patch, Vector3(0., -.001, 0.), Vector3(.0195, .027, .11))
	for i in 7:
		var clasp := path(s + .004 * (1. if i % 2 else -1.))
		_piece(i + 6, clasp, Vector3(0., -.015, (i - 3) * .015), Vector3(.048, .006, .01))
	for i in 4:
		var side := path(s + (.039 if i < 2 else -.039))
		_piece(i + 13, side, Vector3(0., -.003, .029 if i % 2 else -.029), Vector3(.011, .03, .011))


func _piece(i: int, base: Transform3D, offset: Vector3, size: Vector3) -> void:
	multimesh.set_instance_transform(i, base.translated_local(offset).scaled_local(size))
