extends Control
## Known appointments only. No offstage events, deadlines or future results.
const START = Color("96aea8")
const MARK = Color("e8c686")
const DIM = Color("4a6664")
const LIT = Color("8cd1be")
const KNOTS = {0: "抵庄", 150: "交班", 180: "约见", 360: "午夜"}
var roman: Font
var sans: Font
var now := 0
var target := 0


func configure(u, minute: int, end: int) -> void:
	custom_minimum_size = Vector2(430., 88.)
	mouse_filter = MOUSE_FILTER_IGNORE
	roman = u.roman
	sans = u.sans
	now = minute
	target = mini(end, 360)


func _x(minute: int) -> float:
	return lerpf(23., size.x - 23., minute / 360.)


func _draw() -> void:
	if not roman or not sans:
		return
	var y := 44.
	var a := Vector2(_x(now), y)
	var b := Vector2(_x(target), y)
	draw_line(Vector2(_x(0), y), Vector2(_x(360), y), DIM, 2., true)
	draw_line(Vector2(_x(0), y), a, START, 2., true)
	for minute in range(0, 361, 10):
		var major := minute % 60 == 0
		var r := 6. if major else 3.
		var center := Vector2(_x(minute), y)
		draw_line(center - Vector2(0, r), center + Vector2(0, r), START if major else DIM, 1., true)
	for minute in KNOTS:
		var x := _x(minute)
		var past: bool = now > minute
		var crossing: bool = now < minute and minute <= target
		var tint := MARK if crossing else (START if past else Color("e5dac6"))
		# The half-hour change of guard is close to the nine o'clock bell.
		var offset := 9. if minute == 180 else (-9. if minute == 150 else 0.)
		var label := "%02d:%02d" % [18 + int(minute / 60), minute % 60]
		var left := x + offset - 28.
		draw_string(roman, Vector2(left, 21.), label, HORIZONTAL_ALIGNMENT_CENTER, 56, 17, tint)
		draw_line(Vector2(x + offset, 26.), Vector2(x, y - 6.), tint, 1., true)
		draw_circle(Vector2(x, y), 3.8, tint, true, -1., true)
		draw_string(sans, Vector2(left, 73.), KNOTS[minute], HORIZONTAL_ALIGNMENT_CENTER, 56, 16, tint)
	draw_line(a, b, LIT, 5., true)
	draw_circle(a, 6., Color("102028"), true, -1., true)
	draw_circle(a, 5., LIT, false, 2., true)
	var diamond := PackedVector2Array([b + Vector2.UP * 7., b + Vector2.RIGHT * 6.,
		b + Vector2.DOWN * 7., b + Vector2.LEFT * 6.])
	draw_colored_polygon(diamond, MARK)
