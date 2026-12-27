extends RefCounted
## 离线排好谁听谁说、各自带着什么情绪。倒回时不延用未来的表情。
const Sets = preload("res://cinema/sets.gd")
const TENDER := ["01_041", "01_043", "01_046", "01_056", "01_057", "02_022", "03_008", "03_011", "03_018",
	"04_013", "04_014", "04_036", "04_037", "04_038", "04_039", "05_013",
	"07_012", "07_013", "08_042", "08_045"]
const STRAINED := ["01_047", "01_048", "01_062", "02_013", "04_008", "05_009", "06_039", "07_030", "08_044"]
var pairs := {}


func prepare(data: Dictionary):
	pairs.clear()
	var memory := {}
	var previous := -1
	for cut in data.cuts:
		if cut.vo or cut.speaker.is_empty():
			continue
		if int(cut.scene) != previous:
			previous = int(cut.scene)
			memory.clear()
		var scene: Dictionary = data.scenes[previous]
		var a: String = cut.speaker
		var b: String = cut.peer
		memory[a] = _speak(a, cut)
		memory[b] = _listen(b, cut, memory.get(b, ""))
		# 同一对人物轮流接话时只换光，位置由他们在布景中的左右关系决定。
		var setup: Dictionary = Sets.SETS[scene.place]
		var slots: Array = setup.slots
		var axis: Vector3 = (slots[1] - slots[0]) * setup.side
		var gap: Vector3 = slots[scene.actors.find(a)] - slots[scene.actors.find(b)]
		# 雪地查证在门外拍摄，人物顺序按信箱旁的实际站位。
		if scene.key == "prints":
			slots = preload("res://cinema/episodes/winter_trail.gd").WALK.slots
			gap = slots[scene.actors.find(a)] - slots[scene.actors.find(b)]
			axis = Vector3.RIGHT
		var left := b if gap.dot(axis) > 0. else a
		var right := a if left == b else b
		pairs[cut.id] = {"left":left, "right":right, "a":memory[left], "b":memory[right]}


static func _speak(id: String, line: Dictionary) -> String:
	if line.id in STRAINED:
		return "worried"
	if line.mood == "warm" or line.id in TENDER:
		return "warm"
	if id == "pianist" or line.mood in ["sad", "afraid", "shock"]:
		return "worried"
	if line.mood == "low" and id != "detective":
		return "worried"
	return ""


static func _listen(id: String, line: Dictionary, earlier: String) -> String:
	if line.id in TENDER:
		return "warm"
	if line.id in STRAINED or line.mood in ["sad", "shock", "afraid"]:
		return "worried"
	if id == "pianist" or (line.mood == "sharp" and id not in ["detective", "writer"]):
		return "worried"
	if line.mood in ["think", "low", "calm"] and earlier == "worried":
		return earlier
	return ""
