extends SceneTree
## Isolated close-up audit. Work files live under the temporary test project.
const FacePose=preload("res://expression.gd")
const Gait=preload("res://hero/gait.gd")
const Player=preload("res://company/player.gd")
const Stylist=preload("res://actors/artist.gd")
var surface:SubViewport
var camera:Camera3D
var podium:Node3D
var role:String
var face:MeshInstance3D
var facial:RefCounted
var failed:=false
var bounds:AABB
var model:Node3D
var motion:RefCounted

func _initialize():
	_run.call_deferred()

func ensure(condition:bool,reason:String):
	if not condition:
		push_error(role+" "+reason)
		failed=true

func _light(rotation:Vector3,tint:String,intensity:float):
	var light=DirectionalLight3D.new()
	podium.add_child(light)
	light.rotation_degrees=rotation
	light.light_color=Color(tint)
	light.light_energy=intensity

func _setup():
	surface=SubViewport.new()
	surface.size=Vector2i(528,586)
	surface.own_world_3d=true
	surface.msaa_3d=Viewport.MSAA_4X
	surface.render_target_update_mode=SubViewport.UPDATE_ALWAYS
	root.add_child(surface)
	podium=Node3D.new()
	surface.add_child(podium)
	camera=Camera3D.new()
	podium.add_child(camera)
	camera.current=true
	var world=WorldEnvironment.new()
	podium.add_child(world)
	var env=Environment.new()
	world.environment=env
	env.background_mode=Environment.BG_COLOR
	env.background_color=Color("#26313D")
	env.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color=Color("#D5DBED")
	env.ambient_light_energy=.414
	env.tonemap_mode=Environment.TONE_MAPPER_AGX
	env.tonemap_exposure=1.034
	_light(Vector3(-34,-29,0),"ffeacb",1.72)
	_light(Vector3(-34,138,0),"f4acca",1.62)
	_light(Vector3(-17,21,0),"edf4ff",.334)

func _values()->PackedFloat32Array:
	var a:=PackedFloat32Array()
	for i in face.get_blend_shape_count():
		a.append(face.get_blend_shape_value(i))
	return a

func _shot(label:String,seconds:float,speaking:float,feeling:String,angle:int=0,mode:int=0):
	var point=model.global_transform * (bounds.get_center()+Vector3(0,-.011,0))
	var aim:Vector3=point
	if mode==1:
		aim=Vector3(point.x,point.y*.542,0.)
		camera.fov=43.
	elif mode==2:
		aim=point-Vector3(0,.131,0)
		camera.fov=15.
	else:
		camera.fov=9.1
	camera.position=aim+Vector3.BACK.rotated(Vector3.RIGHT,-.077).rotated(Vector3.UP,deg_to_rad(angle))*2.82
	camera.look_at(aim)
	facial.update(seconds,speaking,feeling)
	for i in 2:await RenderingServer.frame_post_draw
	var img=surface.get_texture().get_image()
	ensure(img.save_png("res://"+role+"-"+label+".png")==OK,"Capture failed "+label)

func _check(name:String):
	role=name
	var state=GLTFState.new()
	var d=GLTFDocument.new()
	ensure(d.append_from_file("res://"+role+"_rig.glb",state)==OK,"Unreadable rig")
	if failed:return
	model=d.generate_scene(state)
	podium.add_child(model)
	face=null
	Stylist.dress(model,role)
	for part:MeshInstance3D in model.find_children("*","MeshInstance3D",true,false):
		if part.find_blend_shape_by_name(&"blink")>=0:face=part
	if role in ["old_lady","host"]:
		ensure(face==null,"A static head unexpectedly has a facial rig")
		var neutral=FacePose.new(model,role)
		neutral.update(.8,1.,"dead" if role=="host" else "worried")
		neutral.dispose()
		# Wait for Forward+ to consume the queued GLB material allocations before releasing them.
		await RenderingServer.frame_post_draw
		model.free()
		print(role," static head")
		return
	ensure(face!=null,"Missing face")
	if failed:return
	bounds=face.global_transform * face.mesh.get_aabb()
	facial=FacePose.new(model,role)
	motion=Gait.new(model) if role=="detective" else Player.new(role,model)
	facial.update(0.,0.)
	ensure(_values()[0] == 0.,"Actor should start with open eyes")
	var subset:=face.get_blend_shape_count()<11
	ensure(face.get_blend_shape_count() in [3,11],"Unexpected expression set")
	if not subset:ensure(role in ["detective","butler","pianist"],"Mouth action on an unexpected actor")
	var data:=face.mesh.surface_get_arrays(0)
	var shapes:=face.mesh.surface_get_blend_shape_arrays(0)
	ensure(shapes.size()==face.get_blend_shape_count(),"Incomplete GLB import")
	for j in shapes.size():
		var delta:=0.
		for i in data[0].size():
			var dpos:Vector3=shapes[j][0][i]
			if face.mesh.blend_shape_mode==Mesh.BLEND_SHAPE_MODE_NORMALIZED:dpos-=data[0][i]
			delta=maxf(delta,dpos.length())
		ensure(delta>.0002 and delta<.037,"Out-of-range shape "+str(j))
	facial.update(4.521,.761,"warm")
	var bookmark:=_values()
	model.visible=false
	facial.update(3.1,.39,"curious")
	ensure(bookmark==_values(),"Hidden faces should skip pose evaluation")
	model.visible=true
	if not subset:
		var t_probe:=1.67
		facial.update(t_probe,0.,"normal")
		var neutral:=_values()
		ensure(neutral[6]>.80 and neutral[7]+neutral[8]+neutral[9]+neutral[10]==0.,"Speaking at rest")
		for mood in ["curious","worried","warm"]:
			facial.update(t_probe,0.,mood)
			var slot:int={"curious":3,"worried":4,"warm":5}[mood]
			ensure(_values()[slot]>neutral[slot]+.35,"No distinguishable expression for "+mood)
	var range_min:=0.
	var range_max:=0.
	var blink_count:=0
	var eyes_closed:=false
	var t_close:=0.
	var t_open:=0.
	var t_round:=0.
	var t_rest:=0.
	var peak:=[0.,0.,0.]
	for i in range(1801):
		var t=i/60.
		facial.update(t,1.,"normal")
		var f:=_values()
		ensure(f[0]>=0. and f[0]<=1.,"Blink out of bounds")
		if i<300 and f[0]>peak[0]:
			t_close=t;peak[0]=f[0]
		var closed:=f[0]>.71
		if closed and not eyes_closed:blink_count+=1
		eyes_closed=closed
		range_min=minf(range_min,f[1])
		range_max=maxf(range_max,f[1])
		if subset:continue
		if i<300 and f[0]<.001:
			if f[7]>peak[1]:t_open=t;peak[1]=f[7]
			if f[9]>peak[2]:t_round=t;peak[2]=f[9]
			if f[7]==0. and f[9]==0.:t_rest=t
		ensure(f[6]+f[7]+f[8]+f[9]+f[10]<1.,"Broad mouth overdrive")
	facial.update(4.521,.761,"warm")
	ensure(bookmark==_values(),"Seek did not return to the same expression")
	facial.update(.453,1.,"dead")
	var rest_dead:=_values()
	facial.update(100.,.2,"dead")
	ensure(rest_dead==_values() and rest_dead[0]==1.,"Dead pose should remain still")
	for index in range(1,rest_dead.size()):
		ensure(rest_dead[index]==.0,"Unexpected eye movement or speech")
	ensure(blink_count>4 and blink_count<16,"Blink count out of expected interval")
	ensure(range_max>.14 and range_min<-.14,"Incomplete horizontal glance range")
	print(role," ",face.get_blend_shape_count()," shapes; blinks ",blink_count," peak ",peak," seconds ",[t_rest,t_close,t_open,t_round]," bounds ",bounds)
	if not subset:
		ensure(peak[1]>.45 and peak[2]>.65,"No visible speech peaks")
	await _shot("rest",t_rest,0.,"normal")
	await _shot("blink",t_close,0.,"normal")
	if not subset:
		await _shot("open",t_open,1.,"normal")
		await _shot("round",t_round,1.,"normal")
		await _shot("curious",1.4,0.,"curious",32)
		await _shot("warm",t_rest,0.,"warm")
		await _shot("worried",t_rest,0.,"worried")
		await _shot("side",t_open,.95,"worried",-55,2)
		await _shot("full",t_rest,0.,"normal",36,1)
	for i in 3:
		var phase:float=TAU*(.14+i*.245)
		var at:=1.3+i*.359
		if role=="detective":
			motion.sample(phase,1.,at*460.)
		else:
			motion.apply({"phase":phase,"walk":1.,"status":"active"},at*460.)
		await _shot("stride-"+str(i),at,.54,"curious",12+i*24,2 if i==1 else 1)
	motion=null
	facial.dispose()
	model.free()

func _run():
	_setup()
	var names:=OS.get_environment("FACIAL_CHECK").split(",",false)
	if names.is_empty():names=PackedStringArray(["detective","pianist","butler"])
	for id in names:await _check(id)
	print("face check ",not failed)
	quit(1 if failed else 0)

