extends Node3D
## 罗伊的回述。先贴着那只提箱走，听到名字才跟随他回头，画面留在他的这一侧。
const Lens = preload("res://cinema/lens.gd")
const Sets = preload("res://cinema/sets.gd")
const Gait = preload("res://actors/hero/gait.gd")
const Care = preload("res://cinema/blocking/care.gd")
const Marks = preload("res://cinema/blocking/marks.gd")
var _lens := Lens.new()


func _init():
	hide()


static func fade(index: int, u: float) -> float:
	if index == 223:
		return smoothstep(.39, .86, u)
	if index == 225:
		# 先短暂见光，再眨一次眼；留下最后一秒辨认露西。
		var blink := smoothstep(.31, .39, u) * (1. - smoothstep(.39, .58, u))
		return 1. - smoothstep(.035, .71, u) * (1. - .72 * blink)
	return 0.


func conceal() -> void:
	hide()


func compose(rig, cast, acting, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	if index not in [222, 223, 225]:
		conceal()
		return false
	show()
	cast.show()
	var role := "maid" if index == 225 else "detective"
	for id in cast.nodes:
		cast.nodes[id].visible = id == role
	rig.mode = "film"
	rig.eyes = false
	rig.close = false
	rig.subject = ""
	rig.prop = ""
	var t := seconds - float(cut.start) / 30.
	var duration := float(cut.duration) / 30.
	if index == 225:
		_wake(rig, cast, acting, scene, cut, index, seconds, clampf(t / duration, 0., 1.))
	else:
		_approach(rig, cast, acting, seconds, t - duration if index == 222 else t)
	return true


func _approach(rig, cast, acting, seconds: float, t: float) -> void:
	# 供述镜头 08_026 中罗伊占第二个位置。这里从西侧走来，走完三个完整步态周期。
	var hall: Dictionary = Sets.SETS.hall
	var finish: Vector3 = hall.slots[1]
	var path: Vector3 = hall.slots[0].direction_to(finish)
	var distance := 3. * Gait.STRIDE * Gait.MODEL_SCALE
	var u := clampf((t + 7.24) / 4.14, 0., 1.)
	var travel := Marks._travel(u, 1.)
	var stride := smoothstep(0., .19, u) * (1. - smoothstep(.81, 1., u))
	var actor: Node3D = cast.nodes.detective
	actor.position = finish - path * distance * (1. - travel)
	var heading := atan2(path.x, path.z)
	var glance := smoothstep(-2.31, -.91, t)
	var pivot := smoothstep(-1.91, -.44, t)
	actor.rotation.y = heading - PI * .885 * pivot
	var aim := heading - PI * glance
	var target := actor.position + Vector3(sin(aim), 0., cos(aim)) * 1.66
	target.y = 1.65 + .29 * (1. - smoothstep(-6.19, -5.38, t))
	var jolt := smoothstep(.27, .42, t)
	var sink := smoothstep(.43, 1.64, t)
	acting.apply("detective", {
		"seconds":seconds, "local":t + 7.24, "duration":9.1, "speech":0., "mouth":0.,
		"status":"active", "mood":"think", "action":"still", "target":target,
		"walk":stride, "distance":travel * distance, "turn":-2.72 * pivot * (1. - pivot),
		"defer_coat":true
	})
	# 没有反打，也不在窗玻璃里安放另一个人。近景只拍罗伊失去平衡的一瞬。
	var gait = cast.gait
	var sk: Skeleton3D = gait._sk
	var recoil := -.154 * jolt + .58 * sink
	var bend := Quaternion.from_euler(Vector3(recoil, 0., -.112 * jolt))
	sk.set_bone_pose_rotation(gait._spine, sk.get_bone_pose_rotation(gait._spine) * bend)
	sk.set_bone_pose_rotation(gait._r_shoulder, bend.inverse() * sk.get_bone_pose_rotation(gait._r_shoulder))
	gait.fit_coat()
	sk.set_bone_pose_rotation(gait._head, sk.get_bone_pose_rotation(gait._head) * Quaternion(Vector3.RIGHT, .27 * sink))
	if t > .27:
		var eyes = cast.attention.detective
		eyes.closure = jolt
		cast.faces.detective.update(seconds, 0., "worried", eyes)
	var up := smoothstep(-6.23, -4.18, t)
	var near := smoothstep(-3.66, -.59, t)
	var eye := actor.position + Vector3(.89 - 1.26 * near, .624 + .944 * up - .67 * sink, 1.84 + .51 * up - .61 * near)
	var center := actor.position + Vector3(.209 - .34 * near, .684 + .578 * up + .276 * near - 1.01 * sink, .12)
	_lens._place(rig, "hall", eye, center, 1.055 + .643 * up - .928 * near)


func _wake(rig, cast, acting, scene: Dictionary, cut: Dictionary, _index: int, seconds: float, u: float) -> void:
	Care.wake(_lens, rig, cast, acting, scene, cut, seconds, u)
