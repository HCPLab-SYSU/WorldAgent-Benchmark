extends Control
## Line engraving for the issue at hand. The same ornament is used on the
## docket tabs and on the hearing cover without relying on a symbol font.
const C = Color("dfbd7a")
const FAINT = Color("ab905e99")
var kind := ""


static func add(parent: Control, action: String, radius := 27.):
	var s = new()
	s.kind = action
	s.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.custom_minimum_size = Vector2.ONE * radius * 2.
	s.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	parent.add_child(s)
	return s


func _wire(points: PackedVector2Array, color: Color = C, width := 2.) -> void:
	draw_polyline(points, color, width, true)


func _draw() -> void:
	var scale_factor := minf(size.x, size.y) / 72.
	draw_set_transform(size * .5, 0., Vector2.ONE * scale_factor)
	draw_arc(Vector2.ZERO, 34, 0, TAU, 60, FAINT, 1.2, true)
	draw_arc(Vector2.ZERO, 30, 0, TAU, 60, C, 1., true)
	for i in 4:
		var vec := Vector2.UP.rotated(i * PI * .5)
		draw_circle(vec * 32., 2.5, C, true, -1., true)
	match kind:
		"dial":
			draw_arc(Vector2.ZERO, 20., 0., TAU, 50, C, 2., true)
			for i in 12:
				var v := Vector2.UP.rotated(i * PI / 6)
				draw_line(v * 15., v * 18., C, 1., true)
			_wire([Vector2(-6,-10), Vector2.ZERO, Vector2(12,-4)])
			draw_circle(Vector2.ZERO, 2., C)
		"pair":
			for i in [-1, 1]:
				draw_line(Vector2(-14., i*11.), Vector2(14., -i*11.), C, 2., true)
				draw_circle(Vector2(-14.,i*11.), 4., C)
				draw_circle(Vector2(14.,i*11.), 4., C)
		"route":
			var vertices = [Vector2(-14,13), Vector2(-14,-10), Vector2(2,-2),
				Vector2(13,-14), Vector2(15,11), Vector2(2,-2), Vector2(-14,13)]
			_wire(vertices)
			for p in vertices:
				draw_circle(p, 3.8, C)
		"cross":
			_wire([Vector2(-8,10),Vector2(-16,15),Vector2(-16,10),Vector2(-20,10),
				Vector2(-20,-13),Vector2(14,-13),Vector2(14,10),Vector2(-8,10)])
			_wire([Vector2(20,-6),Vector2(20,16),Vector2(0,16)], FAINT)
			for i in [-1, 0, 1]:
				draw_circle(Vector2(-3+i*8,-2), 2., C)
		"choice":
			_wire([Vector2(-17,-9), Vector2.ZERO, Vector2(17,-9)])
			_wire([Vector2(-16,10), Vector2.ZERO, Vector2(16,10)])
			_wire([Vector2(-17,-9), Vector2(-17,10), Vector2(0,18), Vector2(17,10), Vector2(17,-9)])
			_wire([Vector2.ZERO, Vector2(0,17)])
		"final":
			draw_line(Vector2(0,-18),Vector2(0,16),C,2.,true)
			draw_line(Vector2(-12,16),Vector2(12,16),C,2.,true)
			draw_line(Vector2(-18,-12),Vector2(18,-12),C,2.,true)
			for n in [-1,1]:
				var x = n * 13
				_wire([Vector2(x-7,3),Vector2(x,-12),Vector2(x+7,3),Vector2(x-7,3)])
				draw_arc(Vector2(x,3),7.,0,PI,20,C,2.,true)
		_:
			draw_rect(Rect2(-15,-19,30,38),C,false,2.,true)
			for y in [-10,0,10]:
				draw_line(Vector2(-1,y),Vector2(10,y),C,2.,true)
				if kind == "select":
					_wire([Vector2(-11,y),Vector2(-8,y+3),Vector2(-4,y-3)], C, 1.7)
				else:
					draw_circle(Vector2(-8,y),2.1,C)
