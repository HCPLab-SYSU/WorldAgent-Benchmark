extends RefCounted
## Entry point for the detective's casebook. State belonging to a page is
## kept in its navigation argument and never transferred between saves.

const Archive = preload("res://detective/notebook/archive.gd")
const Notes = preload("res://detective/notebook/notes.gd")
const Leads = preload("res://detective/notebook/leads.gd")
const History = preload("res://detective/notebook/history.gd")
var active


func build(d, root: Control) -> void:
	match d.page:
		"history": active = History.new()
		"notes": active = Notes.new()
		"leads": active = Leads.new()
		_: active = Archive.new()
	active.build(d, root)


func key(d, event: InputEventKey) -> bool:
	return active != null and active.has_method("key") and active.key(d, event)
