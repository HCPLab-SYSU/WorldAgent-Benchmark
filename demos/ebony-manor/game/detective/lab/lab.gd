extends RefCounted
## The projection supplies every label, permissible citation, and position.
## Scratch work is private to this run. Only the Submit button sends a value.
const Bench = preload("res://detective/lab/bench.gd")
const Hearing = preload("res://detective/lab/trial.gd")
const MAX_DRAFTS = 20

var _active
var _drafts := {}


func build(d, root: Control) -> void:
	var story: Dictionary = d.frame.get("chronicle", {})
	var trial: bool = d.page == "trial"
	var task = story.get("final" if trial else "task")
	if not task is Dictionary:
		var page = d.ui.page(root, "调查已更新", "侦探手记")
		d.ui.label(page, "这一步已经完成。请回到现场，查看当前可以进行的调查。")
		d.ui.btn(page, "回到现场", d.back, "gold", "lab:close")
		return
	var run: String = str(d.frame.get("run_id", ""))
	var id: String = "hearing" if trial else task.id
	# An explicit retry intentionally keeps the last submission for revision.
	# Looking back never reads a later draft, even within the same room.
	var key = [run, int(d.frame.chapter), id]
	var draft = {}
	if not d.review:
		if _drafts.has(key):
			draft = _drafts[key]
			_drafts.erase(key)
		elif _drafts.size() >= MAX_DRAFTS:
			_drafts.erase(_drafts.keys()[0])
		_drafts[key] = draft
	_active = Hearing.new() if trial else Bench.new()
	_active.name = "FinalHearing" if trial else "InquiryDesk"
	root.add_child(_active)
	_active.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_active.setup(d, task, draft)


func key(_d, event: InputEventKey) -> bool:
	if is_instance_valid(_active) and _active.is_inside_tree():
		return _active.key(event)
	return false
