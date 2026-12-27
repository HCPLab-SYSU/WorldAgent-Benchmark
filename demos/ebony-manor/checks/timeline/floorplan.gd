extends RefCounted

# Independent checks on ground-floor circulation. Each row describes a span
# of wall: fixed coordinate, interval on the other axis, door centres and
# half widths. Adjacent walls share a row. These are not navigation inputs.
const VERTICAL := [
	[-18.5, -15.5, -10.5, [[-13.0, 0.95]]],                    # shed
	[-9.5, -6.0, 10.0, [[0.0, 0.97], [4.5, 0.97]]],            # study and steward
	[-6.5, -6.0, 10.0, [[0.0, 1.07]]],                         # west passage
	[6.5, -6.0, 36.0, [[0.0, 1.07], [8.0, 0.97], [17.5, 0.97], [32.0, 0.97]]],
	[9.5, -6.0, 36.0, [[0.0, 0.97], [8.0, 0.97], [12.0, 0.97],
		[17.5, 0.97], [24.5, 0.97], [32.0, 0.97]]],
	[19.5, -6.0, 36.0, [[0.0, 0.97], [8.0, 0.97], [12.0, 0.97], [32.0, 0.97]]],
]
const HORIZONTAL := [
	[2.0, -19.5, -9.5, [[-13.0, 0.97]]],
	[6.0, -6.5, 6.5, [[0.0, 1.31]]],                           # hall
	[10.0, -6.5, 6.5, [[0.0, 1.32]]],                          # vestibule
	[2.0, 9.5, 19.5, [[11.3, 0.97]]],
	[10.0, 9.5, 19.5, [[11.3, 0.97]]],
	[14.0, 9.5, 19.5, [[11.3, 0.97]]],
	[21.0, 9.5, 19.5, [[11.3, 0.97]]],
	[28.0, 9.5, 22.5, [[11.3, 0.97], [21.0, 0.97]]],
]
var crossings := 0
var least_clearance := INF


func _check_axis(a: Vector2, b: Vector2, walls: Array) -> bool:
	for wall in walls:
		var x: float = wall[0]
		if (a.x < x) == (b.x < x):
			continue
		var y := lerpf(a.y, b.y, inverse_lerp(a.x, b.x, x))
		if y < wall[1] or y > wall[2]:
			continue
		var clearance := -INF
		for hole in wall[3]:
			clearance = maxf(clearance, hole[1] - absf(y - hole[0]))
		crossings += 1
		least_clearance = minf(least_clearance, clearance)
		if clearance < 0.42:
			return false
	return true


func allows(a: Vector2, b: Vector2) -> bool:
	return _check_axis(a, b, VERTICAL) and _check_axis(Vector2(a.y, a.x), Vector2(b.y, b.x), HORIZONTAL)

