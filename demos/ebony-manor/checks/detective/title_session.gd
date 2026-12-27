extends "showcase.gd"
## Drive the two native title pages and a persisted investigation via Godot input.
## As with showcase.gd, EBONY_WORK must contain the isolated Windows user profile.

func send_key(code: int):
	for down in [true,false]:
		var key=InputEventKey.new()
		key.keycode=code
		key.pressed=down
		root.push_input(key,true)
	await settle(2)

func press_menu(id: String) -> bool:
	for hit in app.panel.hits:
		if hit[1] != id:
			continue
		var at = hit[0].get_center()
		p._hover(at)
		await process_frame
		p._button(at,true)
		p._button(at,false)
		await settle(2)
		return true
	return false

func run():
	if not work.is_absolute_path() or not OS.get_user_data_dir().replace("\\","/").begins_with(work.replace("\\","/")+"/"):
		quit(2)
		return
	if graphics:
		if not await WindowSetup.prepare(self):
			quit(2)
			return
	else:
		root.size=root.content_scale_size
	p=Pointer.new(self)
	app=load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(app)
	while app.screen=="loading":
		await process_frame
	await shot("01-manor",20)
	success=await inspect_pages()
	print("EBONY_TITLE ", "PASS" if success else "FAIL")
	if not success:
		printerr("At ",app.screen," ",d.page if d else "", " Available: ",p.available())
	app.finish()

func inspect_pages() -> bool:
	var clock_before=app._trial_frame.time
	if not await press_menu("language"):
		return false
	await shot("02-language")
	if not await press_menu("language"):
		return false
	app.panel.cover.focus_story(app)
	await send_key(KEY_UP)
	if app.panel.cover.options(app)[app.panel.cover.choice][0]!="detective":
		return false
	await send_key(KEY_ENTER)
	while app.screen == "loading":
		await process_frame
	d=app.detective
	if not d:
		return false
	await shot("03-detective",16)
	if d.page!="home" or d.frame.get("run_id") or app._trial_frame.time!=clock_before:
		return false
	await send_key(KEY_DOWN)
	await send_key(KEY_ENTER)
	if d.page!="saves":
		return false
	await send_key(KEY_ESCAPE)
	await send_key(KEY_N)
	if d.page!="setup":
		return false
	await shot("04-volumes")
	if not await route(["setup:full","setup:six","setup:campaign","setup:api"]):
		return false
	await shot("05-online")
	if not await route(["setup:offline","setup:begin","film_skip","field:pause","pause:home"]):
		return false
	var saved=d.frame.run_id
	await shot("06-continue",16)
	if not await click("home:back"):
		return false
	if app.screen!="menu":
		return false
	await send_key(KEY_D)
	if d.page!="home" or d.frame.run_id!=saved:
		return false
	await send_key(KEY_ENTER)
	if d.page!="field" or d.frame.run_id!=saved or d.frame.revision!=0:
		return false
	await shot("07-continued")
	if not await check_guidance():
		return false
	if not await route(["field:pause","pause:home","home:back"]):
		return false
	app.act("observe")
	await settle()
	if app.screen!="watch":
		return false
	app.act("menu")
	await shot("08-returned",18)
	return app.screen=="menu" and app._trial_frame.time==clock_before


func check_guidance() -> bool:
	# On a saved opening, preview a two-edge journey. Both the shortcut and the
	# visible button must lead to the ordinary confirmation, never skip it.
	var at := int(d.frame.time)
	await send_key(KEY_M)
	if not await click("map:I"):
		return false
	await shot("map-preview")
	if not await click("map:track") or d.page != "field" or not p.find("field:route"):
		return false
	await shot("tracked-route")
	await send_key(KEY_G)
	if d.page != "confirm" or d.arg.action.id != "move:C" or int(d.frame.revision) != 0:
		return false
	await shot("confirmation")
	if not await route(["confirm:back", "field:route", "confirm:go"]):
		return false
	if d.page == "film" and not await click("film_skip"):
		return false
	if d.page != "field" or d.frame.room != "C" or not p.find("field:route"):
		return false
	await shot("second-leg")
	await send_key(KEY_G)
	if d.page != "confirm" or d.arg.action.id != "move:I" or not await click("confirm:go"):
		return false
	if d.page == "film" and not await click("film_skip"):
		return false
	await shot("at-destination")
	return d.page == "field" and d.frame.room == "I" and int(d.frame.revision) == 2 \
			and int(d.frame.time) == at and not p.find("field:route") and not p.find("field:route_cancel")
