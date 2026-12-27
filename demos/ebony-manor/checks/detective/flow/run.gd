extends SceneTree
## External UI acceptance runner. Loaded with --script, never part of the PCK.
## Only the same public projection a player sees is read from the application.

const Pointer = preload("pointer.gd")
var pointer
var app
var d
var work := OS.get_environment("EBONY_FLOW_WORK").replace("\\", "/").simplify_path()
var run_id := ""
var error := ""
var action := "boot"
var seen: Dictionary = {}
var trace: FileAccess
var all_lines := false
var resume_id := OS.get_environment("EBONY_FLOW_RESUME")


func _initialize():
	call_deferred("_run")


func _run():
	if not work.is_absolute_path() or work == "/":
		quit(2)
		return
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").simplify_path()
	var user := OS.get_user_data_dir().replace("\\", "/").simplify_path()
	if local != work.path_join("Local") or not user.begins_with(work.path_join("User/")):
		printerr("Expected an isolated player profile")
		quit(2)
		return
	if not OS.get_cmdline_user_args().has("--detective-data=" + work.path_join("save")):
		printerr("Expected a disposable detective save directory")
		quit(2)
		return
	if DisplayServer.get_name() == "headless":
		# Godot starts the dummy viewport at 64 x 64 even with a logical 16:9 size.
		root.size = root.content_scale_size
	trace = FileAccess.open(work.path_join("resume.jsonl" if resume_id else "progress.jsonl"), FileAccess.WRITE)
	pointer = Pointer.new(self)
	var plan = JSON.parse_string(FileAccess.get_file_as_string(work.path_join("route.json")))
	var ok = await _play(plan)
	var receipt = {
		"ok": ok, "error": error, "run_id": run_id, "pressed": pointer.pressed,
		"scrolled": pointer.scrolled, "seen": seen, "last_command": action,
		"revision": d.frame.get("revision", -1) if d else -1,
		"page": d.page if d else "", "available": pointer.available() if not ok else [],
		"mode": DisplayServer.get_name(), "viewport": str(root.get_visible_rect().size),
	}
	trace.close()
	var out := FileAccess.open(work.path_join("reopened.json" if resume_id else "received.json"), FileAccess.WRITE)
	out.store_line(JSON.stringify(receipt, "  "))
	out.close()
	print("EBONY_NATIVE_FLOW ", JSON.stringify(receipt))
	# The normal close path must drain writes and close only its own child.
	if is_instance_valid(app):
		app.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	else:
		quit(2)


func _fail(reason: String) -> bool:
	if error.is_empty():
		error = "%s: %s" % [action, reason]
		printerr("FAIL ", error)
	return false


func _wait(condition: Callable, why: String, seconds := 15.0) -> bool:
	var start := Time.get_ticks_msec()
	while not condition.call():
		if Time.get_ticks_msec() - start > seconds * 1000:
			return _fail("Timeout waiting for " + why)
		# The backend runs in real time, independent of --fixed-fps.
		OS.delay_msec(3)
		await process_frame
	return true


func _settle() -> bool:
	if not await _wait(func(): return not d.busy, "local transaction", 40.0):
		return false
	# Allow queued page replacement and the following container layout pass.
	for _i in 3:
		await process_frame
	return true


func _click(tag: String) -> bool:
	var ready = func():
		if d.busy:
			return false
		var button = pointer.find(tag)
		return button != null and not button.disabled
	if not await _wait(ready, tag, 8.0):
		return false
	if not await pointer.click(tag):
		return _fail(pointer.error)
	return true


func _sequence(tags: Array) -> bool:
	for tag in tags:
		if not await _click(tag):
			return false
	return true


func _observation() -> Dictionary:
	var f: Dictionary = d.frame
	var ch: Dictionary = f.chronicle
	var t = ch.task if ch.task != null else {}
	var actions: Array = f.actions.map(func(a): return a.id)
	actions.sort()
	return {
		"revision": f.revision, "chapter": f.chapter, "room": f.room, "time": f.time,
		"phase": ch.phase, "task": t.get("id", ""), "kind": t.get("kind", ""),
		"attempts": t.get("attempts", 0), "notice": ch.notice,
		"evidence": f.evidence.map(func(e): return e.id), "actions": actions,
		"beats": ch.beats.size(), "ending": f.ending.id if f.ending else "",
	}


func _check(expected: Dictionary) -> bool:
	if d.frame.get("run_id", "") != run_id or d.frame.get("mode") != "offline":
		return _fail("Unexpected session or mode")
	if d.frame.get("api_ready", false) or not d.frame.get("campaign", false):
		return _fail("Expected an unconfigured long campaign")
	var observed := _observation()
	for key in expected:
		if observed[key] != expected[key]:
			return _fail("Public %s: got %s, wanted %s" % [key, observed[key], expected[key]])
	if d.frame.stats.generated or d.frame.stats.fallback:
		return _fail("Offline game requested or failed over from a provider")
	if d.page != "home":
		if not d.director.active or d.director.room != d.frame.room or not d.director.camera.current:
			return _fail("The 3D stage did not follow the room or lost its camera")
		if not d.director.camera.global_transform.is_finite():
			return _fail("Non-finite stage camera transform")
	return true


func _compact(text: String) -> String:
	return text.replace(" ", "").replace("\n", "").replace("\r", "").replace("　", "")


func _read_scene() -> bool:
	if d.film.card and not await _click("film_next"):
		return false
	var lines: Array = d.frame.chronicle.beats
	for index in lines.size():
		if d.page != "film" or d.film.card or d.film.index != index:
			return _fail("The reader skipped a line at %d" % index)
		var caption = d.film._print
		var rendered = _compact("".join(caption.rows))
		if rendered != _compact(lines[index].text) or rendered.is_empty():
			return _fail("Caption does not match the public dialogue at %d" % index)
		if not Rect2(Vector2.ZERO, caption.size).encloses(caption.band):
			return _fail("Caption outside viewport at %d" % index)
		seen["subtitles"] = seen.get("subtitles", 0) + 1
		if not await _click("film_next"):
			return false
	return true


func _present(expected: Dictionary, opening := false, restoring := false) -> bool:
	if d.page == "film":
		if opening:
			if not await _sequence(["film_next", "film_next", "film_prev", "film_log"]):
				return false
			if not pointer.find("film_seek_1") or pointer.find("film_seek_2"):
				return _fail("Transcript exposed unread lines or lost the next spoken line")
			if not await _click("film_log_back"):
				return false
			seen["opening_controls"] = true
		if all_lines and not restoring:
			if not await _read_scene():
				return false
		elif not await _click("film_skip"):
			return false
		if not await _settle():
			return false
		seen["scenes"] = seen.get("scenes", 0) + 1
	if d.page == "material":
		if not await _click("material:close") or not await _settle():
			return false
		seen["material_pages"] = seen.get("material_pages", 0) + 1
	var target = {
		"investigate": "field", "strategy": "confirm", "interval": "interval",
		"task": "artifact" if expected.kind == "artifact" else "lab",
		"final": "trial", "terminal": "ending",
	}.get(expected.phase)
	if d.page == "field" and target in ["lab", "artifact", "trial"]:
		var tag := "field:trial" if target == "trial" else "field:task"
		if not await _click(tag):
			return false
	if d.page != target:
		return _fail("On page %s, wanted %s for %s (restore=%s)" % [d.page, target, expected.phase, restoring])
	if expected.attempts > 0:
		if not await _sequence(["lab:close", "field:task"]) or not _check(expected):
			return false
		seen["retry"] = true
	if not expected.kind.is_empty():
		seen[expected.kind] = true
	return true


func _archives(expected: Dictionary) -> bool:
	# Save a link between the two items, with the text intentionally left empty.
	if not await _sequence(["field:journal", "journal:notes", "notes:save"]) or not await _settle():
		return false
	if d.frame.notes.size() != 1 or int(d.frame.notes[0].at) != int(expected.revision):
		return _fail("An evidence link was not saved with its originating revision")
	if not await _sequence(["notebook:back", "notebook:back"]):
		return false
	# A review before both discoveries must not expose the evidence or the note.
	if not await _sequence(["field:history", "history:steps", "review:0"]) or not await _settle():
		return false
	if not d.review or d.frame.revision != 0 or d.frame.evidence or d.frame.actions or d.frame.notes:
		return _fail("Read-only review revealed future evidence or live actions")
	if not await _click("review:exit") or not await _settle() or not _check(expected):
		return false
	seen["sealed_review"] = true
	# Fork the first step, then resume the original investigation from its own slot.
	if not await _sequence(["field:history", "history:steps", "step:0", "fork:0", "fork:confirm"]):
		return false
	if not await _settle():
		return false
	if d.frame.run_id == run_id or d.frame.parent_id != run_id or d.frame.fork_revision != 0:
		return _fail("Fork lost its parent or replaced the parent save")
	if d.review or d.frame.revision != 0 or d.frame.evidence or d.frame.notes:
		return _fail("Fork inherited evidence from a future revision")
	seen["fork"] = true
	if d.page == "film":
		if not await _click("film_skip") or not await _settle():
			return false
	if not await _sequence(["field:pause", "pause:saves", "saves:" + run_id]):
		return false
	if not await _settle() or not _check(expected) or not await _present(expected, false, true):
		return false
	seen["reload"] = true
	if d.frame.notes.size() != 1:
		return _fail("Parent lost saved evidence link after fork and reload")
	if not await _sequence(["field:journal", "journal:notes", "notes:remove:0", "notes:confirm"]):
		return false
	if not await _settle() or d.frame.notes:
		return _fail("Could not remove test link")
	if not await _sequence(["notebook:back", "notebook:back"]):
		return false
	seen["notes"] = true
	return true


func _play(plan: Dictionary) -> bool:
	all_lines = plan.all_lines
	app = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(app)
	if not await _wait(func(): return app.screen != "loading" and app.detective != null, "main scene", 75.0):
		return false
	d = app.detective
	if not await _settle():
		return false
	if resume_id:
		run_id = resume_id
		var final = plan.steps[-1].expect
		if not _check(final) or not await _click("home:continue") or not await _settle():
			return false
		if d.page == "film" and final.beats > 0:
			return _fail("A fully read scene was repeated on restart")
		return _check(final) and await _present(final, false, true)
	if not await _click("home:new"):
		return false
	if not await _sequence(["setup:campaign", "setup:offline"]):
		return false
	if plan.story and not await _click("setup:sample"):
		return false
	if not await _click("setup:begin") or not await _settle():
		return false
	run_id = str(d.frame.get("run_id", ""))
	if run_id.length() != 32:
		return _fail("No run ID after starting the campaign")
	if not _check(plan.initial) or not await _present(plan.initial, true):
		return false
	for row in plan.steps:
		action = row.command
		var expected: Dictionary = row.expect
		var before: int = pointer.pressed
		if not await _sequence(row.buttons) or not await _settle() or not _check(expected):
			return false
		if d.frame.history[-1].action != action:
			return _fail("Unexpected action in game history")
		if not await _present(expected):
			return false
		if expected.evidence.size() == 2 and d.page == "field" and not seen.has("reload"):
			if not await _archives(expected):
				return false
		trace.store_line(JSON.stringify({
			"revision": d.frame.revision, "chapter": d.frame.chapter, "action": action,
			"page": d.page, "room": d.frame.room, "materials": d.frame.evidence.size(),
			"clicks": pointer.pressed - before,
		}))
		trace.flush()
		if d.page in ["interval", "ending"]:
			print("FLOW chapter ", d.frame.chapter, " reached ", d.page, " after ", d.frame.revision)
	if not seen.has("reload") or not seen.has("opening_controls"):
		return _fail("Expected review, reload and opening controls")
	return true
