extends Control
## Brass pocket watch. Both hands show the proposed time, never advance world time.
signal adjusted(minute: int)

const NUMERALS = ["XII", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI"]
const METAL = Color("c39249")
const GOLD = Color("f8d494")
const DIAL = Color("f2dfbc")
const STROKE = Color("47301f")
const BLUE = Color("113b43")
const COPPER = Color("904631")
var roman: Font
var start := 0
var target := 0
var _drag := false
var _last_angle := 0.
var _drag_time := 0.


func configure(face: Font, minute: int, diameter: float, interactive := false) -> void:
	roman = face
	start = minute
	target = minute
	custom_minimum_size = Vector2(diameter, diameter)
	mouse_filter = MOUSE_FILTER_STOP if interactive else MOUSE_FILTER_IGNORE
	if interactive:
		mouse_default_cursor_shape = CURSOR_DRAG
		tooltip_text = "拖动分针，可以逐分钟调整等待时刻。"


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index != MOUSE_BUTTON_LEFT:
			return
		_drag = event.pressed
		if _drag:
			var axis: Vector2 = event.position - size * .5
			var radius := minf(size.x, size.y) * .48
			if axis.length() < radius * .12 or axis.length() > radius:
				_drag = false
				return
			_last_angle = axis.angle()
			var offset := angle_difference(TAU * target / 60., _last_angle + PI / 2.)
			_set_time(target + offset * 60. / TAU)
		accept_event()
	if event is InputEventMouseMotion and _drag:
		if not (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
			_drag = false
			return
		var axis: Vector2 = event.position - size * .5
		if axis.length() < minf(size.x, size.y) * .065:
			return
		var angle := axis.angle()
		_set_time(_drag_time + angle_difference(_last_angle, angle) * 60. / TAU)
		_last_angle = angle
		accept_event()


func _set_time(minute: float) -> void:
	_drag_time = clampf(minute, start + 1, 360)
	adjusted.emit(roundi(_drag_time))


func show_time(minute: int) -> void:
	target = minute
	queue_redraw()


func _ring(p: Vector2, radius: float, color: Color, width := 1.) -> void:
	draw_arc(p, radius, 0., TAU, 156, color, width, true)


func _draw() -> void:
	var c := size * .5
	var r := minf(size.x, size.y) * .465
	if r < 60. or not roman:
		return
	draw_circle(c + Vector2(3, 7), r * 1.025, Color("00000046"), true, -1, true)
	for ring in [[1., STROKE], [.991, GOLD], [.98, METAL], [.955, STROKE], [.942, BLUE],
			[.91, GOLD], [.901, STROKE], [.884, Color("dfbd84")], [.845, DIAL]]:
		draw_circle(c, r * ring[0], ring[1], true, -1, true)
	for i in 96:
		var axis := Vector2.UP.rotated(i * TAU / 96.)
		draw_line(c + axis * r * .963, c + axis * r * .976, GOLD if i % 2 else STROKE, 1., true)
	_ring(c, r * .858, STROKE)
	_ring(c, r * .701, METAL)
	_ring(c, r * .501, METAL)
	_ring(c, r * .483, Color("af753877"))
	for i in 60:
		var axis := Vector2.UP.rotated(i * TAU / 60.)
		var major := i % 5 == 0
		draw_line(c + axis * r * (.741 if major else .786), c + axis * r * .83,
			STROKE, 2.35 if major else 1., true)
		if major:
			var at := c + axis * r * .61
			var text: String = NUMERALS[i / 5]
			var fs := roundi(r * .142)
			var pos := at + Vector2(0., (roman.get_ascent(fs) - roman.get_descent(fs)) * .5)
			draw_string(roman, pos - Vector2(r * .2, 0.), text, HORIZONTAL_ALIGNMENT_CENTER, r * .4, fs, STROKE)
			draw_circle(c + axis * r * .449, r * .011, METAL, true, -1, true)
	# Engraved quatrefoil, visible between the two hands.
	for q in 4:
		_ring(c + Vector2.UP.rotated(PI * .5 * q) * r * .155, r * .149, Color("b58b5750"))
	if target > start:
		var a := TAU * (start + 360) / 720. - PI * .5
		var b := TAU * (target + 360) / 720. - PI * .5
		draw_arc(c, r * .924, a, b, 80, GOLD, r * .024, true)
		draw_circle(c + Vector2.from_angle(a) * r * .924, r * .022, GOLD, true, -1, true)
		draw_circle(c + Vector2.from_angle(b) * r * .924, r * .03, GOLD, true, -1, true)
	_hand(c, TAU * (target + 360) / 720., r * .547, r * .052, BLUE)
	_hand(c, TAU * target / 60., r * .812, r * .035, COPPER)
	draw_circle(c, r * .065, STROKE, true, -1, true)
	draw_circle(c, r * .043, GOLD, true, -1, true)
	draw_circle(c, r * .025, BLUE, true, -1, true)


func _hand(c: Vector2, angle: float, length: float, width: float, color: Color) -> void:
	var axis := Vector2.UP.rotated(angle)
	var side := Vector2.RIGHT.rotated(angle) * width
	var a := c + axis * length * .19
	var b := c + axis * length * .76
	var tip := c + axis * length
	var tail := c - axis * length * .23
	var contour := PackedVector2Array([tail, a - side * .42, b - side, tip, b + side, a + side * .42, tail])
	draw_colored_polygon(contour, color)
	draw_polyline(contour, color, 1., true)
	draw_line(a, b + axis * length * .09, GOLD, 1., true)
