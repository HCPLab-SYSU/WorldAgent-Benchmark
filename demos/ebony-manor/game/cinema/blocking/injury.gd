extends RefCounted
## 第五章大厅。各句首尾沿用同一份伤势，插入箱子特写时仍维持弯腰。
const WEIGHTS := {
	"05_020": Vector2(1., .82), "05_021": Vector2(.82, .65),
	"05_022": Vector2(.65, .59), "05_023": Vector2(.59, .48),
	"05_024": Vector2(.48, .43), "05_025": Vector2(.43, .38),
	"05_026": Vector2(.38, .42),
	# 罗伊指向箱底，插入提起内衬的特写，再接马丁抽手点头。两段都没有台词。
	"blow.13": Vector2(.42, .30), "blow.15": Vector2(.30, .17),
	"05_030": Vector2(.17, .21)
}


static func action(cut: Dictionary, original: String) -> String:
	# 这一句距袭击已经数秒。先把视线转向门，避免按回答的起点再挨一击。
	return "look" if original == "stagger" and cut.id == "05_021" else original


static func apply(acting, id: String, cue: Dictionary, scene: Dictionary, cut: Dictionary, local: float) -> void:
	var key: String = cut.get("cue", cut.id)
	if id != "detective" or scene.place != "hall" or not WEIGHTS.has(key):
		return
	var endpoints: Vector2 = WEIGHTS[key]
	var u := clampf(local / (cut.duration / 30.), 0., 1.)
	var weight := lerpf(endpoints.x, endpoints.y, smoothstep(.09, .93, u))
	# 被叫醒时先睁眼、后抬下颌。试图站起时膝盖再软一次，随后才把手放下。
	var dazed := 1. - smoothstep(.21, .83, u) if cut.id == "05_020" else 0.
	if cut.id == "05_021":
		weight += .136 * smoothstep(.15, .38, u) * (1. - smoothstep(.38, .73, u))
	var gait = acting._cast.gait
	var sk: Skeleton3D = gait._sk
	var breath := sin(2.43 * cue.seconds)
	var sway := sin(1.57 * cue.seconds)
	var pelvis := sk.get_bone_global_pose(gait._pelvis)
	pelvis.origin += weight * Vector3(.047 + .019 * sway, -.157 + .006 * breath, -.095)
	sk.set_bone_pose_position(gait._pelvis, pelvis.origin)
	# 步态已经解过一次支撑脚。保留转身时的鞋位，避免第二次叠加抬脚高度。
	for leg in [gait._left, gait._right]:
		leg.solve(pelvis, maxf(weight, absf(cue.turn)), leg.clearance)
	var bend := Quaternion.from_euler(weight * Vector3(.444 + .032 * breath, -.082, -.103 + .035 * sway))
	sk.set_bone_pose_rotation(gait._spine, sk.get_bone_pose_rotation(gait._spine) * bend)
	# 右臂垂直承重，左臂护在身前。指示箱底时由 Care 接管左手。
	sk.set_bone_pose_rotation(gait._r_shoulder, bend.inverse() * sk.get_bone_pose_rotation(gait._r_shoulder))
	var guard := smoothstep(.26, .89, weight)
	var shoulder := Quaternion.from_euler(Vector3(-.22, -.96, .08) * guard)
	sk.set_bone_pose_rotation(gait._l_shoulder, sk.get_bone_pose_rotation(gait._l_shoulder) * shoulder)
	sk.set_bone_pose_rotation(gait._l_forearm, sk.get_bone_pose_rotation(gait._l_forearm) * Quaternion(Vector3.RIGHT, -1.31 * guard))
	var neck := Vector3(-.432 * weight + .49 * dazed, 0., -.086 * dazed)
	sk.set_bone_pose_rotation(gait._head, Quaternion.from_euler(neck) * sk.get_bone_pose_rotation(gait._head))
	var eyes = acting._cast.attention[id]
	eyes.closure = maxf(eyes.closure, .145 * weight + .765 * dazed)
	eyes.strength = maxf(eyes.strength, .83 * dazed)
	acting._cast.faces[id].update(cue.seconds, cue.mouth, acting.AFFECT.get(cue.mood, "normal"), eyes)
	acting._cast.silhouettes[id].place(false, false)
