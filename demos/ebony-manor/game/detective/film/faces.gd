extends RefCounted
## 复用正片肖像，但不改变正片的载入进度或表情记录。推断听者时只读当前及之前的句子。
const Dialogue = preload("res://cinema/titles/dialogue.gd")
const ROLES = [
	"detective", "doctor", "butler", "writer", "merchant", "cook", "pianist",
	"gardener", "hunter", "old_lady", "nurse", "maid",
]
var _local := Dialogue.new()
var _left := {}


func clear_axis():
	_left.clear()


func _detective_left(d, witness: String) -> bool:
	if witness.is_empty() or not (d.director is Node3D):
		return true
	var actors: Dictionary = d.game.cast.nodes
	var camera: Camera3D = d.director.camera
	var separation: Vector3 = actors[witness].global_position - actors.detective.global_position
	var across := separation.dot(camera.global_basis.x)
	if absf(across) > .21:
		_left[witness] = across > 0.
	return _left.get(witness, true)


func _portrait(game, who: String, mood: String) -> Texture2D:
	if who not in ROLES:
		return null
	var color := ""
	if mood in ["sad", "guarded", "angry", "urgent"]:
		color = "worried/"
	elif mood in ["soft", "relieved"]:
		color = "warm/"
	var base := "free/" if who in ["butler", "maid"] else ""
	var key := base + color + who
	if not FileAccess.file_exists("res://cinema/portraits/%s.png" % key):
		key = base + who
	if game.feature and game.feature.titles.dialogue.portraits.has(key):
		_local.portraits.clear()
		return game.feature.titles.dialogue.portraits[key]
	if not _local.portraits.has(key):
		# A launch directly into free observation skips the film's preload.
		# Keep lazy images bounded without poisoning its all-or-none cache.
		if _local.portraits.size() >= 8:
			_local.portraits.erase(_local.portraits.keys()[0])
		_local.prepare_portrait(key)
	return _local.portraits.get(key)


static func cast_for(lines: Array, occupants: Array) -> Array:
	var cast := ["detective"]
	for row in lines:
		var role: String = row.get("speaker", "")
		if role in ROLES and role in occupants and role not in cast:
			cast.append(role)
	return cast


func composition(d, lines: Array, offset: int, participants: Array) -> Dictionary:
	var beat: Dictionary = lines[offset]
	var active: String = beat.get("speaker", "")
	if active not in participants or beat.get("shot") == "detail" or beat.has("exterior") or beat.has("piano"):
		return {}
	var witness := ""
	var moods := {}
	for i in range(offset, -1, -1):
		var line: Dictionary = lines[i]
		var speaker: String = line.get("speaker", "")
		if speaker not in participants:
			continue
		if not moods.has(speaker):
			moods[speaker] = line.get("mood", "neutral")
		if witness.is_empty() and speaker != "detective":
			witness = speaker
		if not witness.is_empty() and moods.has("detective"):
			break
	# Resolve the axis only at a cut. When a shoulder shot compresses both
	# faces onto the same column, retain the last unambiguous arrangement.
	var hero := _portrait(d.game, "detective", moods.get("detective", ""))
	var guest := _portrait(d.game, witness, moods.get(witness, ""))
	var hero_left := _detective_left(d, witness)
	return {
		"left": hero if hero_left else guest,
		"right": guest if hero_left else hero,
		"left_talking": (active == "detective") == hero_left,
		"hero_left": hero_left,
		"guest": witness,
	}
