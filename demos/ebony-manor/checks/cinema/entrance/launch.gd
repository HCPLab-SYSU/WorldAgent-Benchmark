extends SceneTree
## Load the actual project entrance, not an embedded scene. Can also be run
## against an earlier game/ directory (no dependencies on new game members).
const Setup = preload("../window.gd")
var output := OS.get_environment("EBONY_WORK")
var graphics := DisplayServer.get_name() != "headless"


func _initialize():
	call_deferred("_run")


func _run():
	if not output.is_absolute_path() or AudioServer.get_driver_name() != "Dummy" or \
			not OS.get_user_data_dir().replace("\\", "/").to_lower().begins_with(output.replace("\\", "/").to_lower() + "/"):
		quit(2)
		return
	if graphics and not await Setup.prepare(self):
		quit(2)
		return
	var start := Time.get_ticks_msec()
	var game = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(game)
	while game.screen == "loading":
		await process_frame
	if game.screen != "menu":
		printerr("Expected the regular main menu")
		quit(1)
		return
	if graphics:
		await RenderingServer.frame_post_draw
	var ready_ms := Time.get_ticks_msec() - start
	for i in 20:
		await process_frame
	var stats := {"ready_ms": ready_ms, "roles": game.cast.nodes.size(),
		"rooms": game.stage.sections.size(), "portraits": game.feature.titles.dialogue.portraits.size(),
		"static_peak_bytes": OS.get_static_memory_peak_usage(), "viewport": str(root.size)}
	if graphics:
		stats.texture_bytes = RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED)
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png(output.path_join("title.png"))
	var file := FileAccess.open(output.path_join("startup.json"), FileAccess.WRITE)
	file.store_string(JSON.stringify(stats))
	file.close()
	print("ENTRY PROFILE ", JSON.stringify(stats))
	game.finish()
