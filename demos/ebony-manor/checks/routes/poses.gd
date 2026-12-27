extends SceneTree
## Hinge matrices in world coordinates, for CPU-only mesh intersection checks.
const Timeline = preload("res://world/timeline.gd")
const Company = preload("res://actors/company/player.gd")
const Detective = preload("res://actors/hero/gait.gd")
const Props = preload("res://manor/props.gd")
const Attention = preload("res://actors/attention.gd")
var indoor := {}


func _locate(p: Dictionary) -> String:
	var point := Vector2(p.x, p.z)
	for room in indoor:
		if indoor[room].has_point(point):
			return room
	return "courtyard" if p.z < -6. else ("gate" if absf(p.x) < 6.5 and p.z < 20. else "garden")


func _initialize():
	_measure.call_deferred()


func _measure():
	var world = Timeline.new()
	# Mirror Estate.locate and Cast.frame_at without opening the renderer.
	var layout = JSON.parse_string(FileAccess.get_file_as_string("res://art/estate/manor.json"))
	for room in layout.directory:
		if room.h > 0 and room.id != "salon":
			indoor[room.id] = Rect2(room.x - room.w / 2, room.z - room.d / 2, room.w, room.d)
	var strike: float = world.event_time("writer_attack")
	var events := Attention.event_times(world.events)
	var times = JSON.parse_string(FileAccess.get_file_as_string("res://times.json"))
	var output = FileAccess.open("res://bones.jsonl", FileAccess.WRITE)
	var count := 0
	for id in times:
		var root3d := Node3D.new()
		root.add_child(root3d)
		var model = Props.open("res://art/people/" + id + "_rig.glb")
		root3d.add_child(model)
		var attention := Attention.new(model, id)
		var driver
		if id == "detective":
			root3d.scale = Vector3.ONE * Detective.MODEL_SCALE
			driver = Detective.new(model)
		else:
			driver = Company.new(id, model)
			if id == "writer":
				driver.set_attack_time(strike)
		var sk: Skeleton3D = model.find_children("*", "Skeleton3D", true, false)[0]
		var names := []
		var rest: Array[Transform3D] = []
		for i in sk.get_bone_count():
			names.append(sk.get_bone_name(i))
			rest.append(sk.get_bone_global_rest(i).affine_inverse())
		output.store_line(JSON.stringify([id, names]))
		for t in times[id]:
			var frame: Dictionary = world.at(t)
			var pose: Dictionary = frame.poses[id]
			if pose.status == "out":
				continue
			var rooms := {}
			for role in frame.poses:
				rooms[role] = _locate(frame.poses[role])
			var outdoor: bool = rooms[id] in ["garden", "gate", "courtyard"]
			root3d.position = Vector3(pose.x, 0.0 if outdoor else .018, pose.z)
			root3d.rotation.y = pose.yaw
			attention.replay(driver, frame, rooms, events, strike)
			var rows := []
			for i in sk.get_bone_count():
				var m = sk.global_transform * sk.get_bone_global_pose(i) * rest[i]
				rows.append(
					[
						m.basis.x.x,
						m.basis.y.x,
						m.basis.z.x,
						m.origin.x,
						m.basis.x.y,
						m.basis.y.y,
						m.basis.z.y,
						m.origin.y,
						m.basis.x.z,
						m.basis.y.z,
						m.basis.z.z,
						m.origin.z
					]
				)
			output.store_line(
				JSON.stringify([t, pose.x, pose.z, pose.yaw, pose.cell, pose.status, rows])
			)
			count += 1
		root3d.free()
	output.close()
	print("Captured ", count, " poses")
	quit()
