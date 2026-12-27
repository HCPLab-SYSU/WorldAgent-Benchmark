extends RefCounted
## Shared PBR shader for split geometry batches. Only small uniform values change per frame.
var _shader := Shader.new()
var _palette := {}
var _levels := []
var _doors := {}
var door_positions := []
var _atlas: Texture2D
var _bake: Texture2D
var _last_day := -1.
var _last_clock := -INF
var _last_power := -1
var _last_focus := Vector3.INF
var _last_sight := Vector3.INF
var _people := PackedVector2Array()
var _last_people := PackedVector2Array()
var _last_eye := Vector2.INF
var _doors_dirty := true


func _init():
	_shader.code = FileAccess.get_file_as_string("res://manor/finish.gdshader")
	_atlas = surface("atlas.webp")
	_bake = surface("estate-ao.png")


static func surface(name: String) -> Texture2D:
	var path := "res://art/finish/" + name
	var image = Image.load_from_file(path)
	if not image:
		push_error("Missing texture " + path)
		return null
	image.generate_mipmaps()
	return ImageTexture.create_from_image(image)


func finish(p: Dictionary) -> ShaderMaterial:
	var outer: bool = p.kind in ["tree", "land", "roof", "shell", "outside"]
	var key := "outside" if outer else "interior"
	if p.kind == "door":
		key = "door/" + p.room + str(p.anchor)
	if _palette.has(key):
		return _palette[key]
	var mat := ShaderMaterial.new()
	mat.shader = _shader
	mat.set_shader_parameter("swatches", _atlas)
	mat.set_shader_parameter("baked", _bake)
	mat.set_shader_parameter("outdoors", outer)
	mat.set_shader_parameter("ground", not outer)
	if p.kind == "door":
		var at = Vector3(p.anchor[0], p.anchor[1], p.anchor[2])
		mat.set_shader_parameter("door_center", at)
		var along_x := int(p.side) % 2 == 0
		mat.set_shader_parameter("leaf", 1 if along_x else 2)
		mat.set_shader_parameter("half_width", p.half_width)
		# 共墙两侧只计算一次，让左右门扇、正反面与声源共享一个开度。
		var center: Vector3 = at.snapped(Vector3.ONE * .001)
		if not _doors.has(center):
			var state := [center, 0.]
			door_positions.append(state)
			_doors[center] = {
				"axis": Vector2.RIGHT if along_x else Vector2.DOWN,
				"half": p.half_width, "height": p.height, "state": state, "faces": []
			}
		_doors[center].faces.append(mat)
	_levels.append(mat)
	_palette[key] = mat
	# Additional rooms can be attached after the title has already drawn.
	_last_day = -1.
	_last_clock = -INF
	_last_power = -1
	_last_sight = Vector3.INF
	_doors_dirty = true
	return mat


var _tracking = false


func through_door(hit: Vector3) -> bool:
	# 与门扇着色器使用相同的开度，半掩时只能从已经露出的缝隙选人。
	for center: Vector3 in _doors:
		var door: Dictionary = _doors[center]
		var opening: float = door.state[1]
		if opening <= 0. or hit.y > center.y + door.height:
			continue
		var offset := Vector2(hit.x - center.x, hit.z - center.z)
		if absf(offset.cross(door.axis)) > .002:
			continue
		if absf(offset.dot(door.axis)) < (door.half + .014) * opening:
			return true
	return false


func clear_frame(enabled: bool, aim: Vector3, line: Vector3):
	if not (enabled or _tracking):
		return
	if enabled and _tracking and aim == _last_focus and line == _last_sight:
		return
	_tracking = enabled
	_last_focus = aim
	_last_sight = line
	for m in _levels:
		if enabled:
			m.set_shader_parameter("focus_mark", aim)
		m.set_shader_parameter("sight_line", line if enabled else Vector3.ZERO)


func update(frame: Dictionary, daylight: float, _upper: bool, spectator: Vector2 = Vector2.INF):
	# An actor talking, a moving camera and an advancing case clock are
	# independent. Only send values that actually changed to the renderer.
	if _last_power != int(frame.powered):
		_last_power = int(frame.powered)
		for m in _levels:
			m.set_shader_parameter(&"light_level", float(_last_power))
	if _last_day != daylight:
		_last_day = daylight
		for m in _levels:
			m.set_shader_parameter(&"day", daylight)
	if _last_clock != frame.time:
		_last_clock = frame.time
		var stage: float = frame.time / 450.
		var flicker := 1. + .067 * sin(5.72 * stage) + .017 * sin(18.941 * stage) + .056 * sin(10.06 * stage)
		for m in _levels:
			m.set_shader_parameter(&"firelight", flicker)
	# Use actual positions rather than timestamps: during a walk the detective
	# can cross a threshold without advancing the case by a single minute.
	_people.clear()
	for id in frame.poses:
		var p: Dictionary = frame.poses[id]
		if p.status != "out" and p.status != "dead":
			_people.append(Vector2(p.x, p.z))
	if not _doors_dirty and spectator == _last_eye and _people == _last_people:
		return
	_doors_dirty = false
	_last_eye = spectator
	var old := _last_people
	_last_people = _people
	_people = old
	for center: Vector3 in _doors:
		var door: Dictionary = _doors[center]
		var hinge := Vector2(center.x, center.z)
		var openness := 0.
		# 按到门槛线段的距离开门。贴着门框过门时，两扇仍需完全让开。
		if spectator.is_finite():
			var delta := spectator - hinge
			var axis: Vector2 = door.axis
			var side := maxf(0., absf(delta.dot(axis)) - door.half + .14)
			var reach := Vector2(delta.cross(axis), side * 2.6).length()
			openness = 1. - smoothstep(.91, 2.34, reach)
		for point in _last_people:
			if openness >= 1.:
				break
			var dist := hinge.distance_squared_to(point)
			if dist < 3.61:
				openness = maxf(openness, 1. - smoothstep(.83, 1.9, sqrt(dist)))
		if door.state[1] != openness:
			door.state[1] = openness
			for side_material in door.faces:
				side_material.set_shader_parameter("openness", openness)
