extends SceneTree
const Setup=preload("../window.gd")
const Shots=preload("res://cinema/views/positions.gd")
const Pathway=preload("res://cinema/views/grounds.gd")
var app
var cam
var work=OS.get_environment("EBONY_WORK")
func _initialize():
	call_deferred("run")
func snap(id:String,eye:Vector3,aim:Vector3,fov:float,place:String,inside:bool,day:=.22):
	var view={"room":place,"mode":"menu","aim":aim,"yaw":atan2(eye.x-aim.x,eye.z-aim.z),"daylight":day,"inside":inside,"ambience":app.time}
	cam.position=eye
	cam.fov=fov
	cam.look_at(aim)
	app.stage.reveal(cam,app._trial_frame,view)
	for k in 4: await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_webp(work.path_join(id+".webp"),true,.94)
func run():
	if not await Setup.prepare(self):
		quit(2)
		return
	app=load("res://main/game.tscn").instantiate()
	root.add_child(app)
	while app.screen=="loading":await process_frame
	cam=app.rig.lens
	app.set_process(false)
	app.panel.hide()
	app.cast.hide()
	cam.near=.035
	await snap("winter",Vector3(-25,16,45),Vector3(-2,6.5,9),42.,"estates",false,.09)
	app.finish()
