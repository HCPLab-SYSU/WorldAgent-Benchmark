extends SceneTree
## Independent dial readings against fixed clock-face indices. The hour
## hand must move between hours, including through the midnight wrap.
const Cast = preload("res://actors/cast.gd")
const Hands = preload("res://detective/stage/handwork.gd")
const Lens = preload("res://detective/stage/photography.gd")
const Blocking = preload("res://detective/stage/blocking.gd")
const READINGS := [
	[0, 30., 0.],           # 18:00
	[17, 31.416666667, 17.], # 18:17
	[225, 48.75, 45.],       # 21:45
	[359, 59.916666667, 59.],# 23:59
	[360, 0., 0.],           # 00:00
	[375, 1.25, 15.],        # 00:15
]
var failures := 0


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1600, 900)
	viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED
	root.add_child(viewport)
	var stage := Node3D.new()
	viewport.add_child(stage)
	var cast := Cast.new()
	stage.add_child(cast)
	cast.add_actor("detective")
	var hands := Hands.new()
	stage.add_child(hands)
	hands.setup(cast)
	if not hands._hour or not hands._minute:
		printerr("Watch assembly failed")
		viewport.free()
		quit(1)
		return
	var block := Blocking.new()
	block.speaker = "detective"
	var lens := Lens.new()
	lens.setup(stage, block)
	lens.hands = hands
	lens._focus = "detective"
	lens._shot = "two"
	var beat := {"speaker":"detective", "gesture":"inspect", "text":"怀表", "duration":4.}
	for sample in READINGS:
		cast.gait.sample(.0, .0, 1.)
		hands.sample(beat, {"time":sample[0]}, 1., 1.)
		if lens._hand_view("hall", beat, 1.).is_empty():
			printerr("No watch insert ", sample[0])
			failures += 1
			continue
		_pointer(lens.camera, hands._watch, hands._hour, sample[1], .021)
		_pointer(lens.camera, hands._watch, hands._minute, sample[2], .031)
		var top := lens.camera.unproject_position(hands._watch.to_global(Vector3(0., .009, .033)))
		var three := lens.camera.unproject_position(hands._watch.to_global(Vector3(-.033, .009, 0.)))
		var center := lens.camera.unproject_position(hands._watch.to_global(Vector3.UP * .009))
		if top.y >= center.y or three.x <= center.x:
			printerr("Reversed dial")
			failures += 1
	viewport.free()
	print("DIAL failures ", failures)
	quit(1 if failures else 0)


func _pointer(camera: Camera3D, face: Node3D, needle: Node3D, index: float, length: float) -> void:
	var angle := deg_to_rad(index * 6.)
	var expected := face.to_global(Vector3(-sin(angle) * length, needle.position.y, cos(angle) * length))
	var actual := needle.to_global(Vector3.BACK * length)
	var pixels := camera.unproject_position(expected).distance_to(camera.unproject_position(actual))
	if pixels > .25 or actual.distance_to(expected) > .00005:
		printerr("Incorrect hand ", needle.name, " index ", index, " projection ", pixels)
		failures += 1
