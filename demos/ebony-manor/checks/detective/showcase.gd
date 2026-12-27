extends SceneTree
## Offline integration tour. This external script drives only its own viewport.
const Pointer = preload("flow/pointer.gd")
const WindowSetup = preload("../cinema/window.gd")
var p
var app
var d
var work = OS.get_environment("EBONY_WORK")
var graphics = DisplayServer.get_name() != "headless"
var success = true

func _initialize():
	call_deferred("run")

func settle(count := 4):
	for i in count:
		await process_frame
	while d and d.busy:
		await process_frame
	for i in 3:
		await process_frame

func shot(label: String, count: int = 5):
	await settle(count)
	if graphics:
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png(work.path_join(label+".png"))
	print("VISIT ",label,"    ",d.page if d else app.screen)

func click(tag: String):
	if not success:
		return false
	await settle(1)
	if not await p.click(tag):
		printerr(p.error)
		success = false
		return false
	await settle(2)
	return true

func route(tags):
	for tag in tags:
		if not await click(tag):
			return false
	return true

func run():
	if not work.is_absolute_path() or not OS.get_user_data_dir().replace("\\","/").begins_with(work+"/"):
		quit(2)
		return
	if graphics:
		if not await WindowSetup.prepare(self):
			quit(2)
			return
	else:
		root.size = root.content_scale_size
	p = Pointer.new(self)
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen == "loading":
		await process_frame
	await shot("01-title",22)
	var hit = Vector2.ZERO
	for option in app.panel.hits:
		if option[1] == "detective":
			hit = option[0].get_center()
	if hit != Vector2.ZERO:
		p._hover(hit)
		await process_frame
		p._button(hit,true)
		p._button(hit,false)
		await process_frame
	d = app.detective
	if not d:
		printerr("No detective entry")
		quit(2)
		return
	await shot("02-desk")
	success = await play()
	print("SHOWCASE ", "PASS" if success else "FAIL", "    presses=",p.pressed)
	app.finish()

func play():
	if not await click("home:new"):
		return false
	await shot("03-new")
	if not await click("setup:begin"):
		return false
	await shot("04-opening")
	if not await click("film_next"):
		return false
	await shot("05-arrive",17)
	if not await click("film_skip"):
		return false
	await shot("06-hall",30)
	if not await click("field:map"):
		return false
	await shot("07-map")
	if not await route(["map:T","map:close","field:actions"]):
		return false
	await shot("08-actions")
	if not await route(["action:visit:clock","confirm:go"]):
		return false
	await shot("09-clock",13)
	if not await click("film_next"):
		return false
	await shot("10-pianist",18)
	if not await click("film_skip"):
		return false
	await shot("11-dial")
	if not await route(["lab:close","field:history","history:steps","step:1"]):
		return false
	await shot("12-trace")
	if not await route(["notebook:back","field:pause"]):
		return false
	await shot("13-pause")
	d.to_menu()
	await shot("14-menu",19)
	for mode in ["observe","wander","salon","cinema"]:
		app.act(mode)
		await shot("15-"+mode,8)
		app.act("menu")
		await settle()
	app.act("detective")
	await settle()
	if not await click("home:continue"):
		return false
	await shot("16-resume")
	return d.page=="lab" and d.frame.revision==1
