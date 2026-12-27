extends RefCounted
## 每次抬脚只改变摆动侧的落点，支撑脚锁在地面上。前进、转向和倒退可独立采样。


static func _sole(driver, leg, motion: Dictionary, step: int) -> Vector4:
	var mark := clampf(float(step + 1) / (motion.steps - 1), 0., 1.)
	var turn := 0.
	if mark == 0. and motion.has("start_yaw"):
		turn = angle_difference(motion.heading, motion.start_yaw)
	elif mark == 1. and motion.has("end_yaw"):
		turn = angle_difference(motion.heading, motion.end_yaw)
	var foot: Vector3 = leg._ankle - driver._mark
	foot = foot.rotated(Vector3.UP, turn)
	foot.z += (mark - motion.progress) * motion.length / driver._scale
	return Vector4(foot.x, foot.y, foot.z, turn)


static func plant(driver, motion: Dictionary) -> void:
	if motion.u <= 0. or motion.u >= 1.:
		return
	var rig: Skeleton3D = driver._sk
	var yaw: float = driver._model.get_parent().rotation.y
	var pelvis := rig.get_bone_global_pose(driver._pelvis)
	var phase: float = motion.phase
	var active := floori(phase)
	var drop := 0.
	var ankles: Array[Vector3] = []
	var shoes: Array[Quaternion] = []
	for side in 2:
		var leg = driver._legs[side]
		var step := active if active % 2 == side else active - 1
		var t := smoothstep(0., 1., phase - step)
		var a := _sole(driver, leg, motion, step - 2)
		var b := _sole(driver, leg, motion, step)
		var at := a.lerp(b, t)
		var ankle := Vector3(at.x, at.y, at.z).rotated(Vector3.UP, motion.heading - yaw)
		ankle += driver._mark
		var lift := sin(PI * t)
		ankle.y += lift * (.109 if motion.run else (.044 if driver._gown else .073))
		var pitch := .23 * sin(TAU * t) * lift
		ankles.append(ankle)
		shoes.append(Quaternion.from_euler(Vector3(pitch, motion.heading - yaw + at.w, 0.)))
		# 根据较远的一只脚计算骨盆高度，避免跨步时踝骨超出小腿长度。
		var delta: Vector3 = pelvis * leg._hip_offset - ankle
		var length: float = leg._upper + leg._lower - .00012
		var vertical := sqrt(maxf(0., length * length - delta.x * delta.x - delta.z * delta.z))
		drop = maxf(drop, delta.y - vertical)
	pelvis.origin.y -= drop
	rig.set_bone_pose_position(driver._pelvis, pelvis.origin)
	for side in 2:
		var leg = driver._legs[side]
		var ankle := ankles[side]
		var hip: Vector3 = pelvis * leg._hip_offset
		var reach := clampf(hip.distance_to(ankle), .01, leg._upper + leg._lower - .00012)
		var axis := hip.direction_to(ankle)
		var along: float = (leg._upper ** 2 - leg._lower ** 2 + reach ** 2) / (2. * reach)
		var height := sqrt(maxf(0., leg._upper ** 2 - along ** 2))
		var bend := Vector3(leg._sign * .095, 0., 1.).slide(axis).normalized()
		var knee := hip + axis * along + bend * height
		var upper := Quaternion(leg._thigh_axis, hip.direction_to(knee))
		var lower := Quaternion(leg._calf_axis, knee.direction_to(ankle))
		rig.set_bone_pose_rotation(leg._thigh, pelvis.basis.get_rotation_quaternion().inverse() * upper)
		rig.set_bone_pose_rotation(leg._knee, upper.inverse() * lower)
		rig.set_bone_pose_rotation(leg._shoe, lower.inverse() * shoes[side])
		rig.set_bone_pose_position(leg._shoe, lower.inverse() * (ankle - knee))


static func perform(acting, id: String, cue: Dictionary, local: float) -> void:
	# 交谈末尾的自然站姿与预备动作有不同的重心和肩线。以同一时刻的两种骨骼采样衔接。
	if local < .20:
		var standing := cue.duplicate()
		standing.local = 0.
		standing.action = "listen"
		acting.apply(id, standing)
		var eyes = acting._cast.attention[id]
		var sk: Skeleton3D = eyes._sk
		var old_gaze: Vector2 = eyes.gaze
		var pose: Array[Transform3D] = []
		for i in sk.get_bone_count():
			pose.append(sk.get_bone_pose(i))
		acting.apply(id, cue)
		var weight := smoothstep(0., .20, local)
		for i in pose.size():
			var current := sk.get_bone_pose(i)
			if current != pose[i]:
				sk.set_bone_pose_rotation(i, pose[i].basis.get_rotation_quaternion().slerp(
					current.basis.get_rotation_quaternion(), weight))
				sk.set_bone_pose_position(i, pose[i].origin.lerp(current.origin, weight))
		eyes.gaze = old_gaze.lerp(eyes.gaze, weight)
		acting._cast.faces[id].update(cue.seconds, 0., "normal", eyes)
	else:
		acting.apply(id, cue)
