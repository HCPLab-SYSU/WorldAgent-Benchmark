extends Node3D
## Physical set, in metres. An action may name a person, a piece of furniture
## or a specific object. Dialogue without a physical subject uses actor marks.
const Cabinet = preload("res://detective/scenery/cabinet.gd")
const Telephone = preload("res://detective/scenery/telephone.gd")
const West = preload("res://detective/scenery/west.gd")
const East = preload("res://detective/scenery/east.gd")
const Outside = preload("res://detective/scenery/outside.gd")

const SITES := {
	"H": {"line":"phone", "exchange":"phone", "slipper":"slipper", "score":"dictionary", "pause":"keys", "verse":"score", "record":"book", "remedy":"book", "cloth":"score", "music":"metronome"},
	"S": {"desk":"cup", "blue":"blue", "pipe":"pipe", "fold":"fold", "blank":"cup", "corner":"blue", "latch":"latch", "blind":"latch", "course":"fold", "finger":"blue"},
	"B": {"print":"tray", "handoff":"tray", "tag":"rack", "key":"rack", "message":"tray", "grip":"tray", "minutes":"book", "record":"book"},
	"I": {"exam":"exam", "voice":"phone", "spare":"exam", "wax":"vials"},
	"K": {"bill":"bill", "fish":"sample", "pour":"range"},
	"D": {"bell":"abacus", "ear":"chair", "spoon":"banquet", "ink":"banquet", "script":"score", "disclose":"score", "chair":"chair"},
	"Y": {"track":"snow", "plate":"plate", "pane":"snowman", "shout":"snowman"},
	"G": {"heel":"labels", "slip":"slips", "rope":"rope", "plate":"panel", "signal":"tape", "gate":"gate"},
	"R": {"cans":"cans", "reserve":"bin", "grate":"bin", "drop":"bin", "scale":"scale", "ash":"scale", "duty":"scale"},
	"W": {"pump":"pump", "tea":"log", "carbon":"pump", "dog":"log"},
	"C": {"line":"bell", "sight":"hatch", "rim":"beads", "sale":"book", "gift":"book"},
	"T": {"pairs":"type", "receipt":"type", "reply":"proof", "dog":"proof"},
	"M": {"slips":"slips", "ink":"hook", "call":"phone", "vow":"slips", "chalk":"abacus"},
	"A": {"stitch":"cuff", "word":"work", "lining":"cuff", "repair":"work"}
}
const OBJECTS := ["", "cup", "sample", "boot", "bell", "rack", "scale", "proof", "tray"]
const SURVEY := {"K":"bill", "D":"score", "C":"bell", "I":"exam", "A":"cuff", "T":"type", "Y":"snow", "W":"log"}
const PICK := {"search":"blue", "take_portable":"lamp", "hang_lamp":"hook", "secure_gate":"gate", "refuel":"cans", "fetch_fuel":"fuel"}
const GENERIC := {"desk":"cup", "door":"latch", "hook":"hook", "gate":"gate", "generator":"cans", "lamp":"lamp"}

var obstacles: Array[Vector3] = []
var phone: Telephone
var props := {}
var _sites := {}
var _area := ""
var _scene := ""
var _chapter := 1
var _power := true
var _insert := {}


func setup(area: String) -> void:
	_area = area
	match area:
		"H": West.hall(self)
		"S": West.study(self)
		"B": West.butler(self)
		"K": East.kitchen(self)
		"D": East.dining(self)
		"C": East.gallery(self)
		"I": East.doctor(self)
		"A": East.maid(self)
		"T": East.writer(self)
		"M": East.merchant(self)
		"R": Outside.engine(self)
		"G": Outside.gate(self)
		"Y": Outside.court(self)
		"W": Outside.shed(self)
	for prop in props.values():
		if prop != phone:
			prop.bake()
	if props.has("lamp") and area in ["G", "M"]:
		var glow := OmniLight3D.new()
		glow.position = Vector3(0., .158, .0)
		glow.light_color = Color("ffd394")
		glow.light_energy = .71
		glow.omni_range = 2.87
		glow.light_specular = .18
		glow.light_volumetric_fog_energy = .09
		props.lamp.add_child(glow)


func bench(tag: String, at: Vector3, yaw := .0, radius := .0) -> Cabinet:
	var stand := Cabinet.new()
	add_child(stand)
	stand.name = tag
	stand.position = at
	stand.rotation_degrees.y = yaw
	props[tag] = stand
	if radius > .0:
		obstacles.append(Vector3(at.x, at.z, radius))
	return stand


func mark(tag: String, prop: Node3D, at: Vector3, delta: Vector3, height: float) -> void:
	var pose := prop.transform if prop else Transform3D.IDENTITY
	var center := pose * at
	_sites[tag] = {"eye": center + pose.basis * delta, "aim": center, "height": height}


func exchange(at: Vector3, yaw: float, pedestal := false) -> void:
	phone = Telephone.new()
	add_child(phone)
	phone.name = "Exchange"
	phone.position = at
	phone.rotation_degrees.y = yaw
	phone.install(pedestal, _area == "G")
	props.phone = phone
	if pedestal:
		obstacles.append(Vector3(at.x, at.z, .517))
	mark("phone", phone, Vector3(-.041, .035, .129), Vector3(.256, .137, 1.421), 1.16)
	mark("signal", phone, Vector3(.091, .135, .135), Vector3(.149, .085, .944), .56)
	mark("panel", phone, Vector3(.003, -.161, .140), Vector3(.079, .103, .793), .51)
	mark("tape", phone, Vector3(-.07, -.348, .174), Vector3(-.129, .084, .591), .37)
	mark("slips", phone, Vector3(.239, .159, .182), Vector3(.219, .082, .745), .551)
	mark("test", phone, Vector3(.027, -.207, .167), Vector3(.019, .034, .638), .35)


func update_frame(frame: Dictionary) -> void:
	_chapter = clampi(int(frame.get("chapter", 1)), 1, 8)
	_power = frame.get("lights", true)
	var campaign: bool = frame.get("campaign", false)
	var hung: String = frame.get("lamp", "")
	for tag in props:
		match tag:
			"lamp":
				props[tag].visible = (_area == "H" and hung == "hall") or hung == _area
			"cans": props[tag].visible = campaign or not frame.get("refueled", false) or frame.get("fuel_fetched", false)
			"fuel": props[tag].visible = campaign or not frame.get("fuel_fetched", false)
			"snowman": props[tag].visible = campaign and _chapter >= 6
			"tray": props[tag].visible = _area != "S" or (campaign and _chapter >= 8)
			"metronome": props[tag].visible = campaign and _chapter >= 8
			"lock": props[tag].visible = frame.get("sealed", false)
	_scene = ""
	var history: Array = frame.get("history", [])
	for rev in range(history.size() - 1, -1, -1):
		var command: String = history[rev].get("action", "")
		if command != "solve":
			_scene = _subject(command)
			break


func _subject(id: String) -> String:
	if id.begins_with("visit:"):
		var event := id.trim_prefix("visit:")
		if event == "object":
			return OBJECTS[_chapter]
		return SITES.get(_area, {}).get(event, "")
	if id.begins_with("inspect:"):
		return SURVEY.get(_area, "")
	return PICK.get(id, "")


func anchor(action: Dictionary) -> Vector3:
	var tag := _subject(action.get("id", ""))
	var target: String = action.get("target", "")
	if tag.is_empty():
		tag = SURVEY.get(_area, "") if target == "clue" else GENERIC.get(target, "")
	if tag in _sites:
		return _sites[tag].aim
	return Vector3.INF


func play_beat(beat: Dictionary) -> void:
	_insert = {}
	if phone:
		phone.set_cue(beat, _power)
	if beat.get("piano", "") == "signal" and "signal" in _sites:
		_insert = _sites.signal
		return
	if beat.get("shot", "") != "detail":
		return
	var key := _detail(beat.get("text", ""))
	if key.is_empty():
		key = _scene
	if key.is_empty() and not beat.get("target", "").is_empty():
		key = SURVEY.get(_area, "") if beat.target == "clue" else GENERIC.get(beat.target, "")
	if key in _sites and (key not in props or props[key].visible):
		_insert = _sites[key]


func _detail(text: String) -> String:
	if phone:
		if _area == "G":
			if "试键" in text or "铜钮" in text:
				return "test"
			if "铜板" in text or "四格" in text:
				return "panel"
			if "签" in text or "领条" in text:
				return "slips"
		if "纸带" in text or "纸卷" in text or "印纸" in text or "小孔" in text:
			return "tape"
		if "接线" in text or "总机" in text or "听筒" in text or "拨号" in text:
			return "phone"
	match _area:
		"H":
			if "谱" in text:
				return "score"
			if "字典" in text or "琴凳" in text:
				return "dictionary"
			if "校时" in text:
				return "book"
		"S":
			if "门缝" in text or "没有动椅子" in text or "女人没动椅子" in text:
				return "fold"
			if "银匙" in text or "蓝纸" in text:
				return "blue"
			if "杯" in text:
				return "cup"
			if "伞" in text or "毡" in text or "门底" in text:
				return "fold"
			if "管" in text:
				return "pipe"
		"B":
			if "钥匙" in text:
				return "rack"
			if "盘" in text:
				return "tray"
		"W":
			if "靴" in text:
				return "boot"
	return ""


func insert_view() -> Dictionary:
	return _insert


func tick(dt: float) -> void:
	if phone:
		phone.animate(dt)
