extends SceneTree

const Nav = preload("res://detective/stage/navigation.gd")


func _initialize():
	var nav := Nav.new()
	nav.setup(null)
	# Cross the measured hallway and check every intermediate slide endpoint.
	var samples := 0
	nav.room = "H"
	nav.area = Rect2(-5., -5., 10., 10.)
	for x in range(-9, 10):
		for y in range(-9, 10):
			var start := Vector2(x, y) * .5
			if not nav.clear(start):
				continue
			for axis in [Vector2.RIGHT, Vector2.DOWN, Vector2(-1., -1.)]:
				var end := nav.slide(start, axis * .38)
				if not nav.clear(end):
					quit(6)
					return
				samples += 1
	if samples < 100:
		quit(7)
		return
	print("Measured floor movements: ", samples)
	nav.room = ""
	# A flat isolated floor makes sub-step chord tests deterministic.
	nav.ground.origin = Vector2(-4., -4.)
	nav.ground.cells.fill(255)
	nav.area = Rect2(-3., -3., 6., 6.)
	var a := Vector2(-.02, Nav.GAP - .0002)
	var b := Vector2(.02, a.y)
	nav.people.append(Vector3(0., 0., Nav.GAP))
	if not nav.clear(a) or not nav.clear(b) or nav._line(a, b):
		quit()
		return
	var moved := nav.slide(a, b-a)
	if moved.x < .01 or not nav._line(a, moved):
		quit()
		return
	nav.people.clear()
	nav.props.append(Vector3(0., 0., Nav.GAP - Nav.RADIUS))
	if not nav.clear(a) or not nav.clear(b) or nav._line(a, b):
		quit()
		return
	var stop := nav.slide(Vector2(-2., 0.), Vector2(4., 0.))
	if stop.x > -Nav.GAP or stop.x < -Nav.GAP - Nav.STEP:
		quit()
		return
	if not nav._line(Vector2(-2., 1.), Vector2(2., 1.)):
		quit()
		return
	nav.stage = {"directory":{"hall":{"rect":nav.area}}}
	nav.install("H", nav.props.duplicate())
	var cursor := Vector2(-1., 0.)
	var goal := Vector2(1., 0.)
	var route := nav.path(cursor, goal)
	for waypoint in route:
		if not nav._line(cursor, waypoint):
			quit(8)
			return
		cursor = waypoint
	if cursor.distance_to(goal) > .025:
		quit(9)
		return
	print("Collision checks passed")
	quit(0)
