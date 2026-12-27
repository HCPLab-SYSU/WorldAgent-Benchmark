extends SceneTree
## 对话立绘。以 --path game --script <本文件的绝对路径> --disable-render-loop
## --fixed-fps 30 --resolution 960x1440 --windowed --audio-driver Dummy 启动。
## EBONY_WORK/portraits/<id>.png。-- 后可列出角色、stylized 与可选的 worried 或 warm。
## free 只用于管家和女佣的空手肖像，与持物版本共用镜头、眼位和表情。
## 表情版本另设 EBONY_WORK 分别输出。--headless 只校验蒙皮构图和表情。
const Carry = preload("res://cinema/blocking/carry.gd")
const Sitting = preload("sitting.gd")
const PortraitExpression = preload("expression.gd")
const Props = preload("res://manor/props.gd")
const Artist = preload("res://actors/artist.gd")
const Trim = preload("res://actors/company/adornments.gd")
const Gait = preload("res://actors/hero/gait.gd")
const Body = preload("res://actors/company/player.gd")
const Face = preload("res://actors/face/expression.gd")
const Attention = preload("res://actors/attention.gd")

const SIZE := Vector2i(960, 1440)
const MARGIN := .035
const HEADROOM := .034
# 肩部方位、头部方位、侧倾角、原始姿态采样时刻。原图用于左席，朝向画面右侧。
const POSES := {
	"detective": Vector4(29, 18, -4.8, 660),
	"butler": Vector4(38, 17, 1.8, 1100),
	"pianist": Vector4(26, 16, -3.3, 430),
	"writer": Vector4(38, 20, 2.8, 1500),
	"merchant": Vector4(29, 17, -2., 450),
	"doctor": Vector4(29, 20, 1.2, 430),
	"gardener": Vector4(26, 19, -2., 870),
	"nurse": Vector4(21, 17, -2., 1100),
	"hunter": Vector4(33, 21, .5, 150),
	"maid": Vector4(27, 17, 2.5, 580),
	"cook": Vector4(26, 19, -2., 740),
	"old_lady": Vector4(28, 16, -3., 690),
	"host": Vector4(27, 17, 3., 0)
}
# 与原肖像相同的绑定空间眼位。头部旋转后按骨架重算。
const EYES := {
	"detective": Vector3(.011,1.788,.105), "pianist": Vector3(-.01,1.755,.106),
	"butler": Vector3(.150,1.787,-.079), "doctor": Vector3(-.005,1.692,.135),
	"gardener": Vector3(.002,1.631,.102), "merchant": Vector3(-.007,1.632,.137),
	"writer": Vector3(.005,1.664,.121), "nurse": Vector3(-.006,1.537,.115),
	"hunter": Vector3(-.003,1.661,.110), "maid": Vector3(.002,1.530,.131),
	"cook": Vector3(.004,1.485,.112), "host": Vector3(.005,1.706,.105),
	"old_lady": Vector3(0.,1.532,.080)
}
# 四个子像素按实际覆盖率合成，背景为透明黑，避免发丝带底色。
const RESOLVE := """
shader_type canvas_item;
render_mode unshaded, blend_disabled;
uniform bool stylized = false;
float value_of(vec3 c) {
	return dot(c,vec3(.22,.69,.09));
}
void fragment() {
	vec4 sum = vec4(0.);
	for(int y = -1; y <= 1; y += 2) {
		for(int x = -1; x <= 1; x += 2) {
			vec4 tap = texture(TEXTURE, UV + vec2(float(x), float(y)) * TEXTURE_PIXEL_SIZE * .5);
			sum += vec4(tap.rgb * tap.a, tap.a);
		}
	}
	vec3 col = sum.rgb / max(.001, sum.a);
	float luma = dot(col, vec3(.22,.69,.09));
	col = mix(vec3(luma), col, .955) * vec3(1.,.983,.954);
	col += vec3(.015,.012,.022) * (1. - luma);
	float coverage = sum.a * .25;
	if(stylized && coverage > .001) {
		// 不透明部分保留色相和肤质，只在明暗交界处加浅层分色。
		float light = value_of(col);
		float steps = light * 8.;
		float plane = (floor(steps) + smoothstep(.29,.71,fract(steps))) * .125;
		vec3 color = mix(vec3(light),col,1.095);
		color += vec3(.92,.95,1.) * (plane - light) * .48;
		color = (color - .36) * 1.047 + .36;
		color += vec3(.014,.004,.022) * (1.-smoothstep(.1,.52,light));
		color += vec3(.042,.019,-.008) * smoothstep(.38,.9,light);
		// 一圈细外轮廓。局部笔触只落在强对比边缘的暗侧，不把布料纹理都描黑。
		float edge = 0.;
		float line = 0.;
		for(int i = 0; i < 8; i++) {
			float angle = float(i) * .78539816;
			vec2 direction = vec2(cos(angle),sin(angle));
			vec4 nb = texture(TEXTURE, UV + direction * TEXTURE_PIXEL_SIZE * 5.);
			edge = max(edge, 1. - nb.a);
			line = max(line, (value_of(nb.rgb) - luma) * nb.a);
		}
		vec3 ink = vec3(.082,.046,.075) + .108 * color;
		float inner = .44 * smoothstep(.095,.39,line);
		col = mix(color, ink, max(inner,.77 * edge));
	}
	COLOR = vec4(col * step(.001,sum.a), coverage);
}
"""
var _plate := SubViewport.new()
var _print := SubViewport.new()
var _camera := Camera3D.new()
var _key := SpotLight3D.new()
var _rim: DirectionalLight3D
var _measure := false
var _stylized := false
var _free := false
var _mood := ""


func _initialize() -> void:
	_run.call_deferred()


func _light(pitch: float, yaw: float, tone: String, power: float) -> DirectionalLight3D:
	var lamp := DirectionalLight3D.new()
	_plate.add_child(lamp)
	lamp.rotation_degrees = Vector3(pitch, yaw, 0.)
	lamp.light_color = Color(tone)
	lamp.light_energy = power
	return lamp


func _setup() -> void:
	_plate.size = SIZE * 2
	_plate.own_world_3d = true
	_plate.transparent_bg = true
	_plate.msaa_3d = Viewport.MSAA_4X
	_plate.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(_plate)
	_plate.add_child(_camera)
	_camera.current = true
	_camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	_camera.keep_aspect = Camera3D.KEEP_HEIGHT
	_camera.far = 6.
	if _measure:
		_print.free()
		_key.free()
		return
	var env := Environment.new()
	_camera.environment = env
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color.TRANSPARENT
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("c9d6f5")
	env.ambient_light_energy = .221
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.075
	env.ssao_enabled = true
	env.ssao_radius = .107
	env.ssao_intensity = 1.84
	env.ssao_power = 1.34
	env.ssao_light_affect = .45
	env.adjustment_enabled = true
	env.adjustment_saturation = 1.11
	env.adjustment_contrast = 1.095
	_plate.add_child(_key)
	_key.light_color = Color("ffdfbb")
	_key.light_energy = 1.42
	_key.spot_angle = 38.
	_key.spot_angle_attenuation = 1.17
	_key.spot_range = 2.32
	_key.spot_attenuation = 1.25
	_key.shadow_enabled = true
	_key.shadow_bias = .033
	_key.shadow_normal_bias = .55
	_key.shadow_blur = 2.5
	_light(-36., 64., "ffca91", .48)
	_light(-27., 35., "fff0dc", .42)
	_light(-11., -16., "ecf3ff", .214)
	_light(-52., 149., "ffcc93", .71)
	_rim = _light(-18., -132., "a6d5ff", 1.79)
	_print.size = SIZE
	_print.transparent_bg = true
	_print.disable_3d = true
	_print.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(_print)
	var canvas := TextureRect.new()
	canvas.texture = _plate.get_texture()
	canvas.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	canvas.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	canvas.size = SIZE
	var ink := ShaderMaterial.new()
	ink.shader = Shader.new()
	ink.shader.code = RESOLVE
	ink.set_shader_parameter(&"stylized", _stylized)
	canvas.material = ink
	_print.add_child(canvas)


func _pose(actor: Node3D, model: Node3D, rig: Skeleton3D, id: String) -> Vector3:
	var pose: Vector4 = POSES[id]
	var lead := id == "detective"
	actor.rotation_degrees.y = pose.x
	if lead:
		actor.scale *= Gait.MODEL_SCALE
		Gait.new(model).sample(0., 0., pose.w)
	else:
		Body.new(id, model).apply({"status": "active"}, pose.w)
	# 取景时收住空闲袖管，托盘、箱柄以及双手握持的物件仍由原有骨架约束。
	var arms: Vector2 = {
		"detective": Vector2(.082,0.), "butler": Vector2(.146,0.),
		"gardener": Vector2(.193,.177), "writer": Vector2(0.,.093),
		"merchant": Vector2(.115,0.), "host": Vector2(.105,0.),
		"nurse": Vector2(.079,.075)
	}.get(id, Vector2.ZERO)
	for side in 2:
		if arms[side] > 0.:
			var bone := rig.find_bone((["LSleeve","RSleeve"] if lead else ["ArmL","ArmR"])[side])
			var turn := Quaternion(Vector3.BACK, arms[side] * (-1. if side == 0 else 1.))
			rig.set_bone_pose_rotation(bone, rig.get_bone_pose_rotation(bone) * turn)
	var face := Face.new(model, id)
	face.update(.72, 0., {"detective":"curious", "pianist":"warm"}.get(id, "normal"))
	# 补偿服装、坐姿与各自头部自带的眼轴偏角。
	var head := rig.find_bone("Head" if lead else "Neck")
	var axis: Vector3 = Attention.EYES.get(id, Vector3(1.706, -.105, -.061))
	if id == "old_lady":
		axis.y = .066
	var parent := rig.get_bone_parent(head)
	var world := (rig.global_basis * rig.get_bone_global_pose(parent).basis).orthonormalized()
	var tilt: float = {"detective": .123, "writer": .107, "merchant": .061, "host": .042}.get(id, .025)
	var desired := Basis.from_euler(Vector3(tilt, deg_to_rad(pose.y), deg_to_rad(pose.z)))
	var local := world.inverse() * desired * Basis.from_euler(Vector3(axis.z, axis.y, 0.)).inverse()
	rig.set_bone_pose_rotation(head, local.get_rotation_quaternion())
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		for i in part.mesh.get_surface_count():
			var mat := part.get_active_material(i) as BaseMaterial3D
			if mat and mat.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR:
				mat.alpha_antialiasing_mode = BaseMaterial3D.ALPHA_ANTIALIASING_OFF
		var gaze := part.find_blend_shape_by_name(&"gazeX")
		if gaze >= 0:
			var eyelid: float = {"writer":.195, "detective":.147, "merchant":.11, "gardener":.087}.get(id,.018)
			var eye_height: float = {"nurse":-.074, "pianist":-.074, "writer":.16, "detective":.174}.get(id,.038)
			part.set_blend_shape_value(gaze, .132 if id == "writer" else .091)
			part.set_blend_shape_value(part.find_blend_shape_by_name(&"gazeY"), eye_height)
			part.set_blend_shape_value(part.find_blend_shape_by_name(&"blink"), eyelid)
			if id == "detective":
				part.set_blend_shape_value(part.find_blend_shape_by_name(&"arch"), .39)
				part.set_blend_shape_value(part.find_blend_shape_by_name(&"concern"), .43)
	var xf := rig.global_transform * rig.get_bone_global_pose(head) * rig.get_bone_global_rest(head).affine_inverse()
	if id == "host" and not Sitting.pupils_visible(model, xf):
		return Vector3.INF
	return xf * EYES[id]


# 以最终蒙皮后的坐标做正投影。计算轮廓时包含肩章、帽檐、手套、茶具等衣饰道具。
func _outline(model: Node3D, rig: Skeleton3D, minimum: float) -> PackedVector2Array:
	var result := PackedVector2Array()
	for part: MeshInstance3D in model.find_children("*", "MeshInstance3D", true, false):
		if not part.is_visible_in_tree():
			continue
		var palette: Array[Transform3D] = []
		if part.skin:
			for i in part.skin.get_bind_count():
				var bone := part.skin.get_bind_bone(i)
				if bone < 0:
					bone = rig.find_bone(part.skin.get_bind_name(i))
				palette.append(rig.global_transform * rig.get_bone_global_pose(bone) * part.skin.get_bind_pose(i))
		for surface in part.mesh.get_surface_count():
			var data := part.mesh.surface_get_arrays(surface)
			var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
			var bound := not palette.is_empty() and data[Mesh.ARRAY_BONES] != null
			var joints := PackedInt32Array()
			var weights := PackedFloat32Array()
			if bound:
				joints = data[Mesh.ARRAY_BONES]
				weights = data[Mesh.ARRAY_WEIGHTS]
			var width := floori(float(joints.size()) / vertices.size())
			for v in vertices.size():
				var point := Vector3.ZERO
				if bound:
					for i in width:
						var k := v * width + i
						if weights[k] > .0:
							point += (palette[joints[k]] * vertices[v]) * weights[k]
				else:
					point = part.global_transform * vertices[v]
				if point.y > minimum:
					result.append(Vector2(point.x, point.y))
	return result


func _frame(model: Node3D, rig: Skeleton3D, eyes: Vector3, id: String) -> bool:
	var points := _outline(model, rig, eyes.y - 1.1)
	if points.is_empty():
		return false
	var top := -INF
	for p in points:
		top = maxf(top, p.y)
	# 默认裁在腰带上方。画幅较宽时按需后退，使双肩和伸到胸前的手臂都落在框内。
	var height := (top - eyes.y + .629) / (1. - HEADROOM)
	var edges := Vector2.ZERO
	for pass_index in 6:
		var bottom := top - height * (1. - HEADROOM)
		edges = Vector2(INF, -INF)
		for p in points:
			if p.y >= bottom - .012:
				edges.x = minf(edges.x, p.x)
				edges.y = maxf(edges.y, p.x)
		var needed := (edges.y - edges.x) * 1.5 / (1. - 2. * MARGIN)
		if height >= needed:
			break
		height = needed
	var center := .5 * (edges.x + edges.y)
	var middle := top - height * (.5 - HEADROOM)
	_camera.position = Vector3(center, middle, 3.)
	_camera.size = height
	var eye_uv := Vector2(.5 + (eyes.x - center) * 1.5 / height, .5 + (middle - eyes.y) / height)
	print("Portrait ", id, " height ", snappedf(height,.001), " eye ", eye_uv, " shoulders ", edges)
	return height < 1.27 and eye_uv.x > .22 and eye_uv.x < .78 and eye_uv.y > .10 and eye_uv.y < .4


func _expose(id: String, output: String) -> bool:
	var actor := Node3D.new()
	_plate.add_child(actor)
	var model := Props.open("res://art/people/" + id + "_rig.glb")
	actor.add_child(model)
	var skeletons := model.find_children("*", "Skeleton3D", true, false)
	if skeletons.size() != 1:
		actor.free()
		return false
	var rig := skeletons[0] as Skeleton3D
	if not Sitting.prepare(model, id):
		actor.free()
		return false
	Artist.dress(model, id)
	Trim.dress(model, id)
	var eyes := _pose(actor, model, rig, id)
	var ok := eyes.is_finite() and _frame(model, rig, eyes, id)
	# 先按原有职业肖像定框，再复用放映的空手装束。切换时脸部在屏幕上保持原位。
	if ok and _free:
		var carry := Carry.new()
		carry.update({"nodes":{id:actor}}, {"actors":[id]}, {
			"scene":-1, "id":"", "speaker":"", "action":"still",
			"start":0., "lead":0., "duration":90.
		}, 0.)
	if ok and not _mood.is_empty():
		ok = PortraitExpression.apply(model, rig, id, EYES[id], _mood, _camera.size)
	if not ok or _measure:
		actor.free()
		return ok
	_key.position = eyes + Vector3(.535, .352, .386)
	_key.look_at(eyes + Vector3(0., -.044, -.055))
	_rim.light_energy = {"writer":2.18, "pianist":2.65, "detective":2.44, "nurse":2.24}.get(id, 1.79)
	for i in 4:
		await process_frame
		RenderingServer.force_draw(false, 1. / 30.)
	var image := _print.get_texture().get_image()
	actor.free()
	if not image or image.get_size() != SIZE:
		return false
	var box := image.get_used_rect()
	print("Portrait ink ", id, " ", box)
	if box.position.y < 8 or box.end.y != SIZE.y or box.position.x < 6 or box.end.x > SIZE.x - 6:
		push_error("立绘留白不足或人物未落到下沿 " + id)
		return false
	if image.get_pixel(SIZE.x / 2, SIZE.y / 2).a < .96:
		return false
	return image.save_png(output.path_join(id + ".png")) == OK


func _run() -> void:
	_measure = DisplayServer.get_name() == "headless"
	var work := OS.get_environment("EBONY_WORK")
	var output := work.path_join("portraits")
	if not _measure and (not work.is_absolute_path() or DirAccess.make_dir_recursive_absolute(output) != OK):
		push_error("请将 EBONY_WORK 设为可写工作目录的绝对路径")
		quit(1)
		return
	var names := OS.get_cmdline_user_args()
	for option in ["stylized", "--stylized"]:
		if names.has(option):
			_stylized = true
			names.remove_at(names.find(option))
	for option in ["worried", "warm"]:
		if names.has(option):
			if not _mood.is_empty():
				push_error("同一次采集只能指定一种表情")
				quit(1)
				return
			_mood = option
			names.remove_at(names.find(option))
	if names.has("free"):
		_free = true
		names.remove_at(names.find("free"))
	if names.is_empty():
		names = PackedStringArray(["butler", "maid"] if _free else POSES.keys())
	_setup()
	var failures := PackedStringArray()
	for id in names:
		if id not in POSES or (_free and id not in ["butler", "maid"]) or not await _expose(id, output):
			failures.append(id)
	if not failures.is_empty():
		push_error("立绘失败 " + ", ".join(failures))
	print("Portraits ", "framed " if _measure else "saved ", names.size() - failures.size(), "/", names.size())
	quit(0 if failures.is_empty() else 1)
