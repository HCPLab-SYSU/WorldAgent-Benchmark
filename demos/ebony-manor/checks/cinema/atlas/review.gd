extends SceneTree
const Setup=preload("../window.gd")
var app
var f
var out = OS.get_environment("EBONY_WORK")
var video = "--record-atlas" in OS.get_cmdline_user_args()
var gfx = DisplayServer.get_name()!="headless"
var frames=0

func _initialize():
	call_deferred("run")

func snap(label:String):
	if gfx:
		app.panel.queue_redraw()
		await RenderingServer.frame_post_draw
		var img=root.get_texture().get_image()
		if video:
			img.save_jpg(out.path_join("v%04d.jpg"%frames),.93)
			frames+=1
		else:
			img.save_png(out.path_join(label+".png"))
	else:
		await process_frame

func key(code:int):
	var k=InputEventKey.new()
	k.keycode=code
	k.pressed=true
	f.consume(k)

func mouse(at:Vector2,button:int,down:bool):
	var input = InputEventMouseButton.new()
	input.position=at
	input.button_index=button
	input.pressed=down
	root.push_input(input,true)

func hit(id:String):
	for entry in app.panel.hits:
		if entry[1]==id:
			mouse(entry[0].get_center(),MOUSE_BUTTON_LEFT,true)
			mouse(entry[0].get_center(),MOUSE_BUTTON_LEFT,false)
			return
	assert(false,"Missing graph button "+id)

func controls():
	var a=f.atlas
	var b=a.board
	var p=b.origin+Vector2(284,410)*b.scale
	mouse(p,MOUSE_BUTTON_LEFT,true)
	mouse(p,MOUSE_BUTTON_LEFT,false)
	assert(a.selected==1 and not a.automatic)
	p=b.origin+Vector2(1448,175)*b.scale
	mouse(p,MOUSE_BUTTON_LEFT,true)
	mouse(p,MOUSE_BUTTON_LEFT,false)
	assert(a.selected==15 and b.paths.active_path==[0,8,12,13,14,15])
	await snap("alternative")
	key(KEY_H)
	await snap("clean")
	assert(a.minimal and app.panel.hits.is_empty())
	p=b.origin+Vector2(1448,699)*b.scale
	mouse(p,MOUSE_BUTTON_LEFT,true)
	mouse(p,MOUSE_BUTTON_LEFT,false)
	assert(a.selected==19 and a.board.paths.active_path.back()==19)
	key(KEY_H)
	await snap("restore")
	hit("atlas/all")
	await snap("all")
	assert(b.paths.overview)
	hit("atlas/open/3")
	await snap("focused")
	hit("atlas/fit")
	await snap("fit")
	mouse(p,MOUSE_BUTTON_WHEEL_UP,true)
	assert(a.zoom>1.)
	mouse(p,MOUSE_BUTTON_LEFT,true)
	var motion=InputEventMouseMotion.new()
	motion.position=p+Vector2(26,0)
	motion.button_mask=MOUSE_BUTTON_MASK_LEFT
	root.push_input(motion,true)
	mouse(motion.position,MOUSE_BUTTON_LEFT,false)
	assert(a.pan!=Vector2.ZERO)
	hit("atlas/fit")
	assert(a.pan==Vector2.ZERO and a.zoom==1.)
	hit("atlas/toggle")
	assert(not a.enabled)
	hit("atlas/toggle")
	hit("atlas/trace")
	assert(a.mode==2)
	hit("atlas/world")
	assert(a.mode==1)
	hit("atlas/chapter/0")
	assert(a.board.rec.chapter==0)
	hit("atlas/chapter/3")
	hit("atlas/fit")
	assert(a.mode==0 and a.board.rec.chapter==3)
	print("ATLAS POINTER PASS")

func run():
	if not out.is_absolute_path() or not OS.get_user_data_dir().replace("\\","/").begins_with(out+"/"):
		quit(2)
		return
	if gfx and not await Setup.prepare(self):
		quit(2)
		return
	app=load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen=="loading":await process_frame
	app.set_process(false)
	f=app.feature
	app.act("story")
	app.flash=0.
	if video:
		await movie()
	else:
		await review()
	print("ATLAS CHECK COMPLETE ",frames)
	app.finish()

func review():
	for n in 8:
		var stop=f.atlas.board.rec.boundary(n)
		f.playing=true
		f.seek(stop-.08)
		f.advance(.1)
		assert(f.atlas.active and f.atlas.unlocked==n)
		var rec=f.atlas.board.rec
		for entry in rec.board:
			var c=f.data.cuts[entry[0]]
			assert(c.chapter==n and c.id!="" and c.start+c.duration<=stop*30.+.01)
			assert(rec.photo(entry[0])!=null)
		f.advance(10.)
		f.atlas.board.paths.focus(n,-1)
		await snap("story%d"%n)
		if n==7 and gfx:
			hit("atlas/all")
			await snap("eight")
			hit("atlas/open/7")
			f.atlas.restart()
			f.advance(10.)
		var paths=f.atlas.board.paths
		assert(paths.boxes.size()==26)
		assert(paths.make_page(n).names.size()==26)
		for i in range(8,26):
			paths.focus(n,i)
			assert(paths.active_path.has(i) and paths.active_path[0]==0 and paths.active_path.back() in paths.FINISH)
			for j in range(1,paths.active_path.size()):
				var step=paths.active_path[j]
				var prev=paths.active_path[j-1]
				assert(paths.edges.any(func(e):return e[0]==prev and e[1]==step))
		paths.focus(n,-1)
		if n==3 and gfx:
			await controls()
			f.atlas._preview=false
			f.atlas.restart()
			f.advance(10.)
		if n==0:
			key(KEY_SPACE)
			var at=f.atlas.age
			f.advance(6.)
			assert(at==f.atlas.age and f.seconds==stop)
			key(KEY_SPACE)
		assert(rec.comparison.size()==6)
		for i in 115:f.advance(.1)
		await snap("echo%d"%n)
		if n in [2,3,4,5,7]:
			for i in 72:f.advance(.1)
			await snap("world%d"%n)
			assert(f.atlas.mode==1)
			if n==3:
				assert(rec.before.powered and not rec.after.powered and rec.after.fuel==0)
				assert(rec.rows[0].seq==4656 and rec.rows[1].seq==4657)
				assert(rec.date(rec.rows[1].time).ends_with("07:36"))
		key(KEY_TAB)
		key(KEY_RIGHT)
		await snap("node%d"%n)
		key(KEY_G)
		assert(not f.atlas.active and f.seconds==stop)
		f.seek(stop-.06)
		f.playing=true
		f.advance(.08)
		f.suspend(true)
		f.advance(3.)
		assert(f.atlas.age==0)
		f.suspend(false)
		for i in 310: f.advance(.1)
		assert(not f.atlas.active and (f.seconds>stop or f.ui().end))
		print("ATLAS CHAPTER ",n+1," PASS")
	f.seek(0.)
	key(KEY_G)
	assert(not f.atlas.active)
	f.manual=true
	f.playing=true
	f.seek(f.data.chapters[1].start-.03)
	f.advance(.06)
	assert(f.waiting and not f.atlas.active)
	key(KEY_SPACE)
	assert(f.atlas.active and not f.waiting)
	key(KEY_G)
	f.manual=false
	f.atlas.enabled=false
	f.playing=true
	f.seek(f.data.chapters[1].start-.01)
	f.advance(.04)
	assert(not f.atlas.active)
	f.leave()

func movie():
	var stop=f.data.chapters[4].start
	f.seek(stop-7.)
	print("CAPTURE FROM ",Engine.get_process_frames())
	for i in 40*24:
		if Engine.get_write_movie_path().is_empty():
			await snap("")
		else:
			app.panel.queue_redraw()
			await process_frame
		f.advance(1./24.)
	print("CAPTURE TO ",Engine.get_process_frames())
	f.leave()
