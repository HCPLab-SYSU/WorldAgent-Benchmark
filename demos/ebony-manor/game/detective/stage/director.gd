extends Node3D
## Stage two owns a lens and pose clock, not the observation transport.
## Only a public frame can change rooms or call someone into a scene.
const Blocking = preload("blocking.gd")
const Venues = preload("venues.gd")
const Acting = preload("ensemble.gd")
const Photography = preload("photography.gd")
const Markers = preload("targets.gd")
const Dressing = preload("res://detective/scenery/set_dressing.gd")
const Clock = preload("res://manor/clockwork.gd")

signal footstep(role: String, point: Vector3)
signal door(room: String)

var game
var frame := {}
var room := ""
var camera: Camera3D
var dressing := Dressing.new()
var block := Blocking.new()
var lens := Photography.new()
var ensemble := Acting.new()
var targets := Markers.new()
var active := false
var _ready_stage := false
var _ui := ""
var _beat := {}
var _elapsed := .0
var _mouth := -1.
var _paused := false
var _drag := false
var _ring := MeshInstance3D.new()
var _cursor_time := .0
var _visible := true
var _last_action := {}
var _approach_state := {}


func setup(master) -> void:
	if game:
		return
	game = master
	hide()
	add_child(dressing)
	dressing.hide()
	lens.setup(self, block)
	camera = lens.camera
	targets.setup(block, dressing, camera)
	block.footstep.connect(footstep.emit)
	_pointer_setup()


func enter(data: Dictionary) -> void:
	if not game or not data.get("room", "") in Venues.ROOMS:
		return
	if not _ready_stage:
		block.setup(game.stage)
		ensemble.setup(self, game.cast)
		lens.hands = ensemble.hand
		dressing.setup(game)
		_ready_stage = true
	if active:
		leave()
	_visible = game.stage.visible
	active = true
	game.stage.show()
	show()
	ensemble.enter()
	camera.current = true
	update_frame(data)


func update_frame(data: Dictionary) -> void:
	var next: String = data.get("room", "")
	if not next in Venues.ROOMS:
		return
	if not active:
		enter(data)
		return
	var prev := frame
	var history = data.get("history", [])
	var command: String = history[-1].get("action", "") if history else ""
	var follow: bool = (
		not prev.is_empty() and prev.get("run_id") == data.get("run_id")
		and int(data.get("revision", 0)) == int(prev.get("revision", 0)) + 1
	)
	_last_action = {}
	if follow:
		for a in prev.get("actions", []):
			if a.id == command:
				_last_action = a
				break
	if next != room or not follow:
		lens.set_room(next)
	if room != next and follow and command.begins_with("move:"):
		door.emit(next)
	room = next
	_approach_state.clear()
	frame = data
	_mouth = -1.
	_elapsed = .0
	_paused = false
	_drag = false
	_beat = {}
	_ring.hide()
	dressing.update_frame(frame)
	block.install(frame, prev, dressing.blockers(), lens.yaw)
	lens.sight.install(game.stage, dressing._current, room)
	ensemble.observe(frame)
	ensemble.line({})
	lens.line({}, {})
	targets.update(frame)
	if _last_action and command not in Markers.NON_SPATIAL and not command.begins_with("move:"):
		var person: String = _last_action.get("target", "")
		block.approach(targets.object_for(_last_action), person, lens.yaw)
	_sample(.0)


func play_beat(beat: Dictionary) -> void:
	if not active:
		return
	_beat = beat
	_elapsed = .0
	_paused = false
	_mouth = -1.
	_drag = false
	var focus := targets.for_line(beat, frame)
	block.line(beat, focus, lens.yaw)
	ensemble.line(beat)
	dressing.play_beat(beat)
	lens.line(beat, dressing.insert_view())
	_sample(.0)


func closeup() -> bool:
	return active and (not dressing.insert_view().is_empty() or lens._shot == "owner")


func pause_beat(value: bool) -> void:
	_paused = value
	_drag = false


func set_mouth(gain: float) -> void:
	_mouth = clampf(gain, -1., 1.)


func set_ui_mode(mode: String) -> void:
	if mode == _ui and not (mode == "short_result" and _beat.is_empty()):
		return
	_drag = false
	_approach_state.clear()
	if active and _ui == "short_result":
		play_beat({})
	_ui = mode
	if active and _ui == "short_result" and not frame.get("campaign", false):
		var last: Dictionary = frame.get("last", {})
		var role: String = last.get("speaker", "")
		var action: String = _last_action.get("id", "")
		var gesture := "nod"
		if action.begins_with("show:") or action in ["collect", "request_witness"]:
			gesture = "offer"
		if action.begins_with("inspect:") or action in ["refuel", "search", "take_portable"]:
			gesture = "inspect"
		play_beat({
			"speaker":role, "text":last.get("text",""), "duration":4.7,
			"gesture":gesture, "target":_last_action.get("target", ""),
			"mood":"guarded" if last.get("success", true) else "sad",
			"shot":"detail" if gesture == "inspect" else ("two" if block.live(role) else "wide"),
		})


func anticipate(command: String) -> void:
	# While the private rules are being written, only approach objects or
	# people that are already public in this room. Do not imply success.
	if not active or command in Markers.NON_SPATIAL or not _beat.is_empty():
		return
	for action in frame.get("actions", []):
		if command != action.id:
			continue
		var subject: String = action.get("target", "")
		var point: Vector3 = targets.object_for(action)
		if point.is_finite():
			for role in block.tracks:
				var actor: Blocking.Track = block.tracks[role]
				_approach_state[role] = [
					actor.point, actor.yaw_target, actor.yaw, actor.height,
					actor.distance, actor.walked,
				]
			block.approach(point, subject, lens.yaw)
		return


func cancel_anticipation() -> void:
	if not active or _approach_state.is_empty():
		return
	for role in _approach_state:
		var old: Array = _approach_state[role]
		var actor: Blocking.Track = block.tracks[role]
		actor.point = old[0]
		actor.yaw_target = old[1]
		actor.yaw = old[2]
		actor.height = old[3]
		# A cancelled approach restores the foot phase as well as the mark.
		actor.distance = old[4]
		actor.walked = old[5]
		actor.path.clear()
		actor.speed = .0
		actor.walk = .0
		actor.turn = .0
	_approach_state.clear()
	block.tick(.0, Vector2.ZERO, lens.yaw, false)
	_sample(.0)


func tick(dt: float) -> void:
	if not active or _paused or (_approach_state.is_empty() and _ui not in ["", "field", "film", "short_result"]):
		return
	if game.get("unfocused") and game.prefs.pause_away:
		return
	dt = clampf(dt, .0, .0833)
	var input := Vector2.ZERO
	var fast := false
	if _ui == "field" and _beat.is_empty() and _approach_state.is_empty() and DisplayServer.get_name() != "headless":
		input = Vector2(
			float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A)),
			float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
		).limit_length()
		fast = Input.is_key_pressed(KEY_SHIFT)
	block.tick(dt, input, lens.yaw, fast)
	_elapsed += dt
	_sample(dt)


func _sample(dt: float) -> void:
	# Solve the glove first, so the insert is framed from this very sample.
	var poses := ensemble.frame(block, _beat, _elapsed, _mouth, frame)
	var view := lens.tick(_beat, _elapsed, dt)
	var daylight := .43 - .25 * smoothstep(.0, 148., float(frame.get("time", 0)))
	view.daylight = daylight
	view.ambience = block.seconds
	var world := {
		"poses":poses, "time":(1080. + float(frame.get("time", 0))) * 60. - Clock.START,
		"powered":frame.get("lights", true), "storm":not frame.get("storm_clear", false)
	}
	var beauty: bool = not _beat.is_empty() and not _beat.get("exterior", false)
	var detail := not dressing.insert_view().is_empty()
	game.cast.visible = not detail and not _beat.get("exterior", false)
	lens.protect_foreground(game.cast)
	ensemble.hand.visible = game.cast.visible and game.cast.nodes.detective.visible
	game.stage.reveal(camera, world, view)
	ensemble.lights(camera, block, world.powered, beauty and not detail)
	dressing.tick(dt)
	_pointer_update(dt)


func hotspots() -> Array:
	return targets.hotspots() if active and _beat.is_empty() else []


func pick(pixel: Vector2, include_markers := true) -> String:
	return targets.pick(pixel, game, include_markers) if active and _beat.is_empty() else ""


func walk_to(pixel: Vector2) -> bool:
	if not active or not _beat.is_empty():
		return false
	var hit = Plane(Vector3.UP, .02).intersects_ray(camera.project_ray_origin(pixel), camera.project_ray_normal(pixel))
	if hit != null and block.walk_to(Vector2(hit.x, hit.z)):
		_cursor_time = .0
		return true
	return false


func rotate_camera(direction: int) -> void:
	if active:
		lens.rotate(direction * PI * .25)


func reset_camera() -> void:
	if active:
		lens.reset()


func handle_input(event: InputEvent) -> bool:
	if not active or _ui != "field" or not _beat.is_empty():
		return false
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			_drag = event.pressed
			return true
		if event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			lens.magnify(-1. if event.button_index == MOUSE_BUTTON_WHEEL_UP else 1.)
			return true
	elif event is InputEventMouseMotion and _drag:
		_drag = bool(event.button_mask & MOUSE_BUTTON_MASK_RIGHT)
		if _drag:
			lens.rotate(-event.relative.x * .0051, event.relative.y * .0038)
			return true
	return false


func _pointer_setup() -> void:
	var rim := TorusMesh.new()
	rim.inner_radius = .178
	rim.outer_radius = .192
	rim.rings = 42
	rim.ring_segments = 6
	var silk := StandardMaterial3D.new()
	silk.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	silk.albedo_color = Color("f4d798")
	_ring.mesh = rim
	_ring.material_override = silk
	_ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_ring)
	_ring.hide()


func _pointer_update(dt: float) -> void:
	var p := block.field_target
	_ring.visible = p.is_finite() and _beat.is_empty() and _ui == "field"
	if _ring.visible:
		_cursor_time += dt
		_ring.position = Vector3(p.x, block.venue.floor_y(p) + .037, p.y)
		_ring.scale = Vector3.ONE * (.95 + .131 * sin(_cursor_time * 5.4))


func leave() -> void:
	if not active:
		return
	active = false
	_approach_state.clear()
	_drag = false
	_ring.hide()
	dressing.leave()
	ensemble.leave()
	lens.release()
	game.rig.lens.current = true
	game.stage.visible = _visible
	block.clear()
	targets.rows.clear()
	frame = {}
	room = ""
	_ui = ""
	_beat = {}
	_last_action = {}
	hide()
