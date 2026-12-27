extends SceneTree
## Offline character study. Reuses runtime GLB loading, wardrobe, posture and face.
const Props = preload("res://manor/props.gd")
const Artist = preload("res://actors/artist.gd")
const Adornments = preload("res://actors/company/adornments.gd")
const Detective = preload("res://actors/hero/gait.gd")
const Company = preload("res://actors/company/player.gd")
const Face = preload("res://actors/face/expression.gd")

# Eye level in neutral rig space, before the runtime skeleton poses are applied.
const EYES := {
	"detective":Vector3(.011,1.788,.105),
	"pianist":Vector3(-.01,1.755,.106),
	"butler":Vector3(.150,1.787,-.079),
	"doctor":Vector3(-.005,1.692,.135),
	"gardener":Vector3(.002,1.631,.102),
	"merchant":Vector3(-.007,1.632,.137),
	"writer":Vector3(.005,1.664,.121),
	"nurse":Vector3(-.006,1.537,.115),
	"hunter":Vector3(-.003,1.661,.110),
	"maid":Vector3(.002,1.530,.131),
	"cook":Vector3(.004,1.485,.112),
	"host":Vector3(.005,1.706,.105),
	"old_lady":Vector3(0.,1.532,.080),
}
# Body yaw, time for sampling the rest gesture, vertical field and eye line.
const SITTINGS := {
	"detective": Vector4(-24,660,.456,.385),
	"pianist": Vector4(-22,430,.432,.384),
	"butler": Vector4(-34,1100,.46,.385),
	"doctor": Vector4(31,430,.452,.382),
	"gardener": Vector4(-25,870,.53,.392),
	"merchant": Vector4(14,450,.451,.381),
	"writer": Vector4(-16,1500,.45,.38),
	"nurse": Vector4(23,1100,.49,.397),
	"hunter": Vector4(23,150,.538,.392),
	"maid": Vector4(-19,580,.432,.388),
	"cook": Vector4(-16,740,.585,.442),
	"host": Vector4(-25,0,.457,.39),
	"old_lady": Vector4(17,690,.47,.38),
}
# Small sitting adjustments added to the standard rest gesture, in degrees.
const INCLINATION := {
	"detective": Vector3(2,0,-3),
	"pianist": Vector3(2,0,-3),
	"butler": Vector3(1,5,2),
	"doctor": Vector3(3,-6,1),
	"cook": Vector3(-1,5,0),
	"hunter": Vector3(0,-12,1),
	"writer": Vector3(-1,0,2),
	"host": Vector3(14,-2,4),
	"old_lady": Vector3(-2,3,-3),
}
var lights := Node3D.new()
var key := SpotLight3D.new()
var rim: DirectionalLight3D
var plate: SubViewport
var lens: Camera3D
var print_frame := SubViewport.new()

# Resolve the four subpixels against their own coverage, never a matte colour.
# A small edge-stopping filter softens the falloff across larger cloth panels.
const PRINT := """
shader_type canvas_item;
render_mode unshaded, blend_disabled;
void fragment() {
	vec4 sum = vec4(0.);
	for (int y = -1; y <= 1; y += 2) {
		for (int x = -1; x <= 1; x += 2) {
			vec4 p = texture(TEXTURE, UV + vec2(float(x),float(y)) * TEXTURE_PIXEL_SIZE * .5);
			sum += vec4(p.rgb * p.a, p.a);
		}
	}
	vec3 col = sum.rgb / max(.001,sum.a);
	vec3 color_sum = col;
	float weight = 1.;
	for (int i = -2; i <= 2; i++) {
		vec4 n = texture(TEXTURE, UV + vec2(1.53,2.06)*float(i)*TEXTURE_PIXEL_SIZE);
		vec3 contrast = col - n.rgb;
		float factor = n.a/(1.+dot(contrast,contrast)*68.);
		color_sum += n.rgb * factor;
		weight += factor;
	}
	col = mix(col, color_sum/weight, .46);
	float light = dot(col, vec3(.22,.69,.09));
	col = mix(vec3(light),col,.90);
	col = col * vec3(.994,.966,.917) + vec3(.021,.016,.032)*(1.-light);
	vec2 dist = (UV - vec2(.5,.39))*vec2(.84,1.15);
	float shade = smoothstep(.07,.72,length(dist));
	col *= 1.-.30*shade;
	COLOR = vec4(col*step(.001,sum.a), sum.a*.25);
}
"""


func _print_setup():
	print_frame.size = plate.size/2
	print_frame.transparent_bg = true
	print_frame.disable_3d = true
	print_frame.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(print_frame)
	var paper := TextureRect.new()
	paper.texture = plate.get_texture()
	paper.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	paper.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	paper.size = print_frame.size
	var ink := ShaderMaterial.new()
	ink.shader = Shader.new()
	ink.shader.code = PRINT
	paper.material = ink
	print_frame.add_child(paper)


func _initialize():
	_develop.call_deferred()


func _light(pitch:float, yaw:float, tone:String, power:float) -> DirectionalLight3D:
	var lamp := DirectionalLight3D.new()
	lights.add_child(lamp)
	lamp.rotation_degrees = Vector3(pitch,yaw,0.)
	lamp.light_color = Color(tone)
	lamp.light_energy = power
	return lamp


func _setup():
	plate = SubViewport.new()
	plate.size = Vector2i(1024,1280)
	plate.own_world_3d = true
	plate.transparent_bg = true
	plate.msaa_3d = Viewport.MSAA_4X
	plate.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(plate)
	lens = Camera3D.new()
	plate.add_child(lens)
	plate.add_child(lights)
	lens.current = true
	lens.far = 4.
	var env := Environment.new()
	lens.environment = env
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.,0.,0.,0.)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("c8d6fd")
	env.ambient_light_energy = .145
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.02
	env.ssao_enabled = true
	env.ssao_radius = .109
	env.ssao_intensity = 2.1
	env.ssao_power = 1.41
	env.ssao_light_affect = .49
	env.adjustment_enabled = true
	env.adjustment_saturation = 1.07
	env.adjustment_contrast = 1.12
	plate.add_child(key)
	key.light_color = Color("ffddba")
	key.light_energy = 1.06
	key.spot_angle = 29.
	key.spot_angle_attenuation = 1.15
	key.spot_range = 2.1
	key.spot_attenuation = 1.28
	key.shadow_enabled = true
	key.shadow_bias = .033
	key.shadow_normal_bias = .55
	key.shadow_blur = 2.4
	_light(-42,78,"ffcc92",.42)
	_light(-29,46,"ffe8d2",.32)
	rim = _light(-18,-137,"85caff",1.72)
	_light(-13,0,"fbeadc",.115)
	_light(-52,148,"ffcc89",.56)


func _expression(model: Node3D, id: String, yaw: float):
	var face := Face.new(model,id)
	face.update(.72,0.,{"detective":"curious","pianist":"warm"}.get(id,"normal"))
	# Use only expression targets authored for this rig. The host keeps his
	# sculpted eyelids and the old lady her original textured expression.
	for part:MeshInstance3D in model.find_children("*","MeshInstance3D",true,false):
		var gaze := part.find_blend_shape_by_name("gazeX")
		if gaze < 0: continue
		var vertical := -.19 if id in ["nurse","pianist","writer"] else 0.
		var lid := .095 if id in ["maid","writer","gardener","detective"] else .02
		part.set_blend_shape_value(gaze,clampf(-yaw*.012,-.36,.36))
		part.set_blend_shape_value(part.find_blend_shape_by_name("gazeY"),vertical)
		part.set_blend_shape_value(part.find_blend_shape_by_name("blink"),lid)


func _expose(id:String, output:String)->bool:
	var stand := Node3D.new()
	plate.add_child(stand)
	var model := Props.open("res://art/people/"+id+"_rig.glb")
	stand.add_child(model)
	var skeletons := model.find_children("*","Skeleton3D",true,false)
	if skeletons.size() != 1:
		stand.free()
		push_error("Missing portrait rig for "+id)
		return false
	var rig := skeletons[0] as Skeleton3D
	Artist.dress(model,id)
	Adornments.dress(model,id)
	# Alpha-to-coverage can write the eyelash coverage into the opaque
	# face's alpha channel. Resolve the silhouette in the print pass instead.
	for part: MeshInstance3D in model.find_children("*","MeshInstance3D",true,false):
		for i in part.mesh.get_surface_count():
			var mat := part.get_active_material(i) as BaseMaterial3D
			if mat and mat.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR:
				mat.alpha_antialiasing_mode = BaseMaterial3D.ALPHA_ANTIALIASING_OFF
	var seat:Vector4 = SITTINGS[id]
	stand.rotation_degrees.y = seat.x
	lights.scale.x = signf(seat.x)
	if id=="detective":
		stand.scale *= Detective.MODEL_SCALE
		Detective.new(model).sample(0.,0.,seat.y)
	else:
		Company.new(id,model).apply({"status":"active"},seat.y)
	_expression(model,id,seat.x)
	var head := rig.find_bone("Head" if id=="detective" else "Neck")
	if id in INCLINATION:
		var incline := Quaternion.from_euler(INCLINATION[id] * PI/180.)
		rig.set_bone_pose_rotation(head,rig.get_bone_pose_rotation(head)*incline)
	var transform := rig.global_transform * rig.get_bone_global_pose(head) * rig.get_bone_global_rest(head).affine_inverse()
	var eyes:Vector3 = transform * EYES[id]
	lights.position = eyes
	rim.light_energy = {"writer":2.7, "pianist":3.4, "detective":3.3, "nurse":2.8}.get(id,1.72)
	key.position = eyes + Vector3(signf(seat.x)*.505,.34,.27)
	key.look_at(eyes + Vector3(0,.034,-.04))
	var space:float = {"gardener":.00186,"hunter":.00092,"pianist":.00054,"nurse":.00071,"butler":.00085}.get(id,.00114)
	var aim := eyes - Vector3.RIGHT*seat.x*space - Vector3.UP * (.5-seat.w)*seat.z
	lens.fov = rad_to_deg(2.*atan(seat.z/4.))
	var height:float = {"butler":.102,"writer":-.094,"hunter":.077}.get(id,.135)
	lens.position = aim + Vector3(0,height,2.)
	lens.look_at(aim)
	for i in 3:
		await RenderingServer.frame_post_draw
	var photo := print_frame.get_texture().get_image()
	stand.free()
	var box := photo.get_used_rect()
	if box.position.y < 8 or box.end.y != photo.get_height() or photo.get_pixel(256,256).a < .98:
		push_error("Empty, cropped or misaligned portrait of "+id)
		return false
	print(id, " ", box, " eye ", eyes)
	return photo.save_png(output.path_join(id+".png"))==OK


func _develop():
	var args := OS.get_cmdline_user_args()
	var output := args[0] if args.size() else "res://portraits"
	var names := args.slice(1) if args.size()>1 else PackedStringArray(SITTINGS.keys())
	_setup()
	_print_setup()
	if DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(output)) != OK:
		push_error("Cannot create portrait directory "+output)
		quit(1)
		return
	for id in names:
		if not id in SITTINGS:
			push_error("Unknown role "+id)
			quit(1)
			return
		if not await _expose(id,output):
			push_error("Cannot save portrait of "+id)
			quit(1)
			return
	quit()
