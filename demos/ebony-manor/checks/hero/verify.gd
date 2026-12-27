extends SceneTree
## Run through run.ps1 in an isolated project with the actual Godot GLB loader.
const Gait = preload("res://gait.gd")
const FacePose = preload("res://actors/face/expression.gd")
const Y_LIMIT = .003
const R_LIMIT = .55
var _min_height := INF
var _max_swing := 0.
var _max_slide := 0.
var _max_radius := 0.
var _shoe_radius := 0.
var _box_radius := 0.
var _plant_count := 0
var _feet: Array[PackedVector3Array] = []
var _ankles: Array[int] = []
var _rest: Array[Transform3D] = []
var _corners: Array[Vector3] = []
var _case: int
var _actor: Node3D
var _gait
var _carrier: Node3D
var _sk: Skeleton3D
var _failed := false


func _initialize():
	_run.call_deferred()


func _require(condition: bool, message: String):
	if not condition:
		push_error(message)
		_failed = true


func _run():
	var state := GLTFState.new()
	var doc := GLTFDocument.new()
	var result := doc.append_from_file("res://detective_rig.glb", state)
	if result != OK:
		quit(1)
		return
	_actor = doc.generate_scene(state) as Node3D
	_carrier = Node3D.new()
	root.add_child(_carrier)
	_carrier.add_child(_actor)
	_carrier.scale = Vector3.ONE * Gait.MODEL_SCALE
	_gait = Gait.new(_actor)
	_sk = _actor.find_children("*", "Skeleton3D", true, false)[0] as Skeleton3D
	_require(_sk.get_bone_count() == 17, "Expected 17 joints")
	_ankles = [_sk.find_bone("RShoe"), _sk.find_bone("LShoe")]
	_feet = [PackedVector3Array(), PackedVector3Array()]
	_case = _sk.find_bone("Case")
	for i in _sk.get_bone_count():
		_rest.append(_sk.get_bone_global_rest(i).affine_inverse())
	var morph_count := 0
	var portrait: MeshInstance3D
	for m: MeshInstance3D in _actor.find_children("*", "MeshInstance3D", true, false):
		_require(m.skin != null, "Missing skin on " + m.name)
		if m.get_blend_shape_count() > morph_count:
			portrait = m
			morph_count = m.get_blend_shape_count()
		for i in m.mesh.get_surface_count():
			var data := m.mesh.surface_get_arrays(i)
			var p: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
			var bones: PackedInt32Array = data[Mesh.ARRAY_BONES]
			var weights: PackedFloat32Array = data[Mesh.ARRAY_WEIGHTS]
			for k in p.size():
				var v := p[k]
				if v.y < .02:
					var id := 0 if v.x < 0 else 1
					var expected := _sk.get_bone_name(_ankles[id])
					_require(
						(
							m.skin.get_bind_name(bones[k * 4]) == expected
							or m.skin.get_bind_bone(bones[k * 4]) == _ankles[id]
						),
						"Sole not following foot"
					)
					_feet[id].append(v)
				if v.x < -.15 and v.y < .81 and weights[k * 4] > .999:
					if (
						m.skin.get_bind_name(bones[k * 4]) == "Case"
						or m.skin.get_bind_bone(bones[k * 4]) == _case
					):
						_corners.append(v)
	_require(morph_count >= 11, "Missing face targets")
	_require(_feet[0].size() > 12 and _feet[1].size() > 12, "Missing footwear")
	_require(not _corners.is_empty(), "Missing case")
	if _failed:
		quit(1)
		return
	var face := FacePose.new(_actor, "detective")
	face.update(.63, .87, "curious")
	var brow := portrait.find_blend_shape_by_name("arch")
	_require(brow >= 0, "Expected eyebrow target")
	if brow < 0:
		quit(1)
		return
	var expression := portrait.get_blend_shape_value(brow)
	_require(expression > .4, "Expression did not reach the rig")
	_check_contact()
	for speed in [1.45, 1.95]:
		for hz in [30, 60]:
			_walk(speed, hz, 0.)
	for spin in [-11., 11.]:
		_walk(1.95, 45, spin)
		_walk(0., 60, signf(spin) * 8.75)
	_check_braking(0.)
	_check_braking(8.75)
	var pose := _snapshot(.23, 0., 92830., .4)
	var attack := _snapshot(1.3, .21, 93400., 1.)
	_require(not pose[0].is_equal_approx(attack[0]), "Pose does not respond")
	_require(pose == _snapshot(.23, 0., 92830., .4), "Repeated pose differs after seek")
	_require(is_equal_approx(expression, portrait.get_blend_shape_value(brow)), "Pose erased expression")
	_check_blended_support()
	face.dispose()
	print("shoe envelope=", _shoe_radius, ", case envelope=", _box_radius)
	print("joints=", _sk.get_bone_count(), ", expressions=", morph_count, ", case samples=", _corners.size())
	print(
		"minimum sole=",
		_min_height,
		" m, clearance=",
		_max_swing,
		" m, slip per planted frame=",
		_max_slide,
		" m over ",
		_plant_count,
		" planted intervals, turning envelope=",
		_max_radius,
		" m"
	)
	_require(_min_height >= -Y_LIMIT, "Foot penetration")
	_require(_max_swing > .025 and _max_swing < .15, "Bad foot clearance")
	_require(_plant_count > 80 and _max_slide < .001, "Flat-stance slip")
	_require(_max_radius < R_LIMIT, "Exceeds room navigation footprint")
	quit(1 if _failed else 0)


func _check_contact() -> void:
	_gait.sample(0., 0., 5.)
	_require(not _carrier.has_node("ShoeContact"), "Replay unexpectedly allocated a shadow")
	var layer: MeshInstance3D
	for cycle in 3:
		_gait.reset()
		_gait.update(0., 0., 1. / 60.)
		var instance := _carrier.get_node_or_null("ShoeContact") as MeshInstance3D
		_require(instance != null and instance.is_visible_in_tree(), "Salon contact missing")
		if not instance:
			return
		_require(not layer or layer == instance, "Duplicate ground plane")
		layer = instance
		var material := layer.material_override as ShaderMaterial
		var start: Vector3 = material.get_shader_parameter("right_heel")
		for k in 9:
			_gait.update(1.95 / 60., 1.95, 1. / 60.)
		var spine := _sk.find_bone("Spine")
		var fast := _sk.get_bone_pose_rotation(spine)
		_gait.update(0., 0., 0.)
		_require(_sk.get_bone_pose_rotation(spine) == fast, "Pause changed the fast-walk pose")
		var after: Vector3 = material.get_shader_parameter("right_heel")
		_require(after.distance_to(start) > .045, "Shadow did not follow the shoe")
		_carrier.hide()
		_require(not layer.is_visible_in_tree(), "Hidden actor left a shadow")
		_carrier.show()
		_gait.sample(.4, 0., 10800.)
		_require(not layer.visible, "Salon shadow leaked into replay")


func _check_braking(spin: float) -> void:
	# Stop at different points of the cycle. During weight transfer at least
	# one sole should always remain on the neutral reference plane.
	var worst := 0.
	for hz in [30., 60., 144.]:
		var dt: float = 1. / hz
		for phase_offset in 24:
			_gait.reset()
			var span := Gait.STRIDE * Gait.MODEL_SCALE * (1. + phase_offset / 24.)
			while span > 0.:
				var d := minf(span, 1.45 * dt)
				span -= d
				_gait.update(d, 1.45, dt)
			for k in int(hz * .36):
				_sk.force_update_all_bone_transforms()
				var support := INF
				for i in 2:
					var pose := _sk.get_bone_global_pose(_ankles[i]) * _rest[_ankles[i]]
					for v in _feet[i]:
						support = minf(support, (pose * v).y * Gait.MODEL_SCALE)
				worst = maxf(worst, absf(support))
				_carrier.rotation.y += spin * dt
				_gait.update(0., 0., dt)
	print("72 braking trials at ", spin, " rad/s, worst support error=", worst, " m")
	_require(worst < .0005, "Ground contact lost while stopping")


func _snapshot(q: float, w: float, t: float, impact: float) -> Array[Transform3D]:
	_gait.sample(q, w, t, impact)
	_sk.force_update_all_bone_transforms()
	var transforms: Array[Transform3D] = []
	for i in _sk.get_bone_count():
		transforms.append(_sk.get_bone_global_pose(i))
	return transforms


func _walk(speed: float, hz: int, spin: float):
	_gait.reset()
	var last: Array[Vector3] = [Vector3.ZERO, Vector3.ZERO]
	var raised := Vector2.ZERO
	var total := 0.
	var dt := 1. / hz
	for k in 3 * hz:
		var dx := speed * dt if k < 2 * hz else 0.
		if speed > 0 or k * dt * absf(spin) < PI:
			_carrier.rotation.y += spin * dt
		total += dx
		_gait.update(dx, dx / dt, dt)
		_sk.force_update_all_bone_transforms()
		var support := INF
		if speed == 0.:
			_require(absf(_gait.phase - Gait.REST_PHASE * TAU) < .000001, "Pivot advanced footstep clock")
		for i in 2:
			var foot := _sk.get_bone_global_pose(_ankles[i]) * _rest[_ankles[i]]
			var minimum := INF
			var center := Vector3.ZERO
			for v in _feet[i]:
				var p: Vector3 = (foot * v) * Gait.MODEL_SCALE
				center += p
				minimum = minf(minimum, p.y)
				_shoe_radius = maxf(_shoe_radius, Vector2(p.x, p.z).length())
			center /= _feet[i].size()
			center.z += total
			raised[i] = maxf(raised[i], minimum)
			support = minf(support, minimum)
			_max_swing = maxf(_max_swing, minimum)
			_min_height = minf(_min_height, minimum)
			if (
				is_zero_approx(spin)
				and k > hz / 2
				and k < 2 * hz
				and minimum < .001
				and absf(center.y - last[i].y) < .00004
			):
				_plant_count += 1
				_max_slide = maxf(_max_slide, absf(center.z - last[i].z))
			last[i] = center
		_require(absf(support) < .0005, "Lost support during a stride or pivot")
		var case_transform := _sk.get_bone_global_pose(_case) * _rest[_case]
		for v in _corners:
			var p: Vector3 = (case_transform * v) * Gait.MODEL_SCALE
			_box_radius = maxf(_box_radius, Vector2(p.x, p.z).length())
		_max_radius = maxf(_shoe_radius, _box_radius)
	if speed == 0.:
		print("Pivot sole lift ", raised)
		_require(minf(raised.x, raised.y) > .02, "Did not transfer weight during pivot")


func _check_blended_support():
	var pelvis := _sk.find_bone("Pelvis")
	var center := _sk.get_bone_rest(pelvis).origin.x
	var worst := 0.
	for frame in 64:
		var phase := TAU * frame / 64.
		for amount in [.125, .25, .5, .75, .875, 1.]:
			_gait.sample(phase, amount, 120.)
			_sk.force_update_all_bone_transforms()
			var contact := INF
			for i in 2:
				var joint := _ankles[i]
				var pose := _sk.get_bone_global_pose(joint) * _rest[joint]
				for point in _feet[i]:
					contact = minf(contact, (pose * point).y * Gait.MODEL_SCALE)
			worst = maxf(worst, absf(contact))
			if frame == 16 or frame == 48:
				var side := -1. if frame == 16 else 1.
				var transfer := side * (_sk.get_bone_pose_position(pelvis).x - center)
				_require(transfer > .025 * amount, "Missing lateral weight transfer")
	print("blended support error=", worst)
	_require(worst < .0005, "Lost support during replay transition")
