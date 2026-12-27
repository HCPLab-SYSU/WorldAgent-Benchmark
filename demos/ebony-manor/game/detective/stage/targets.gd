extends RefCounted
## Bind only actions and roles delivered to the viewer. A hidden witness
## gets a place marker at the inquiry site, never an off-stage silhouette.
const Venues = preload("venues.gd")
const Blocking = preload("blocking.gd")
const SITES := {
	"H":Vector3(-1.92, 1.72, -5.41), "S":Vector3(-16.68, 1., -1.31),
	"B":Vector3(-15.12, 1., 4.), "M":Vector3(28.647, .81, 32.35),
	"R":Vector3(-14.58, 1.32, 21.11), "G":Vector3(.0, 1.15, 17.31),
	"K":Vector3(14.47, 1.12, -2.28), "D":Vector3(18.69, 1.11, 6.19),
	"Y":Vector3(-1.84, .15, -13.03), "W":Vector3(-22.02, .92, -14.21),
	"C":Vector3(14.42, 1.29, 10.72), "I":Vector3(15.48, .94, 17.63),
	"A":Vector3(15.06, 1.12, 27.03), "T":Vector3(14.16, 1.22, 29.66),
}
const NON_SPATIAL := ["accuse", "wait", "advance", "board", "solve", "strategy", "summation"]

var rows := []
var _block: Blocking
var _dressing
var _camera: Camera3D


func setup(block: Blocking, dressing, camera: Camera3D) -> void:
	_block = block
	_dressing = dressing
	_camera = camera


func object_for(action: Dictionary) -> Vector3:
	var target: String = action.get("target", "")
	var id: String = action.get("id", "")
	if id.begins_with("move:"):
		var exit := Venues.door(_block.room, id.substr(5))
		var center := Vector2(exit.x, exit.y) + Venues.axis(deg_to_rad(exit.z)) * .47
		return Vector3(center.x, 1.15, center.y)
	var site: Vector3 = _dressing.anchor(action)
	if site.is_finite():
		return site
	if _block.live(target):
		return _block.eyes(target)
	return SITES.get(_block.room, Vector3.INF)


func for_line(beat: Dictionary, frame: Dictionary) -> Vector3:
	if beat.get("exterior", false):
		return Vector3.INF
	var phrase: String = beat.get("text", "")
	if _block.room == "S" and frame.get("campaign", false) and _block.tracks.has("host"):
		if "主人坐在书桌旁" in phrase or "桌前只摆了一把椅子" in phrase or "我唤了两声" in phrase:
			return _block.eyes("host")
	var target: String = beat.get("target", "")
	var action: String = ""
	if not frame.get("history", []).is_empty():
		action = frame.history[-1].action
	if action == "solve" and frame.history.size() >= 2:
		for idx in range(frame.history.size() - 2, -1, -1):
			var prior: String = frame.history[idx].action
			if prior != "solve":
				action = prior
				break
	if target.is_empty() or _block.live(target):
		return Vector3.INF
	if target == "host" and _block.tracks.has("host"):
		return _block.eyes("host")
	return object_for({"id":action, "target":target, "label":""})


func update(frame: Dictionary) -> void:
	rows.clear()
	for a in frame.get("actions", []):
		var id: String = a.id
		if id in NON_SPATIAL:
			continue
		var subject: String = a.get("target", "")
		var actor: bool = _block.live(subject) and not _dressing.anchor(a).is_finite()
		var p := object_for(a)
		if p.is_finite():
			rows.append({
				"id":id, "target":subject, "label":a.get("label", ""), "actor":actor,
				"mark":p, "exit":id.begins_with("move:")
			})


func locate(row: Dictionary) -> Vector3:
	if row.actor and _block.live(row.target):
		return _block.eyes(row.target) + Vector3.UP * .29
	return row.mark


func _slot(p: Vector2, screen: Rect2, occupied: Array[Vector2]) -> Vector2:
	var best := p.clamp(screen.position, screen.end - Vector2.ONE)
	for step in range(0, 7):
		for i in maxi(1, 2 * step):
			var row := step * (-1 if i % 2 else 1)
			var xstep := floorf(i * .5) * (1. if i % 2 else -1.)
			var q := best + Vector2(xstep * 122., row * 41.)
			if not screen.has_point(q):
				continue
			var fits := true
			for mark in occupied:
				if absf(mark.x - q.x) < 138. and absf(mark.y - q.y) < 40.:
					fits = false
					break
			if fits:
				return q
	return best


func hotspots() -> Array:
	var visible := []
	var extent := _camera.get_viewport().get_visible_rect().size
	var box := Rect2(88., 133., maxf(1., extent.x - 176.), maxf(1., extent.y - 252.))
	var placed: Array[Vector2] = []
	for row in rows:
		var p := locate(row)
		if _camera.is_position_behind(p):
			continue
		var raw := _camera.unproject_position(p)
		var position := _slot(raw, box, placed)
		placed.append(position)
		visible.append({
			"id":row.id, "label":row.label, "position":position, "target":row.target,
			"point":raw, "exit":row.exit,
		})
	return visible


func pick(pixel: Vector2, game, include_markers := true) -> String:
	var best := ""
	var distance := 26.
	if include_markers:
		for mark in hotspots():
			var gap := pixel.distance_to(mark.position)
			if gap < distance:
				best = mark.id
				distance = gap
	if best != "":
		return best
	var actor: String = game.cast.pick(_camera, pixel, game.stage)
	for row in rows:
		if actor != "" and row.target == actor:
			return row.id
		if row.actor:
			continue
		var p := locate(row)
		if _camera.is_position_behind(p):
			continue
		var d := pixel.distance_to(_camera.unproject_position(p))
		if d < distance:
			distance = d
			best = row.id
	return best
