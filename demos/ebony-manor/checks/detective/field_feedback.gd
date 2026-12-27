extends SceneTree

const Field = preload("res://detective/field.gd")
var failures := []

class Director:
	func pick(_point:Vector2) -> String:
		return "move:S"

func check(ok:bool,reason:String):
	if not ok:
		failures.append(reason)

func _initialize():
	run.call_deferred()

func run():
	var field = Field.new()
	var frame = {"campaign":false,"actions":[{"id":"move:S","label":"书房","minutes":5},{"id":"visit:clock","label":"座钟"}]}
	check("5 分钟" in field._preview_text(frame,"move:S"),"quick route cost")
	check(field._preview_text(frame,"unknown").is_empty(),"unknown action")
	frame.campaign = true
	check(not "分钟" in field._preview_text(frame,"move:S"),"campaign route cost")
	var view = Control.new()
	root.add_child(view)
	view.size = Vector2(600,400)
	field._view = view
	field._pins = Control.new()
	view.add_child(field._pins)
	var pin = Button.new()
	pin.set_meta("action_id","visit:clock")
	pin.size = Vector2(150,80)
	field._pins.add_child(pin)
	field._badge = Label.new()
	view.add_child(field._badge)
	var d = {"director":Director.new(),"frame":frame,"busy":false,"ui":{"GOLD":Color.YELLOW,"MUTED":Color.GRAY}}
	await process_frame
	var event = InputEventMouseMotion.new()
	event.position = Vector2(65,42)
	root.push_input(event,true)
	field._hover(d,.1)
	check("座钟" in field._badge.text,"pin hover")
	event.position = Vector2(350,180)
	root.push_input(event,true)
	field._hover(d,.1)
	check("书房" in field._badge.text and view.mouse_default_cursor_shape == Control.CURSOR_POINTING_HAND,"world hover")
	field._conceal = true
	field._hover(d,.01)
	check(field._badge.text == Field.CONTROLS and view.mouse_default_cursor_shape == Control.CURSOR_ARROW,"hide clears feedback")
	field._conceal = false
	field._hover(d,.1)
	d.busy = true
	field._hover(d,.01)
	check(field._badge.text == Field.CONTROLS,"busy clears feedback")
	view.queue_free()
	print("FIELD_FEEDBACK failures=",failures)
	quit(int(not failures.is_empty()))
