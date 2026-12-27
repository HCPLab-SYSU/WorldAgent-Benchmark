extends Control
## The line down the spine denotes chronology. Only explicit public references
## attach a second strand; a clue with no parents never gets an invented link.

const INK := Color("0e2027")
const BRASS := Color("947444")
const JADE := Color("77c6bb")
const GOLD := Color("ebc789")
var rows: Array = []
var buttons: Array = []
var selected := ""
var causal := false
var column: VBoxContainer
var first := 0
var stop := 0
var offsets := {}
var edges := []


func _ready():
	custom_minimum_size.x = 88
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size_flags_vertical = Control.SIZE_FILL
	column.sort_children.connect(layout)
	resized.connect(queue_redraw)


func show_selection(key: String):
	selected = key
	queue_redraw()


func layout():
	offsets.clear()
	edges.clear()
	queue_redraw()
	if buttons.size() != rows.size():
		return
	for i in rows.size():
		var node = buttons[i]
		offsets[rows[i].key] = node.position.y + node.size.y / 2.
	for row in rows:
		for parent in row.parents:
			if offsets.has(parent.key):
				edges.append([parent.key, row.key, offsets[parent.key], offsets[row.key]])


func _draw():
	if not rows or offsets.size() != rows.size() or first >= stop or stop > rows.size():
		return
	var spine = size.x - 16
	var top = offsets[rows[first].key] - 36
	var bottom = offsets[rows[stop-1].key] + 36
	if not causal:
		draw_line(Vector2(spine, offsets[rows[0].key]), Vector2(spine, offsets[rows[-1].key]), BRASS, 1.5, true)
	for lit in [false, true]:
		if not causal and not lit:
			continue
		var lane = 0
		for item in edges:
			if (item[0] == selected or item[1] == selected) != lit:
				continue
			# A long citation can cross the viewport with both endpoints outside it.
			if maxf(item[2], item[3]) >= top and minf(item[2], item[3]) <= bottom:
				_strand(spine, item[2], item[3], 13. + float(lane % 6) * 8., lit)
			lane += 1
	for i in range(first, stop):
		var row = rows[i]
		var point = Vector2(spine, offsets[row.key])
		var hot = row.key == selected
		if row.side:
			var start = point - Vector2(0, 23)
			draw_polyline(PackedVector2Array([start, start + Vector2(14, 14), point + Vector2(14, 0)]), JADE, 2., true)
		var color = GOLD if hot else (JADE if row.side else Color("c6a065"))
		draw_line(point, point + Vector2(16., 0.), color, 1.4, true)
		if hot:
			draw_circle(point, 13, INK)
			draw_arc(point, 12, 0, TAU, 32, GOLD, 1.25, true)
		if row.choice or row.major:
			var radius = 7. if hot else 6.
			draw_colored_polygon(PackedVector2Array([point+Vector2.UP*radius, point+Vector2.RIGHT*radius,
				point+Vector2.DOWN*radius, point+Vector2.LEFT*radius]), color)
		else:
			draw_circle(point, 5.0, color, true, -1., true)
			if not hot:
				draw_circle(point, 3.0, INK)


func _strand(x: float, start: float, end: float, lane: float, lit: bool):
	var direction = signf(end-start)
	var color = JADE if lit else Color("5d958c85")
	var bend = 8.
	var path = PackedVector2Array([Vector2(x, start), Vector2(lane+bend, start)])
	for i in range(1, 8):
		var angle = PI * .5 * i / 7.
		path.append(Vector2(lane+bend*(1.-sin(angle)), start+direction*bend*(1.-cos(angle))))
	for i in range(0, 8):
		var angle = PI * .5 * i / 7.
		path.append(Vector2(lane+bend*(1.-cos(angle)), end-direction*bend*(1.-sin(angle))))
	path.append(Vector2(x, end))
	draw_polyline(path, color, 2. if lit else 1.3, true)
	if lit:
		var tip = Vector2(x-15, end)
		draw_colored_polygon(PackedVector2Array([tip, tip-Vector2(7.,5.), tip-Vector2(7.,-5.)]), color)
