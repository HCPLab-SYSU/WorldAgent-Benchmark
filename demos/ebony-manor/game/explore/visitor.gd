extends RefCounted
## 独立参观视点。相机、门扇与足音跟随参观者，案件仍由放映机驱动。
const Promenade = preload("res://explore/promenade.gd")
# 从入口或通道看向房间的主要陈设。依次为平面坐标、方位和俯角。
const SPOTS = {
	"gate": Vector4(0., 16.7, 0., -9.),
	"garden": Vector4(-2.18, 22.6, -7., -8.),
	"courtyard": Vector4(5.6, -12.4, 139., -5.),
	"shed": Vector4(-19.21, -13., 90., 4.),
	"vestibule": Vector4(0., 9.27, 0., 3.),
	"hall": Vector4(.21, 4.84, 4., -5.),
	"west": Vector4(-8., 7.45, 0., 4.),
	"study": Vector4(-10.63, .01, 64., 6.),
	"butler": Vector4(-11.07, 7.48, 68., 6.),
	"glass": Vector4(-14.51, 15.72, 0., -6.),
	"generator": Vector4(-12.09, 18.72, 132., 7.),
	"kitchen": Vector4(11.2, .26, -54., 6.),
	"dining": Vector4(11.33, 7.98, -62., 6.),
	"east": Vector4(8., 1.62, 180., 3.),
	"rear": Vector4(21., .22, 180., 3.),
	"corridor": Vector4(11.18, 12., -90., 4.),
	"doctor": Vector4(10.69, 17.49, -83., 6.),
	"maid": Vector4(11.02, 24.5, -102., 7.),
	"writer": Vector4(11.15, 31.96, -111., 6.),
	"merchant": Vector4(21.48, 32.4, -57., 7.),
	"landing": Vector4(.51, -4.94, 93., 3.),
	"salon": Vector4(-9.84, -2.6, 100., 4.)
}

var path := Promenade.new()
var _doors := []


func place(stage, rig, room: String, poses: Dictionary = {}):
	var spot: Vector4 = SPOTS.get(room, SPOTS.gate)
	path.start(stage, Vector3(spot.x, 0., spot.y), room if room in SPOTS else "gate", poses)
	rig.walk_eye(path.eye, path.area)
	rig.yaw = deg_to_rad(spot.z)
	rig.tilt = deg_to_rad(spot.w)
	rig.span = 62.


func enter(stage, rig, poses: Dictionary = {}):
	# 空中落地保留朝向。人物、环绕和剖面视图则从房间的入口开始。
	if rig.mode == "fly" and rig.room in SPOTS:
		path.start(stage, rig.anchor, rig.room, poses)
		rig.walk_eye(path.eye, path.area)
	else:
		place(stage, rig, "hall" if rig.room == "all" else rig.room, poses)


func advance(rig, state: Dictionary, dt: float, axes: Vector2, turn: float, rapid: bool) -> float:
	rig.yaw = wrapf(rig.yaw - turn * dt * 1.84, -PI, PI)
	if axes.is_zero_approx():
		return 0.
	var start := path.eye
	path.neighbors(state.poses)
	path.advance(dt, axes, rig.yaw, rapid)
	rig.walk_eye(path.eye, path.area)
	return path.eye.distance_to(start)


func adjacent(stage, yaw: float) -> String:
	if _doors.is_empty():
		for model in stage.record.assets:
			for part in model.parts:
				if part.kind != "door":
					continue
				var p := Vector2(part.anchor[0], part.anchor[2])
				var axis := Vector2.RIGHT if int(part.side) % 2 else Vector2.DOWN
				var a: String = stage.locate(p.x - axis.x * .55, p.y - axis.y * .55)
				var b: String = stage.locate(p.x + axis.x * .55, p.y + axis.y * .55)
				if a != b:
					_doors.append([p, a, b])
		_doors.append([Vector2(-8.5, -2.6), "landing", "salon"])
	# 只提示正对的近门。房门上的指引不包含人物和剧情。
	var at := Vector2(path.eye.x, path.eye.z)
	var forward := Vector2.UP.rotated(-yaw)
	var nearest := 2.82
	var result := ""
	for door in _doors:
		if path.area != door[1] and path.area != door[2]:
			continue
		var delta: Vector2 = door[0] - at
		var d := delta.length()
		if d < .26 or d > nearest or delta.dot(forward) < d * .82:
			continue
		nearest = d
		result = door[2] if path.area == door[1] else door[1]
	return result
