extends RefCounted
## Local metre plan for the salon trial. X points east, Vector2.y is world Z.
## Widths, depths and centres include the height normalization of the GLBs.
## Dimensions include the drawer pulls, tray, lamp shades and curtain tiebacks.

const START := Vector2(-0.136, 0.697)
# A swinging case reaches 0.549 m from the root. A small reserve accommodates
# rotation, skinning and single-precision collision calculations.
const RADIUS := 0.565
# 绕过多边形拐点时，帧间连线仍要包住实测的鞋与提箱（0.55 米内）。
# 保留 6 毫米安全量，其余 9 毫米仅让给圆角处的弦，寻路和站位仍用完整半径。
const SWEPT_RADIUS := 0.556
const ROOM := Rect2(-5.035, -3.85, 10.535, 8.67)
const RUG := Rect2(-3.951, -2.16, 5.354, 3.4)
const FRINGE := Rect2(-4.03, -2.133, 5.512, 3.361)
const WOOD_Y := .003
const RUG_Y := .020
const FRINGE_Y := .016

# [x, z, width, depth, yaw in radians]. Positive yaw turns +Z toward +X.
const BOXES := [
	[-3.548, -3.62, 3.39, 1.01, 0.0],
	[3.548, -3.62, 3.39, 1.01, 0.0],
	[0.0, -3.56, 2.65, 0.52, 0.0],  # mantel
	[-1.665, -3.8, 0.26, 0.2, 0.0],
	[1.665, -3.8, 0.26, 0.2, 0.0],
	[-1.923, -2.095, 2.284, 0.973, deg_to_rad(22.0)],  # sofa
	[-3.505, 0.126, 1.115, 0.962, deg_to_rad(82.0)],  # armchair
	[-1.866, -0.476, 1.048, 1.048, deg_to_rad(-6.0)],  # chess table
	[4.838, -2.421, 0.726, 0.496, deg_to_rad(-24.0)],  # clock
	[-4.737, -1.709, 1.43, 0.55, PI / 2.0],
	[3.487, -2.723, 1.298, 0.196, deg_to_rad(21.0)],  # luggage
	[3.32, 0.844, 2.31, 1.07, -0.72],  # writing desk
]
const ROUND := [
	[1.969, -3.019, 0.62],  # foliage
	[-4.623, -3.04, 0.50],
	[-3.761, -1.291, 0.46],  # lamp table
	[-3.697, -2.422, 0.005],  # inaccessible recess behind the sofa
	[1.461, -0.213, 0.286],  # pianist
	[-1.011, -1.24, 0.361],  # butler
	[-1.219, -0.787, 0.284],  # tea tray
	[-1.236, -0.98, 0.234],  # extended forearm
]
const TIEBACKS := [-3.725, -1.005, 1.715, 4.435]


static func near_rug_edge(point: Vector2) -> bool:
	# 只在一步之内可能同时踩到木地板和地毯时，逐只鞋测高。
	var margin := RUG.size * .5 - (point - RUG.get_center()).abs()
	var reach := RADIUS + .12
	return margin.x >= -reach and margin.y >= -reach and minf(margin.x, margin.y) < reach


static func sole_height(point: Vector2, extent: Vector2) -> float:
	# salon.glb 的地毯顶面为 18 毫米，两端的穗带为 15 毫米。鞋边到达前
	# 25 毫米便开始抬脚，跨边时平滑着地，不用身体中心的缓坡代替实际接触面。
	var rug := RUG.size * .5 + extent - (point - RUG.get_center()).abs()
	var edge := minf(rug.x, rug.y)
	if edge >= 0.:
		return RUG_Y
	var fringe := FRINGE.size * .5 + extent - (point - FRINGE.get_center()).abs()
	return maxf(lerpf(WOOD_Y, RUG_Y, smoothstep(-.025, 0., edge)),
		lerpf(WOOD_Y, FRINGE_Y, smoothstep(-.025, 0., minf(fringe.x, fringe.y))))
