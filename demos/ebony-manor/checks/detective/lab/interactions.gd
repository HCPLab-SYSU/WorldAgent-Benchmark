extends SceneTree
## Isolated manipulation tests. No saved game, model or private answer sheet.
## The complete eight-chapter mouse journey lives in ../flow.
const Kit = preload("res://detective/kit.gd")
const Lab = preload("res://detective/lab/lab.gd")
const Pointer = preload("../flow/pointer.gd")
var ui := Kit.new()
var page := "lab"
var frame := {
	"run_id": "one", "revision": 1, "chapter": 1, "time": 7, "lights": true,
	"chronicle": {"title": "试卷", "notice": ""},
}
var review := false
var busy := false
var _lab := Lab.new()
var _desk: Control
var _ptr
var _sent := {}
var _failed := false


func _initialize():
	if DisplayServer.get_name() != "headless":
		printerr("Use --headless for the isolated desk checks.")
		quit(2)
		return
	root.size = root.content_scale_size
	_ptr = Pointer.new(self)
	call_deferred("_run")


func act(action: String, params: Dictionary):
	_sent = {"action": action, "params": params}


func redraw():
	call_deferred("_paint")


func person_name(id: String):
	return id


func format_time(_minute: int): return "19:20"
func push(_id: String): pass
func back(): pass
func play_lines(_text: Array): pass
func toast(_text: String): pass


func _paint():
	if is_instance_valid(_desk):
		root.remove_child(_desk)
		_desk.free()
	_desk = Control.new()
	root.add_child(_desk)
	ui.full(_desk)
	_lab.build(self, _desk)


func _check(ok: bool, why: String):
	if not ok:
		_failed = true
		printerr("DESK FAIL ", why)
	return ok


func _settle():
	for i in 4:
		await process_frame


func _case(task: Dictionary):
	frame.chronicle.task = {
		"kind":task.kind, "id":"test-" + task.kind, "title":"操作复核",
		"prompt":"检查这组材料。", "hints":["第一层", "第二层"], "attempts":0,
		"intro":[{"speaker":"测试", "text":"第一份材料来自窗边。"}],
	}
	frame.chronicle.task.merge(task, true)
	_sent = {}
	_paint()
	await _settle()


func _click(tag: String):
	return _check(await _ptr.click(tag), tag + " " + _ptr.error)


func _drag(a: Vector2, b: Vector2):
	_ptr._hover(a)
	_ptr._button(a, true)
	await process_frame
	for i in range(1, 9):
		var ev := InputEventMouseMotion.new()
		ev.position = a.lerp(b, i/8.)
		ev.global_position = ev.position
		ev.relative = (b - a) / 8.
		ev.button_mask = MOUSE_BUTTON_MASK_LEFT
		root.push_input(ev, true)
		await process_frame
	_ptr._button(b, false)
	await _settle()


func _center(tag: String) -> Vector2:
	return _ptr._visible_rect(_ptr.find(tag)).get_center()


func _expect(answer: Variant):
	await _click("lab:submit")
	_check(_sent == {"action":"solve", "params":{"answer":answer}},
		"incorrect action " + str(_sent))
	_sent = {}


func _check_verdict():
	page = "trial"
	var a = {"id":"case:folio","chapter":1,"title":"抄件甲","source":"来信","text":"墨水"}
	var b = {"id":"case:sign","chapter":1,"title":"签名乙","source":"档案","text":"铅笔"}
	frame.chronicle.final = {
		"questions":[{"title":"选择来信","options":["甲","乙"]}],
		"groups":[{"title":"第一处","entries":[a,b]}, {"title":"第二处","entries":[a,b]}],
	}
	_paint()
	await _settle()
	for tag in ["trial:answer:1", "trial:g:0", "trial:proof:case:folio", "trial:g:1",
			"trial:proof:case:folio"]:
		await _click(tag)
	_check(_ptr.find("trial:review").disabled, "used the same source twice")
	await _click("trial:proof:case:sign")
	await _click("trial:review")
	await _settle()
	_check(_sent.is_empty(), "review must never finalize a verdict")
	await _click("trial:edit:0")
	await _settle()
	await _click("trial:answer:0")
	await _click("trial:review")
	await _settle()
	await _click("trial:submit")
	_check(_sent == {"action":"summation", "params":{
		"answers":[0], "proof":["case:folio","case:sign"]}}, "edited hearing not submitted")
	frame.revision += 1
	frame.chronicle.notice = "请重新核对。"
	_paint()
	await _settle()
	_check(not _ptr.find("trial:submit") and not _ptr.find("trial:review").disabled,
		"retry must keep choices and request a fresh endorsement")


func _run():
	await _case({"kind":"order", "items":["甲","乙","丙","丁"]})
	await _drag(_center("lab:item:0"), _center("lab:item:2"))
	await _expect([1,2,0,3])
	await _click("lab:reset")
	await _click("lab:item:2")
	await _click("lab:item:0")
	await _expect([2,0,1,3])

	await _case({"kind":"pair", "left":["甲","乙"], "right":["红","蓝"]})
	await _drag(_center("lab:left:0"), _center("lab:right:1"))
	await _drag(_center("lab:right:0"), _center("lab:left:1"))
	await _expect([1,0])
	await _click("lab:right:0")
	_check(_ptr.find("lab:submit").disabled, "unmatched note was submitted")

	await _case({"kind":"route", "places":["北","西","东","南"],
		"edges":[[0,1],[0,2],[1,3],[2,3]], "start":0,"end":3})
	_check(_ptr.find("lab:place:1").disabled, "route started outside start")
	for i in [0,1,0,2,3]:
		await _click("lab:place:%d" % i)
	await _expect([0,2,3])
	await _click("lab:undo")
	_check(_ptr.find("lab:submit").disabled, "route ended on a middle step")

	await _case({"kind":"dial", "labels":["瓶数"], "wheels":[["一","二","三","四"]]})
	var wheel: Control
	for c in _desk.find_children("*","Control",true,false):
		if c.has_meta("dial_index"):
			wheel = c
	if _check(wheel != null,"missing dial"):
		var center: Vector2 = _ptr._rect(wheel).get_center()
		await _drag(center + Vector2.UP*76, center + Vector2.RIGHT*76)
		await _expect([1])
	await _click("lab:hints")
	await _click("lab:hint")
	await _click("lab:transcript")
	await _click("lab:mark:0")
	await _click("lab:brief")
	await _click("lab:next:0")
	frame.revision += 1
	frame.chronicle.task.attempts = 1
	_paint()
	await _settle()
	await _expect([2])
	review = true
	_paint()
	await _settle()
	_check(not _ptr.find("lab:submit"), "review exposed submit")
	review = false
	frame.run_id = "branch"
	_paint()
	await _settle()
	await _expect([0])
	frame.run_id = "one"
	_paint()
	await _settle()
	await _expect([2])

	await _check_verdict()
	_desk.queue_free()
	await _settle()
	if not _failed:
		print("PASS: native drag controls, route correction, hints, retry, isolated drafts and final review")
	quit(1 if _failed else 0)
