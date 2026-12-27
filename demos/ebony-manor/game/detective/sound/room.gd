extends RefCounted
## The listener follows the camera's subject rather than the distant lens.
## Beds take their distance and direction from the actual scene. The public
## room id determines attenuation through walls, not who else might be there.
const Acoustics = preload("res://audio/acoustics.gd")
const EstateSfx = preload("res://audio/sound.gd")
# Window air, motor through walls, buried tick, reflection level, motor bearing.
const SPACE := {
	"H": [.20, .14, 1., .245, -.54], "S": [.13, .06, .21, .1, -.32],
	"B": [.11, .21, .17, .08, -.38], "M": [.17, .04, .06, .13, -.71],
	"R": [.24, 1., .04, .32, .22], "G": [.93, .08, .0, .035, .56],
	"K": [.19, .18, .12, .15, -.22], "D": [.15, .09, .37, .23, -.41],
	"C": [.24, .12, .24, .36, -.80], "I": [.12, .05, .07, .1, -.54],
	"A": [.13, .05, .08, .08, -.43], "T": [.26, .04, .05, .13, -.37],
	"Y": [.89, .28, .01, .09, .42], "W": [.46, .19, .0, .11, .79]
}
const FLOOR := {"rug": .16, "oak": .24, "stone": .28, "drift": .21}
var _game
var _windows: Dictionary
var _ear := Vector3(0., 1.1, 0.)
var _right := Vector3.RIGHT
var _mix
var director


func setup(game, mixer):
	_game = game
	_mix = mixer
	_windows = Acoustics.windows()


func actor(role: String) -> Vector3:
	if not is_instance_valid(_game) or not "cast" in _game:
		return Vector3.INF
	var node = _game.cast.nodes.get(role)
	if is_instance_valid(node) and node.is_inside_tree() and node.is_visible_in_tree():
		return node.global_position + Vector3.UP * 1.1
	return Vector3.INF


func place():
	var camera = director.camera if is_instance_valid(director) and "camera" in director else null
	if is_instance_valid(camera) and camera.is_inside_tree():
		_right = camera.global_basis.x.normalized()
		var ear = camera.get_meta("ear", Vector3.INF)
		if ear is Vector3 and ear.is_finite():
			_ear = ear
			return
	var body := actor("detective")
	if body.is_finite():
		_ear = body


func pan(point: Vector3, fallback: float = .0) -> float:
	if not point.is_finite():
		return fallback
	var v := point - _ear
	return .87 * v.dot(_right) / maxf(v.length(), 1.25)


func distance(point: Vector3, drop: float = .045) -> float:
	if not point.is_finite():
		return 1.
	return 1. / (1. + point.distance_squared_to(_ear) * drop)


func _window(zone: String) -> Vector3:
	var nearest := Vector3.INF
	for glass: Vector3 in _windows.get(zone, []):
		if _ear.distance_squared_to(glass) < _ear.distance_squared_to(nearest):
			nearest = glass
	return nearest


func tick(frame: Dictionary, exterior: bool, departure: bool, focus: bool, level: float, dt: float):
	place()
	var room: String = "G" if exterior else frame.room
	var space: Array = SPACE.get(room, SPACE.H)
	var outside: bool = room in ["G", "Y"]
	var air := .34 if not frame.storm_clear else .11
	if departure:
		air = .08
	elif exterior:
		air = .24
	var breeze: float = air * space[0] * level
	var pane := _window(Acoustics.room(_ear))
	var sash := .45 + .55 * distance(pane, .044)
	_mix.echo(space[3], dt)
	_mix.bed("wind", breeze * .61, 0., 14000. if outside else 1580., dt)
	_mix.bed("snow", breeze * sash * .69, pan(pane, -.32), 15200. if outside else 5700., dt)
	var motor := EstateSfx.ENGINE
	var engine := .0
	if frame.lights and not exterior:
		engine = space[1] * (.082 + distance(motor) * .145) * level
	_mix.bed("motor", engine, pan(motor, space[4]), 12800. if room == "R" else 1100., dt)
	var hearth := EstateSfx.HALL_FIRE if room == "H" else EstateSfx.STUDY_FIRE
	var fire := .265 * distance(hearth) * level if room in ["H", "S"] else .0
	_mix.bed("fire", fire, pan(hearth), 10800., dt)
	var clock := EstateSfx.HALL_CLOCK
	var tick_spl: float = space[2] * (.063 + .098 * distance(clock)) * level
	_mix.bed("clock", tick_spl * (1.65 if focus else 1.), pan(clock), 14000. if room == "H" else 1700., dt)


func step(role: String, point: Vector3, index: int, level: float):
	if not point.is_finite() or _ear.distance_squared_to(point) > 225.:
		return
	var floor_id := Acoustics.surface(point, Acoustics.room(point))
	var variant := absi(role.hash()) + index
	var gain := distance(point, .036) * level
	if Acoustics.room(point) != Acoustics.room(_ear):
		gain *= .4
	var file := "res://audio/%s%d.ogg" % [floor_id, variant % 4]
	_mix.strike(file, gain * FLOOR[floor_id], pan(point), .954 + .012 * ((variant * 7) % 9), "movement")

