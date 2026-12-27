extends MeshInstance3D
## 前臂与束腰原本连成一片。沿右肩到袖箍另裁活动袖筒，原袖收回腰侧。
const Wardrobe = preload("res://actors/wardrobe.gd")
# 自肩缝至天鹅绒袖箍内口。各截面依次为中心、半径（毫米）与肘部权重。
const RINGS := [
	[-145, 1458, -23, 27, .0], [-166, 1456, -22, 49, .0],
	[-179, 1440, -21, 56, .0], [-186, 1421, -20, 58, .0],
	[-196, 1387, -20, 55, .0], [-207, 1343, -19, 52, .0],
	[-220, 1301, -20, 49, .0], [-234, 1253, -19, 48, .04],
	[-242, 1225, -16, 47, .16], [-246, 1205, -10, 48, .31],
	[-246, 1192, -2, 48, .49], [-243, 1182, 7, 48, .67],
	[-230, 1177, 21, 45, .84], [-209, 1174, 42, 44, .96],
	[-185, 1171, 67, 42, 1.], [-162, 1169, 91, 40, 1.],
	[-142, 1168, 111, 37, 1.], [-116, 1166, 135, 32, 1.],
	[-102, 1164, 150, 26, 1.], [-90, 1159, 161, 19, 1.]
]
const N := 28


static func gather(p: Vector3) -> Vector3:
	var weight := smoothstep(1.086, 1.165, p.y) * (1. - smoothstep(1.36, 1.49, p.y))
	var waist := .144 + .012 * smoothstep(1.28, 1.42, p.y)
	var side := Vector2(minf(p.x, 0.), p.z + .013)
	var limit := side.limit_length(waist)
	weight *= smoothstep(.057, .143, -p.x) * (1. - smoothstep(.041, .122, p.z) * smoothstep(1.255, 1.32, p.y))
	return p.lerp(Vector3(limit.x, p.y, limit.y - .013), weight)


static func _center(i: int) -> Vector3:
	var ring: Array = RINGS[clampi(i, 0, RINGS.size() - 1)]
	return Vector3(ring[0], ring[1], ring[2]) * .001


func fit(model: MeshInstance3D, upper: int, elbow: int) -> void:
	name = "PlayingSleeve"
	skin = model.skin
	skeleton = model.skeleton
	layers = model.layers
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var right := Vector3.RIGHT
	for i in RINGS.size():
		var center := _center(i)
		var axis := _center(i - 1).direction_to(_center(i + 1))
		right = right.slide(axis).normalized()
		var next := axis.cross(right)
		var weight: float = RINGS[i][4]
		for j in N:
			var a := j * TAU / N
			var ray := right * cos(a) + next * sin(a)
			var folds := .0013 * sin(5. * a + i * .63) + .00065 * cos(10. * a - i * .4)
			surface.set_normal(ray)
			surface.set_color(Color.WHITE)
			surface.set_bones(PackedInt32Array([upper, elbow, 0, 0]))
			surface.set_weights(PackedFloat32Array([1. - weight, weight, 0., 0.]))
			surface.add_vertex(center + ray * (.001 * RINGS[i][3] + folds))
			if i:
				var v := i * N + j
				var w := i * N + (j + 1) % N
				for index in [v - N, v, w, v - N, w, w - N]:
					surface.add_index(index)
	mesh = surface.commit()
	var velvet := StandardMaterial3D.new()
	velvet.resource_name = "velvet"
	velvet.albedo_color = Color("7e1a36")
	Wardrobe.bind(self, 0, velvet, "pianist")
