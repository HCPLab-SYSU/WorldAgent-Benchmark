extends SceneTree
## Optional, standalone UI benchmark. Use the same script, public frames.json,
## Godot binary, renderer and frame cap for both checkouts. No companion or saves.
## EBONY_WORK points to the folder containing the notebook fixture frames.json.
const Kit = preload("res://detective/kit.gd")
const Notebook = preload("res://detective/notebook/notebook.gd")
const ROUNDS = 3
const LAYOUT_FRAMES = 4
var ui = Kit.new()
var journal = Notebook.new()
var page := ""
var frame := {}
var arg := {}
var saves := []
var review := false
var busy := false
var specimen: Dictionary
var screen: Control
var samples := {}
var round_index := 0
var failed := false


func _initialize():
	call_deferred("_run")


func room_name(room):
	return specimen.rooms[room]


func format_time(t):
	return "%02d:%02d" % [18 + floori(t/60.), int(t)%60]


func request(_command, _data, _callback):
	_fail("Unexpected service request")


func push(_target, _args = {}):
	_fail("Unexpected navigation")


func _fail(reason: String):
	if not failed:
		push_error(reason)
	failed = true


func redraw():
	if is_instance_valid(screen):
		root.remove_child(screen)
		screen.queue_free()
	screen = Control.new()
	root.add_child(screen)
	ui.full(screen)
	journal.build(self, screen)


func _find(tag: String, node: Node):
	if node.get_meta("qa", "") == tag:
		return node
	for child in node.get_children():
		var found = _find(tag, child)
		if found:
			return found
	return null


func _measure(label: String, operation: Callable):
	if failed:
		return
	var started = Time.get_ticks_usec()
	operation.call()
	var dispatch = Time.get_ticks_usec() - started
	for i in LAYOUT_FRAMES:
		await process_frame
	var elapsed = Time.get_ticks_usec() - started
	if round_index == 0:
		return
	if not samples.has(label):
		samples[label] = {"dispatch_us": [], "elapsed_us": [], "nodes": []}
	var sample = samples[label]
	sample.dispatch_us.append(dispatch)
	sample.elapsed_us.append(elapsed)
	sample.nodes.append(screen.find_children("*", "", true, false).size())


func _open(label: String, route: String, args: Dictionary, snapshot: Dictionary):
	page = route
	arg = args
	frame = snapshot
	await _measure(label, redraw)


func _click(label: String, tag: String):
	var button = _find(tag, screen)
	if not (button is Button) or not button.is_visible_in_tree() or button.disabled:
		_fail("Unavailable control: " + tag)
		return
	# Lookup is outside the timed portion; redraw is synchronous on either build.
	await _measure(label, func(): button.pressed.emit())


func _search(label: String, tag: String, text: String):
	var input = _find(tag, screen)
	if not (input is LineEdit):
		_fail("Missing search: " + tag)
		return
	input.text = text
	await _measure(label, func(): input.text_changed.emit(text))


func _heavy_notes() -> Dictionary:
	var snapshot = specimen.full.duplicate(true)
	var files = snapshot.evidence
	snapshot.notes = []
	for i in 128:
		var note = specimen.noted.notes[0].duplicate(true)
		note.from = files[i % files.size()].id
		note.to = files[(i + 1 + int(i / float(files.size()))) % files.size()].id
		note.at = snapshot.revision
		note.text = "%03d  %s" % [i+1, note.text]
		snapshot.notes.append(note)
	return snapshot


func _round(heavy: Dictionary):
	await _open("shelf", "journal", {"scope":0}, specimen.full)
	if journal.active.cards.size() != specimen.full.evidence.size():
		_fail("Missing public material")
	await _search("shelf_filter", "journal:search", "纸带")
	await _search("shelf_clear", "journal:search", "")
	await _open("steps", "history", {"mode":"steps"}, specimen.full)
	if journal.active.rows.size() != int(frame.revision) + 1:
		_fail("Missing public step")
	await _search("steps_filter", "history:search", "走在前面的钟")
	if journal.active.rows.size() != 1:
		_fail("Search fixture changed")
	await _search("steps_clear", "history:search", "")
	for i in 3:
		await _click("to_causal", "history:causal")
		if journal.active.rows.size() != frame.links.size():
			_fail("Missing public links")
		await _click("to_steps", "history:steps")
	await _open("notes_128", "notes", {}, heavy)
	await _search("notes_filter", "notes:search:to", "纸带")
	await _search("notes_clear", "notes:search:to", "")
	await _click("remove_prompt", "notes:remove:0")
	await _click("remove_cancel", "notes:cancel")
	# After all timings, verify the same final record is reachable on both
	# implementations. Do not include paging in the shared timing sequence.
	var last = _find("notes:last", screen)
	if last:
		last.pressed.emit()
	for i in LAYOUT_FRAMES:
		await process_frame
	if not _find("notes:remove:127", screen):
		_fail("Synthetic note missing")
	if heavy.notes.size() != 128:
		_fail("Local fixture was mutated")


func _run():
	root.content_scale_size = Vector2i(1600, 900)
	root.size = root.content_scale_size
	var path = OS.get_environment("EBONY_WORK").path_join("frames.json")
	if not FileAccess.file_exists(path):
		push_error("Set EBONY_WORK to the directory containing frames.json")
		quit(1)
		return
	specimen = JSON.parse_string(FileAccess.get_file_as_string(path))
	saves = specimen.saves
	var heavy = _heavy_notes()
	print("NOTEBOOK_INPUT ", JSON.stringify({"steps": specimen.full.history.size(),
		"evidence": specimen.full.evidence.size(), "links": specimen.full.links.size(),
		"synthetic_notes": heavy.notes.size(), "rounds": ROUNDS, "warmup": 1,
		"display": DisplayServer.get_name(), "layout_frames": LAYOUT_FRAMES}))
	for i in ROUNDS + 1:
		round_index = i
		await _round(heavy)
		if failed:
			quit(1)
			return
	for label in samples:
		var result = {"name":label, "samples":samples[label].dispatch_us.size()}
		for key in samples[label]:
			var values = samples[label][key]
			values.sort()
			result[key + "_median"] = values[values.size() >> 1]
			result[key + "_max"] = values.back()
		print("NOTEBOOK_BENCH ", JSON.stringify(result))
	quit(0)
