extends Control
## A brass clock seal, fixed at the ninth hour on the title card.
const GOLD = Color("edcc8e")
const EDGE = Color("a58651")

func _ready() -> void:
	mouse_filter = MOUSE_FILTER_IGNORE
	custom_minimum_size.y = 124

func _diamond(center: Vector2, half_size: float) -> void:
	var square = PackedVector2Array()
	for direction in [Vector2.UP, Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT]:
		square.append(center + direction * half_size)
	draw_colored_polygon(square, GOLD)

func _draw() -> void:
	var c = size * 0.5
	var r = 53.0
	for side in [-1, 1]:
		var u = Vector2(side, 0)
		draw_line(c + u * (r + 13.), c + u * 188., EDGE, 1., true)
		for y in [-1, 1]:
			draw_line(c + u * (r + 25.), c + u * 105. + Vector2(0, y * 5.), EDGE, 1., true)
		_diamond(c + u * 143., 3.)
		_diamond(c + u * (r + 13.), 4.)
		_diamond(c + u * 188., 2.)
	draw_circle(c, r, Color("0c2127"))
	for radius in [r, r - 4., r - 15.]:
		draw_arc(c, radius, 0, TAU, 104, EDGE, 1.1, true)
	for minute in range(60):
		var v = Vector2.UP.rotated(minute * TAU / 60.0)
		var hour_mark = minute % 5 == 0
		draw_line(c + (r - 7.) * v, c + (r - (13. if hour_mark else 9.)) * v,
			GOLD if hour_mark else EDGE, 2.5 if hour_mark else 1., true)
	for v in [Vector2.UP, Vector2.LEFT]:
		var h = 33. if v == Vector2.UP else 27.
		draw_line(c - v * 6., c + v * h, GOLD, 2.4, true)
		_diamond(c + v * (h - 4.), 3.25)
	draw_circle(c, 5.5, EDGE)
	draw_circle(c, 2.5, GOLD)
	for direction in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
		_diamond(c + direction * r, 4.)
