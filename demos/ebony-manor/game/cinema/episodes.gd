extends Node
## 现场查证与行动专场，共用主放映机。切出时归还琴键、衣物和证物。
const Tea = preload("res://cinema/episodes/tea_call.gd")
const Discovery = preload("res://cinema/episodes/discovery.gd")
const Retirement = preload("res://cinema/episodes/retirement.gd")
const Blackout = preload("res://cinema/episodes/blackout.gd")
const Trail = preload("res://cinema/episodes/winter_trail.gd")
const Chase = preload("res://cinema/episodes/chase.gd")
const Piano = preload("res://cinema/episodes/piano_memory.gd")
const Letter = preload("res://cinema/episodes/invitation.gd")
var parcel := preload("res://cinema/episodes/parcel.gd").new()
var overcoat := preload("res://cinema/episodes/overcoat.gd").new()
var handover := preload("res://cinema/episodes/handover.gd").new()
var search_case := preload("res://cinema/episodes/search_case.gd").new()
var dinner := preload("res://cinema/episodes/dinner.gd").new()
var mantel := preload("res://cinema/episodes/mantel.gd").new()
var dynamo := preload("res://cinema/episodes/dynamo.gd").new()
var visitor := preload("res://cinema/episodes/visitor.gd").new()
var reading := preload("res://cinema/episodes/reading.gd").new()
var discovery := Discovery.new()
var retirement := Retirement.new()
var blackout := Blackout.new()
var trail := Trail.new()
var chase := Chase.new()
var piano := Piano.new()
var letter := Letter.new()
var current := ""


func _ready():
	add_child(parcel)
	add_child(overcoat)
	add_child(handover)
	add_child(search_case)
	add_child(dinner)
	add_child(mantel)
	add_child(dynamo)
	add_child(reading)
	add_child(discovery)
	add_child(blackout)
	add_child(trail)
	add_child(chase)
	add_child(piano)
	add_child(letter)


static func part(index: int) -> String:
	match index:
		10, 12, 13, 57, 383: return "tea"
		15, 16, 245: return "discovery"
		212, 213: return "retirement"
		222, 223, 225: return "blackout"
		263, 264, 265, 266, 267, 268, 269, 270: return "trail"
		391, 392: return "visitor"
		408, 409, 410: return "chase"
		0, 319, 320: return "piano"
		24, 25, 184: return "letter"
	return ""


func select(index: int) -> String:
	dynamo.conceal()
	if index < 253 or index > 262:
		overcoat.conceal()
	if index not in [411, 413, 414, 416, 417]:
		handover.conceal()
	if index not in [96, 98, 99, 100, 101, 102]:
		parcel.conceal()
	if index < 226 or index > 237 or index in [233, 235]:
		search_case.conceal()
	if index != 27:
		dinner.conceal()
	if index < 353 or index > 371 or index == 367:
		reading.conceal()
	var next := part(index)
	if current != next:
		conceal()
		current = next
	return current


func conceal():
	overcoat.conceal()
	handover.conceal()
	parcel.conceal()
	search_case.conceal()
	dinner.conceal()
	dynamo.conceal()
	reading.conceal()
	match current:
		"discovery": discovery.conceal()
		"retirement": retirement.conceal()
		"blackout": blackout.conceal()
		"trail": trail.conceal()
		"visitor": visitor.conceal()
		"chase": chase.conceal()
		"piano": piano.conceal()
		"letter": letter.conceal()
	current = ""


func perform(rig, cast, acting, scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> bool:
	match current:
		"tea": Tea.compose(rig, cast, acting, scene, cut, index, seconds)
		"discovery": discovery.compose(rig, cast, acting, scene, cut, index, seconds)
		"retirement": retirement.compose(rig, cast, acting, scene, cut, index, seconds)
		"blackout": blackout.compose(rig, cast, acting, scene, cut, index, seconds)
		"trail": trail.compose(rig, cast, acting, scene, cut, index, seconds)
		"visitor": visitor.compose(rig, cast, acting, scene, cut, index, seconds)
		"chase": chase.compose(rig, cast, acting, scene, cut, index, seconds)
		_: return false
	return true


func cast_for_light(scene: Dictionary, index: int) -> Dictionary:
	match current:
		"tea": return {"place":"west", "actors":["butler"]}
		"visitor": return {"place":"rear", "actors":["writer"]}
		"retirement": return {"place":"rear", "actors":["merchant"]}
		"discovery":
			if index == 245:
				return {"place":"merchant", "actors":["merchant"]}
			return {"place":"study", "actors":["host", "doctor"]}
		"trail", "chase": return {"place":"gate", "actors":[]}
	return scene
