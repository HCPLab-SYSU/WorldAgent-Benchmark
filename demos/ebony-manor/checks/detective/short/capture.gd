extends "run.gd"
## Optional inspection of real windows. This is never invoked in the CPU matrix.
const WindowProbe = preload("../../cinema/window.gd")
var _shots := {}
var _capture_mode := false


func _play(plan: Dictionary) -> bool:
	if RenderingServer.is_render_loop_enabled() or OS.get_environment("EBONY_VIEWPORT").is_empty():
		return _fail("Stills need manual rendering and an offscreen window")
	if not await WindowProbe.prepare(self):
		return _fail("Unable to isolate the Godot window")
	_capture_mode = true
	return await super._play(plan)


func _capture(name: String) -> void:
	if name.is_empty() or _shots.has(name):
		return
	_shots[name] = true
	# Let entrance motion and the new camera settle before sampling.
	for _i in (32 if d.page in ["field", "short_result"] else 4):
		await process_frame
	for _i in 2:
		RenderingServer.force_draw(false, 1. / 30.)
		await process_frame
	var img := root.get_texture().get_image()
	if img.is_empty() or img.save_png(work.path_join(name+".png")) != OK:
		_fail("Missing image for "+name)


func _click(tag: String) -> bool:
	if _capture_mode and d != null and not d.busy:
		match tag:
			"setup:begin":
				await _capture("01-new")
			"field:actions":
				if d.frame.room in ["H","S","B","M"]:
					await _capture("02-field-"+d.frame.room)
			"short:continue":
				if not int(d.frame.revision):
					await _capture("03-opening")
				elif d.frame.last.speaker:
					await _capture("03-dialogue-"+d.frame.last.speaker)
			"short:steps":
				if d.frame.last.speaker:
					await _capture("03-dialogue-"+d.frame.last.speaker)
			"short:review":
				await _capture("05-draft")
			"short:commit":
				var current = d.arg.get("id","")
				if current in ["move:S", "wait", "ask:doctor", "search", "accuse"]:
					await _capture("04-confirm-"+current.replace(":","-"))
			"short:history":
				if d.frame.get("ending"):
					await _capture("06-ending")
		if error:
			return false
	return await super._click(tag)
