extends Control
## Draw below the text of a paper panel. The mark is an ornamental gate,
## independent of the case clock or the content of any piece of evidence.

const EDGE = Color("81512554")
const INK = Color("8c57251c")


func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(queue_redraw)


func _draw():
	if size.x < 200 or size.y < 35:
		return
	var panel: Control = get_parent()
	var inner = Rect2(-position + Vector2(8, 8), panel.size-Vector2(16,16))
	draw_rect(inner, EDGE, false, 1., true)
	for sx in [-1,1]:
		for sy in [-1,1]:
			var p = Vector2(inner.position.x if sx > 0 else inner.end.x, inner.position.y if sy > 0 else inner.end.y)
			var x = Vector2(sx, 0)
			var y = Vector2(0, sy)
			draw_polyline(PackedVector2Array([p+x*24., p+x*16.+y*4., p+y*4.+x*4., p+y*16.+x*4., p+y*24.]), EDGE, 1.1, true)
			draw_line(p+x*12., p+y*12., EDGE, 1.1, true)
	for i in range(1, 8):
		draw_rect(Rect2(inner.position-Vector2(i,i),inner.size+Vector2(2*i,2*i)), Color(EDGE, .022), false, 1.)
	if size.y > 240:
		var radius = min(92., min(size.y, size.x)*.19)
		_engrave(Vector2(size.x-radius-10., size.y-radius-31.),radius)


func _engrave(p: Vector2, r: float):
	draw_arc(p,r,0.,TAU,88,INK,1.8,true)
	draw_arc(p,r*.94,0.,TAU,88,INK,1.,true)
	draw_arc(p,r*.76,0.,TAU,88,INK,1.,true)
	for i in 16:
		var direction = Vector2.UP.rotated(TAU*i/16.)
		var a = p+direction*r*.85
		var h = r*.043
		var normal = direction.orthogonal()
		draw_colored_polygon(PackedVector2Array([a+direction*h, a+normal*h*.62, a-direction*h, a-normal*h*.62]),INK)
	draw_arc(p,r*.44,PI,TAU,44,INK,2.6,true)
	draw_arc(p,r*.34,PI,TAU,44,INK,1.5,true)
	for scale in [-1.,1.]:
		var x = Vector2(scale, 0)
		var y = Vector2.DOWN
		for span in [.44,.34,.17]:
			var a = p + x*r*span
			draw_line(a, a+y*r*.39, INK, 2.0, true)
		draw_line(p, p+x*r*.44, INK,1.5,true)
		draw_line(p-y*r*.34, p+ x*r*.29 - y*r*.17, INK,1.5,true)
		draw_line(p+y*r*.4, p+ x*r*.52 + y*r*.4, INK,2.,true)
		draw_line(p+y*r*.47, p+ x*r*.46 + y*r*.47, INK,1.,true)
	draw_line(p-Vector2.DOWN*r*.55,p+Vector2.DOWN*r*.4,INK,2.,true)
