extends Node3D
## The right hand keeps its travelling case. A second item is gripped at
## the same left glove anchor used by the original manuscript handover.
const Drawer = preload("res://detective/scenery/cabinet.gd")
const Pocket = preload("pocket_props.gd")
const Grip = preload("res://cinema/episodes/handover.gd")
const Eyes = preload("res://actors/attention.gd")
# Rest-space supports on the left glove. ROY sits inside the fist.
const PALM := Vector3(.26839444, .810525, .05567535)
const KNUCKLE := Vector3(.32669, .76572, .04721)
const RIM_TOP := .321 + .036 * 1.067
var _solver := Grip.new()
var _paper := Drawer.new()
var _logbook := Drawer.new()
var _watch := Drawer.new()
var _lantern := Drawer.new()
var _glow := OmniLight3D.new()
var _hour: Node3D
var _minute: Node3D
var _visible: Node3D
var _cast


func setup(cast) -> void:
	_cast = cast
	add_child(_solver)
	for item in [_paper, _logbook, _watch, _lantern]:
		add_child(item)
		item.hide()
	Pocket.letter(_paper)
	Pocket.notebook(_logbook)
	# Stowed on the page edge under two leather loops. Both hands are
	# occupied: this is a check of the notebook, never a writing animation.
	_logbook.nib(Vector3(.191, .039, -.106), -PI * .5)
	for z in [-.068, .034]:
		_logbook.box(Vector3(.191, .045, z), Vector3(.021, .003, .015), Drawer.WINE)
		for x in [.182, .200]:
			_logbook.box(Vector3(x, .039, z), Vector3(.003, .012, .015), Drawer.WINE)
	_lantern.lantern(Vector3.ZERO)
	_glow.light_color = Color("ffd394")
	_glow.light_energy = .71
	_glow.omni_range = 2.87
	_glow.light_specular = .18
	_glow.light_volumetric_fog_energy = .09
	_glow.position = Vector3(0., .158, 0.)
	_lantern.add_child(_glow)
	_timepiece()
	for item in [_paper, _logbook, _watch, _lantern]:
		item.bake()


func _timepiece() -> void:
	Pocket.watch(_watch)
	_hour = _watch.pivot("Hour", Vector3.UP * .0107)
	_minute = _watch.pivot("Minute", Vector3.UP * .013)
	Pocket.needle(_hour, true)
	Pocket.needle(_minute, false)


func _select(line: Dictionary, frame: Dictionary) -> Node3D:
	if frame.get("lamp") == "held":
		return _lantern
	if line.get("speaker") != "detective":
		return null
	var phrase: String = line.get("text", "")
	if "怀表" in phrase or "表放回" in phrase or "对表" in phrase or "表上" in phrase:
		return _watch
	match line.get("gesture"):
		"write": return _logbook
		"read": return _paper
		"offer":
			for word in ["信","纸","单","签","卡","字","据","笔记","抄件"]:
				if word in phrase:
					return _paper
	return null


func _show_item(item: Node3D) -> void:
	if _visible == item:
		return
	if _visible:
		_visible.hide()
	_visible = item
	if item:
		item.show()


func sample(line: Dictionary, frame: Dictionary, age: float, seconds: float) -> void:
	var item := _select(line, frame)
	_show_item(item)
	if not item:
		return
	var rig = _cast.gait
	var sk: Skeleton3D = rig._sk
	var actor: Node3D = _cast.nodes.detective
	var reading: bool = item != _lantern and line.get("gesture", "") != "offer"
	var span := float(line.get("duration", 4.))
	var raise := smoothstep(.02, .64, age) * smoothstep(.03, .59, span - age)
	var pulse := sin(seconds * 1.93)
	var scan := smoothstep(.81, 1.84, age) * smoothstep(.51, .94, span - age)
	var wrist := Vector3(.278, .917, .328)
	var local := Vector3(.186, 1.271 + .006 * pulse, .451)
	var angle := .917
	var grip := Vector3(.068, .0, -.078)
	var scale_ := 1.
	if item == _lantern:
		angle = .0
		wrist = Vector3(.356, .955 + pulse * .012, .327)
		local = wrist
		grip = Vector3.UP * RIM_TOP
		raise = 1.
	elif item == _watch:
		local = Vector3(.144, 1.306 + pulse * .007, .393)
		grip = Vector3(.013, -.0065, -.006)
		# Twelve is local +Z; clockwise runs towards -X from above.
		var minute := 18. * 60. + float(frame.get("time", 0.))
		_hour.rotation.y = -TAU * fposmod(minute, 720.) / 720.
		_minute.rotation.y = -TAU * fposmod(minute, 60.) / 60.
	elif item == _logbook:
		grip = Vector3(.155, .0, -.068)
		scale_ = .61
		angle = .56
		# Bring the open spread across the body as the gaze changes page.
		local.x += .026 * scan
		local.y += .014 * scan
	elif not reading:
		local = Vector3(.18, 1.226 + .009 * pulse, .605)
		angle = .169
	var ray := actor.global_basis.orthonormalized()
	var orientation := ray * Basis.from_euler(Vector3(-angle * raise, -.145, -.07 * pulse))
	var target := actor.to_global(wrist.lerp(local, raise))
	_solver._saved.clear()
	_solver._arm(sk, rig._l_shoulder, rig._l_forearm, Grip.ROY, target, orientation.y, Vector3.LEFT, 1.)
	# Solve to a reachable wrist first, then place the prop at the resulting
	# fingertip rather than the requested point when the arm is fully extended.
	var hand := sk.global_transform * sk.get_bone_global_pose(rig._l_forearm) * sk.get_bone_global_rest(rig._l_forearm).affine_inverse()
	var touch: Vector3
	if item == _lantern:
		# Let the lamp hang vertically even when the wrist rolls.
		orientation = ray * Basis(Vector3.UP, -.145)
		touch = hand * KNUCKLE
	else:
		# Pivot the underside onto the supporting plane of the posed glove.
		var normal := -hand.basis.x.normalized()
		orientation = Basis(Quaternion(orientation.y, normal)) * orientation
		touch = hand * PALM
	var basis_ := orientation.scaled(Vector3.ONE * scale_)
	item.global_transform = Transform3D(basis_, touch - basis_ * grip)
	if reading:
		var attention := item.global_position
		if item == _logbook:
			attention = item.to_global(Vector3(lerpf(.094, -.094, scan), .034, .0))
		elif item == _paper:
			attention = item.to_global(Vector3(.0, .002, lerpf(.056, -.044, scan)))
		_solver._look(sk, rig._head, attention, raise * .87, Eyes.EYES.detective)


# Called after the current pose has solved the wrist. Use the real item,
# including the lantern override, not a second guess based on dialogue text.
func inspection() -> Dictionary:
	if not _visible or _visible == _lantern:
		return {}
	var watch := _visible == _watch
	var surface := .010 if watch else (.034 if _visible == _logbook else .002)
	var actor: Node3D = _cast.nodes.detective
	return {
		"aim":_visible.to_global(Vector3.UP * surface),
		"normal":_visible.global_basis.y.normalized(),
		"body":actor.global_basis.orthonormalized(),
		"height":.235 if watch else (.52 if _visible == _logbook else .51),
	}


func release() -> void:
	_show_item(null)
	_solver._saved.clear()
