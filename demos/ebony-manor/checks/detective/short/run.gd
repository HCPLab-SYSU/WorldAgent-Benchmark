extends "../flow/run.gd"
## The same native viewport driver used for the long campaign. No virtual
## controller or hand-built world state enters this executable.

func _play(plan: Dictionary) -> bool:
	app = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(app)
	if not await _wait(func(): return app.screen != "loading" and app.detective != null,
			"native menu", 75.0):
		return false
	d = app.detective
	if not await _settle():
		return false
	if d.frame.get("api_ready",false):
		return _fail("Tests require a new process with no provider configuration")
	var unconfigured: bool = plan.get("unconfigured", false)
	var mode := "api" if unconfigured else "offline"
	for route in plan.routes:
		action = route.name
		if not await _sequence(route.start) or not await _settle():
			return false
		run_id = str(d.frame.get("run_id", ""))
		if run_id.length() != 32 or run_id in seen.values():
			return _fail("Missing a fresh run")
		if d.page != "short_result" or d.frame.revision != 0 or d.frame.full != route.full:
			return _fail("Unexpected opening")
		if not await _click("short:continue"):
			return false
		for step in route.steps:
			action = route.name + "/" + step.command
			if d.page != "field" or not await _perform(step) or not await _settle():
				return _fail("Expected field, action and result")
			var f: Dictionary = d.frame
			if d.page != "short_result" or f.run_id != run_id or f.mode != mode:
				return _fail("Unexpected result or mode")
			if f.api_ready or f.stats.generated or (not unconfigured and f.stats.fallback):
				return _fail("Unexpected provider access")
			var actual := {
				"command": f.history[-1].action, "revision": f.revision, "time": f.time,
				"room": f.room, "ending": f.ending.id if f.ending else "",
				"materials": f.evidence.map(func(item): return item.id),
				"success": f.last.success, "source": f.last.source,
			}
			for key in step.expect:
				if actual[key] != step.expect[key]:
					return _fail("%s diverged. %s vs %s" % [key, actual[key], step.expect[key]])
			trace.store_line(JSON.stringify({"run": run_id, "route": route.name, "actual": actual}))
			trace.flush()
			if not f.ending:
				if pointer.find("short:steps") and not await _sequence(["short:steps","short:back"]):
					return false
				if not await _click("short:continue"):
					return false
		if not d.frame.ending or d.frame.ending.id != route.ending:
			return _fail("Wrong final page")
		if not await _sequence(["short:history","history:steps","review:0"]) or not await _settle():
			return false
		if not d.review or d.frame.revision or d.frame.evidence or d.frame.actions:
			return _fail("Future evidence in review")
		if not await _click("review:exit") or not await _settle():
			return false
		if d.page != "short_result" or d.review or d.frame.ending.id != route.ending:
			return _fail("Lost the closing page after review")
		seen[route.name] = run_id
		print("SHORT ", route.name, " ", run_id, " ", route.ending, " ", d.frame.revision)
		if route != plan.routes.back() and not await _click("short:new"):
			return false
	return true


func _perform(step: Dictionary) -> bool:
	if action != "D/wait":
		return await _sequence(step.controls)
	if not await _sequence(step.controls.slice(0,2)) or not await _settle():
		return false
	# At 18:00 the proposed deadline starts at 18:10. Drag to quarter past,
	# then check that the minute key changes only the draft, not the world.
	var watch: Control
	for c in d.surface.find_children("*", "Control", true, false):
		if c.has_signal("adjusted"):
			watch = c
			break
	if not watch:
		return _fail("Missing clock control")
	var center := watch.get_global_rect().get_center()
	var radius := watch.size.x * .35
	var from := center + Vector2.UP.rotated(TAU / 6.) * radius
	var to := center + Vector2.RIGHT * radius
	var motion := InputEventMouseMotion.new()
	motion.position = from
	motion.global_position = from
	root.push_input(motion, true)
	var down := InputEventMouseButton.new()
	down.position = from
	down.global_position = from
	down.button_mask = MOUSE_BUTTON_MASK_LEFT
	down.button_index = MOUSE_BUTTON_LEFT
	down.pressed = true
	root.push_input(down, true)
	motion = InputEventMouseMotion.new()
	motion.position = to
	motion.relative = to - from
	motion.global_position = to
	motion.button_mask = MOUSE_BUTTON_MASK_LEFT
	root.push_input(motion, true)
	var up := InputEventMouseButton.new()
	up.position = to
	up.global_position = to
	up.button_index = MOUSE_BUTTON_LEFT
	root.push_input(up, true)
	await process_frame
	var submit: Button = pointer.find("short:commit")
	if not submit or not "18:15" in submit.text:
		return _fail("Dragging the minute hand did not set the intended time")
	for pressed in [true,false]:
		var key := InputEventKey.new()
		key.keycode = KEY_RIGHT
		key.pressed = pressed
		root.push_input(key,true)
	await process_frame
	if not "18:16" in submit.text or d.frame.time != 0 or d.frame.revision != 0:
		return _fail("Changing the proposed wait should not advance the case")
	return await _sequence(step.controls.slice(2))
