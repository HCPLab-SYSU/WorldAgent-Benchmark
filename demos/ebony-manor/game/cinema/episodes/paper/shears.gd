extends Node3D
## 夹口在 YZ 面内。两片钢刃错开一个厚度，刃口从铰轴向尖端交会。
const Whale = preload("res://cinema/evidence/whale.gd")
const TIP := .637
const CUTS := [-43., 4.]
var blades: Array[Node3D] = []


func build(w):
	for side in [-1., 1.]:
		var leaf: Node3D = w.group(self, "Shear")
		blades.append(leaf)
		# 刀背略拱。内面磨平，外面嵌一条高光。
		var shape := PackedVector2Array([
			Vector2(-.033, -.084), Vector2(-.031, 0.), Vector2(.0, TIP),
			Vector2(.011, TIP-.012), Vector2(.049, .157), Vector2(.055, .073),
			Vector2(.044, -.011), Vector2(.013, -.092)
		])
		var bevel := PackedVector2Array([
			Vector2(-.030, .017), Vector2(.0, TIP), Vector2(.009, TIP-.016), Vector2(-.017, .017)
		])
		var blade: Node3D = w.group(leaf, "Blade")
		blade.rotation.z = side * PI * .5
		w.cut(blade, "steel", shape, .0001, .014)
		w.cut(blade, "gold", bevel, .0142, .0007)
		var h := Vector3(-side * .007, 0., 0.)
		var elbow := h + Vector3(0., -.054 * side, -.472)
		w.line(leaf, "brass", h + Vector3(0., -.01 * side, -.062), elbow, .021)
		w.line(leaf, "gold", elbow, h + Vector3(0., -.131 * side, -.747), .015)
		for i in 3:
			w.ring(leaf, "gold", elbow.lerp(h, .09 * i), .022, .004).rotation.x = PI * .42
		var bow := h + Vector3(0., -.162 * side, -.882)
		var ring: Node3D = w.ring(leaf, "brass", bow, .135, .019)
		ring.rotation.z = PI * .5
		ring.scale.z = 1.25
		var rim: Node3D = w.ring(leaf, "gold", bow, .15, .005)
		rim.rotation.z = PI * .5
		rim.scale.z = 1.25
	for side in [-1., 1.]:
		w.disk(self, "patina", Vector3.RIGHT * .017 * side, .039, .009).rotation.z = PI * .5
		w.disk(self, "gold", Vector3.RIGHT * .024 * side, .029, .009).rotation.z = PI * .5
		w.line(self, "patina", Vector3(.029 * side, .015, -.009), Vector3(.029 * side, -.015, .009), .003)


func sample(frame: float):
	# 先退刀，绕过右叶斜边，再从下方送至同一剪口。退刀时先开刃，纸不随钢刃移动。
	var turn := smoothstep(-30., -11., frame)
	var a := (Whale.APEX - Whale.UPPER).normalized()
	var b := (Whale.APEX - Whale.LOWER).normalized()
	var direction := a.slerp(b, turn)
	var retreat := .57 * (1. - smoothstep(-66., -49., frame))
	retreat += .32 * smoothstep(-41., -30., frame) * (1. - smoothstep(-11., -2., frame))
	retreat += 3.8 * smoothstep(6., 29., frame)
	var close := 0.
	for contact in CUTS:
		close += smoothstep(contact - 9., contact, frame) * (1. - smoothstep(contact + .5, contact + 5., frame))
	position = Whale.APEX - direction * (TIP + retreat)
	rotation.y = atan2(direction.x, direction.z)
	blades[0].rotation.x = .105 * (1. - close)
	blades[1].rotation.x = -.237 * (1. - close)
	visible = frame < 28.
