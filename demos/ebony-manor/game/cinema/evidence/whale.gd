extends RefCounted
## 纸鲸的剪口、剪尖的落点和掉下的角片共用这一份纸样。X、Z 为纸面，Y 为厚度。
const THICKNESS := .018
const UPPER := Vector3(.943, THICKNESS * .5, -.419)
const APEX := Vector3(.764, THICKNESS * .5, -.354)
const LOWER := Vector3(.844, THICKNESS * .5, -.283)
const EYE := Vector2(-.621, .032)


static func flat(p: Vector3) -> Vector2:
	return Vector2(p.x, p.z)


static func build(w, whale: Node3D):
	# 保留尾柄中央的分叉。剪刀从右叶的斜边分两次剪入，右叶尖端还留有一小段原边。
	var body := PackedVector2Array([
		Vector2(-.673,-.258),Vector2(-.538,-.30),Vector2(-.357,-.309),
		Vector2(-.188,-.273),Vector2(.09,-.157),Vector2(.257,-.125),
		Vector2(.393,-.133),Vector2(.50,-.197),Vector2(.534,-.262),
		Vector2(.414,-.29),Vector2(.336,-.354),Vector2(.269,-.49),
		Vector2(.467,-.472),Vector2(.564,-.432),Vector2(.653,-.321),
		Vector2(.737,-.422),Vector2(.825,-.465),Vector2(.975,-.463),
		flat(UPPER),flat(APEX),flat(LOWER),Vector2(.797,-.241),Vector2(.702,-.218),
		Vector2(.63,-.079),Vector2(.492,.062),Vector2(.336,.171),
		Vector2(.147,.262),Vector2(-.049,.319),Vector2(-.275,.339),
		Vector2(-.5,.32),Vector2(-.677,.261)])
	# 沿针孔分成两块简单多边形，各自绕过半圈毛边。孔内不盖色，抬起时也能透视。
	var nose := PackedVector2Array([
		body[-1], Vector2(-.807,.169), Vector2(-.859,.021),
		Vector2(-.835,-.091), Vector2(-.778,-.177), body[0]])
	var rim := PackedVector2Array()
	for i in 20:
		var angle := TAU * i / 20.
		var radius := .026 + .002 * sin(5. * angle) + .0015 * cos(9. * angle)
		rim.append(EYE + Vector2(sin(angle),cos(angle)) * radius)
	body.append_array(rim.slice(0,11))
	nose.append_array(rim.slice(10))
	nose.append(rim[0])
	w.cut(whale,"blue",body,0.,THICKNESS)
	w.cut(whale,"blue",nose,0.,THICKNESS)
	var fin: Node3D = w.group(whale,"Fold",Vector3(-.343,THICKNESS,.125))
	fin.rotation.x = -.218
	w.cut(fin,"blue",[Vector2(0,0),Vector2(.196,-.01),Vector2(.324,.211),
		Vector2(.418,.287),Vector2(.247,.27),Vector2(.122,.197)],0.,.012)
