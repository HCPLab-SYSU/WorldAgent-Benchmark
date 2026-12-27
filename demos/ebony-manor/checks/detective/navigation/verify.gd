extends SceneTree
## Offline navigation checks. Only the confirmation entry point is present:
## submitting an action from any navigation control is an error.

const Field = preload("res://detective/field.gd")
const Sources = preload("res://detective/route_sources.gd")
const Kit = preload("res://detective/kit.gd")
var field = Field.new()
var ui = Kit.new()
var page = "map"
var busy = false
var review = false
var frame = {
	"run_id": "first", "campaign": true, "chapter": 1, "full": true,
	"room": "S", "time": 10, "revision": 3, "actions": [{"id": "move:H"}]
}
var offers = []
var arrivals = []
var failures = []


func pick_action(code):
	offers.append(code)


func go(target):
	page = target


func redraw():
	pass


func toast(text):
	arrivals.append(text)


func room_name(code):
	return code


func check(ok, reason):
	if not ok:
		failures.append(reason)


func _initialize():
	call_deferred("run")


func run():
	var map = field._map
	map._track(self, "I", false)
	check(page == "field" and offers.is_empty(), "tracking alone must not open a move")
	check(map.tracking(self) == ["S", "H", "C", "I"], "multi-stop path")
	var bar = HBoxContainer.new()
	root.add_child(bar)
	field._route_controls(self, bar)
	var key = InputEventKey.new()
	key.keycode = KEY_G
	key.pressed = true
	key.ctrl_pressed = true
	check(not field.key(self, key) and offers.is_empty(), "modified shortcut")
	key.ctrl_pressed = false
	field._conceal = true
	check(not field.key(self, key) and offers.is_empty(), "hidden UI")
	field._conceal = false
	check(field.key(self, key) and offers == ["move:H"], "G only opens the first offer")
	bar.queue_free()
	review = true
	frame.room = "I"
	check(map.tracking(self).is_empty() and arrivals.is_empty(), "past destination must not consume route")
	map.cancel(self)
	map.advance_route(self)
	review = false
	frame.room = "M"
	frame.actions = []
	map.advance_route(self)
	check(offers.size() == 1 and map.tracking(self) == ["M", "C", "I"], "blocked step after detour")
	frame.actions = [{"id": "move:C"}]
	map.advance_route(self)
	check(offers == ["move:H", "move:C"], "offer refreshed after detour")
	frame.room = "I"
	check(map.tracking(self).is_empty() and arrivals.size() == 1, "arrival clears target")
	frame.room = "S"
	frame.actions = [{"id": "move:H"}]
	check(map.tracking(self).is_empty(), "no guidance back to a reached room")
	map._track(self, "I", false)
	frame.run_id = "branch"
	check(map.tracking(self).is_empty(), "no inherited target after branching")
	map._track(self, "I", false)
	frame.chapter = 2
	check(map.tracking(self).is_empty(), "chapter boundary")
	frame.campaign = false
	frame.full = false
	frame.actions = [{"id": "move:H", "minutes": 5}]
	map._track(self, "I", false)
	check(map.tracking(self).is_empty(), "six-room route scope")
	map._track(self, "B", true)
	frame.chapter = 3
	check(map.tracking(self) == ["S", "H", "B"] and offers.size() == 3, "quick-case clock boundary")
	check(frame.time == 10 and frame.room == "S", "no time or room mutation")
	map.cancel(self)
	check(map.tracking(self).is_empty(), "cancel")
	map._track(self, "B", false)
	field.clear_route()
	check(map.tracking(self).is_empty(), "session teardown")
	check_sources()
	print("DETECTIVE_NAVIGATION failures=", failures)
	quit(int(not failures.is_empty()))


func check_sources():
	frame.campaign = true
	frame.chapter = 1
	frame.evidence = [
		{"id":"c1:a", "chapter":1, "time":10}, {"id":"c1:b", "chapter":1, "time":11},
		{"id":"c2:a", "chapter":2, "time":10}
	]
	frame.history = [
		{"revision":1, "chapter":1, "time":5, "room":"S", "action":"visit:a"},
		{"revision":2, "chapter":1, "time":10, "room":"H", "action":"solve"},
		{"revision":3, "chapter":1, "time":10, "room":"M", "action":"visit:b"}
	]
	var index = Sources.index(frame)
	check(index.keys() == ["c1:a"] and index["c1:a"].visit.room == "S", "visible visit, not later solve")
	frame.revision = 0
	check(Sources.index(frame)["c1:a"].visit.is_empty(), "no future visit in review")
