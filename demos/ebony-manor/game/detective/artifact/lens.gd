extends Control
## 物证台独占一个 World3D。指针停下后停止渲染，不改变原庄园机位、灯光或时间。
const Service = preload("res://detective/artifact/service.gd")
const Leather = preload("res://detective/artifact/leather.gd")
const Metal = preload("res://detective/artifact/metal.gd")
const Press = preload("res://detective/artifact/print.gd")
const FACE := {
	"front": Vector3.ZERO, "back": Vector3(0, PI, 0),
	"top": Vector3(PI * .5, 0, 0), "bottom": Vector3(-PI * .5, 0, 0),
	"left": Vector3(0, PI * .5, 0), "right": Vector3(0, -PI * .5, 0)
}
# 展示角；水平视野按观察面的宽高比留边，薄物件转侧后仍可放大。
const MOUNTS := {
	"stand": [Vector3(.80, -.36, .078), 2.58, 1.83, 2.75, 1.83],
	"cup": [Vector3(.373, .291, -.061), 2.33, 1.86, 2.09, 1.77],
	"boot": [Vector3(.21, -.89, .13), 2.84, 2.33, 2.76, 2.33],
	"bell": [Vector3(-.192, -.39, -.151), 2.57, 2.54, 2.23, 2.54],
	"key": [Vector3(-.21, -.49, -.41), 2.79, 2.82, 1.39, 2.82],
	"spool": [Vector3(.29, -.343, -.083), 2.14, 1.96, 1.96, 1.57],
	"book": [Vector3(.285, .689, .121), 2.87, 2.51, 1.43, 2.51],
	"handle": [Vector3(.515, .264, .084), 2.07, 1.91, 1.91, 1.36]
}
signal changed
var body: Node3D
var glass: SubViewport
var lens: Camera3D
var model: String
var state: Dictionary
var _drag := 0
var _overview := {}
var _from := Quaternion.IDENTITY
var _from_scale := 1.
var _from_pan := Vector2.ZERO
var _mix := 1.
var _from_span := 1.
var _warm := 0
var _felt: GradientTexture2D
var _key: SpotLight3D


func assemble(workshop, key: String, draft: Dictionary):
	model = key
	state = draft
	set_meta("qa", "artifact:lens")
	clip_contents = true
	focus_mode = Control.FOCUS_ALL
	mouse_default_cursor_shape = Control.CURSOR_DRAG
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_force_pass_scroll_events = false
	_mat()
	glass = SubViewport.new()
	glass.own_world_3d = true
	glass.transparent_bg = true
	glass.size = Vector2i(768, 480)
	glass.msaa_3d = Viewport.MSAA_4X
	glass.render_target_update_mode = SubViewport.UPDATE_DISABLED
	glass.handle_input_locally = false
	glass.positional_shadow_atlas_size = 1024
	add_child(glass)
	var picture := TextureRect.new()
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	picture.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(picture)
	picture.texture = glass.get_texture()
	lens = Camera3D.new()
	glass.add_child(lens)
	lens.current = true
	lens.position.z = 6.
	lens.set_orthogonal(3., .04, 12.)
	_light()
	body = Node3D.new()
	glass.add_child(body)
	var stock := Node3D.new()
	body.add_child(stock)
	match key:
		"stand": Service.stand(workshop, stock)
		"cup":
			Service.cup(workshop, stock)
			stock.position.x = -.08
		"boot": Leather.boot(workshop, stock)
		"bell":
			Metal.bell(workshop, stock)
			stock.position.y = -.155
		"key": Metal.key(workshop, stock)
		"spool": Press.spool(workshop, stock)
		"book":
			Press.book(workshop, stock)
			stock.position.x = .085
		"handle": Metal.handle(workshop, stock)
	workshop.collect(stock)
	if not draft.has("rotation"):
		state.rotation = Quaternion.from_euler(MOUNTS[model][0])
		state.span = MOUNTS[model][1]
		state.face = ""
		state.pan = Vector2.ZERO
		state.scale = 1.
	resized.connect(_resize_view)
	_resize_view()


func _mat():
	_felt = GradientTexture2D.new()
	_felt.gradient = Gradient.new()
	_felt.gradient.offsets = PackedFloat32Array([0., .53, 1.])
	_felt.gradient.colors = PackedColorArray([Color("34585b"), Color("18363d"), Color("0a1b24")])
	_felt.width = 256
	_felt.height = 160
	_felt.fill = GradientTexture2D.FILL_RADIAL
	_felt.fill_from = Vector2(.5, .47)
	_felt.fill_to = Vector2(.95, .88)


func _draw():
	if size.x < 10 or size.y < 10:
		return
	var rect := Rect2(Vector2.ZERO, size)
	draw_texture_rect(_felt, rect, false)
	draw_rect(rect.grow(-1), Color("5a766e"), false, 1.)
	var center := size * .5
	var radius := minf(size.x, size.y) * .456
	for ring in [radius, radius * .937]:
		draw_arc(center, ring, 0., TAU, 128, Color("aecebc32"), 1., true)
	for i in 120:
		var tick := Vector2.RIGHT.rotated(TAU * i / 120.)
		var length := .067 if i % 10 == 0 else .017
		draw_line(center + tick * radius, center + tick * (radius * (1. - length)),
			Color("a8c7b961"), 1., true)
	for x in [16., size.x - 16.]:
		for y in [16., size.y - 16.]:
			var p := Vector2(x, y)
			var angle := Vector2(signf(center.x - x), signf(center.y - y))
			draw_line(p, p + Vector2(17 * angle.x, 0), Color("a08955"), 1.)
			draw_line(p, p + Vector2(0, 17 * angle.y), Color("a08955"), 1.)


func _light():
	var env := Environment.new()
	var dome := ProceduralSkyMaterial.new()
	dome.sky_top_color = Color("bdd6eb")
	dome.sky_horizon_color = Color("ffe1b6")
	dome.ground_horizon_color = Color("98785b")
	dome.ground_bottom_color = Color("262328")
	env.sky = Sky.new()
	env.sky.sky_material = dome
	env.background_mode = Environment.BG_COLOR
	env.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("bbcfe6")
	env.ambient_light_energy = .447
	env.tonemap_mode = Environment.TONE_MAPPER_AGX
	env.tonemap_exposure = 1.06
	env.tonemap_white = 4.
	env.ssao_enabled = true
	env.ssao_radius = .211
	env.ssao_intensity = 2.57
	lens.environment = env
	var key := SpotLight3D.new()
	glass.add_child(key)
	_key = key
	light(state.get("light", 0))
	key.light_color = Color("ffe6ca")
	key.light_energy = 10.8
	key.spot_angle = 38.
	key.spot_attenuation = .9
	key.spot_range = 10.6
	key.shadow_enabled = true
	key.shadow_bias = .014
	key.shadow_normal_bias = .19
	key.shadow_blur = 1.85
	var rim := OmniLight3D.new()
	glass.add_child(rim)
	rim.position = Vector3(2.54, 1.8, -1.5)
	rim.light_color = Color("bbdffc")
	rim.light_energy = 3.1
	rim.omni_range = 7.8
	var fill := OmniLight3D.new()
	glass.add_child(fill)
	fill.position = Vector3(1.15, -2.65, 2.84)
	fill.light_color = Color("fbe5c2")
	fill.light_energy = 1.74
	fill.omni_range = 8.
	fill.light_specular = .51


## 改变入射角，便于对照侧光下的浅浮雕、凸点、磨痕和裂边。
func light(direction: int):
	var source := [Vector3(-2.6, 3.4, 3.81), Vector3(4.36, 2.2, 2.09), Vector3(-3.6, -.8, 3.88)]
	state.light = direction % source.size()
	_key.look_at_from_position(source[state.light], Vector3.ZERO)
	glass.render_target_update_mode = SubViewport.UPDATE_ONCE


func _resize_view():
	if size.x <= 8 or size.y <= 8:
		return
	var density := minf(1.5, 1280. / size.x)
	glass.size = Vector2i((size * density).round())
	_warm = 4
	set_process(true)
	_render()


func _render():
	var p := smoothstep(0., 1., _mix)
	body.quaternion = _from.slerp(state.rotation, p)
	var span := lerpf(_from_span, state.span, p) / lerpf(_from_scale, state.scale, p)
	lens.size = span * maxf(1., 1.34 * size.y / maxf(1., size.x))
	var pan := _from_pan.lerp(state.pan, p)
	body.position = Vector3(pan.x, -pan.y, 0.)
	glass.render_target_update_mode = SubViewport.UPDATE_ONCE


func _process(dt: float):
	_mix = minf(1., _mix + dt / .308)
	if _warm > 0:
		_warm -= 1
	_render()
	if _mix >= 1. and _warm == 0:
		set_process(false)


func face(id: String):
	_overview.clear()
	var j := 1
	if id in ["front", "back"]:
		j = 2
	elif id in ["top", "bottom"]:
		j = 3
	elif id in ["left", "right"]:
		j = 4
	_from = body.quaternion
	_from_scale = state.scale
	_from_pan = Vector2(body.position.x, -body.position.y)
	_from_span = lens.size * _from_scale / maxf(1., 1.34 * size.y / maxf(1., size.x))
	_mix = 0.
	state.face = id
	state.rotation = Quaternion.from_euler(FACE.get(id, MOUNTS[model][0]))
	state.span = MOUNTS[model][j]
	state.scale = 1.
	state.pan = Vector2.ZERO
	set_process(true)
	changed.emit()


## 玩家在镜头转动时接手，沿用当前可见姿态和光学倍率，防止操作时瞬移。
func _interrupt():
	if _mix < 1.:
		var p := smoothstep(0., 1., _mix)
		state.rotation = body.quaternion
		state.face = ""
		state.pan = Vector2(body.position.x, -body.position.y)
		state.span = lerpf(_from_span, state.span, p)
		state.scale = lerpf(_from_scale, state.scale, p)
		_mix = 1.


func spin(delta: Vector2):
	_interrupt()
	var pitch := Quaternion(Vector3.RIGHT, delta.y)
	var yaw := Quaternion(Vector3.UP, delta.x)
	state.rotation = (yaw * pitch * body.quaternion).normalized()
	state.face = ""
	_mix = 1.
	_render()
	changed.emit()


func zoom(multiplier: float, origin: Vector2):
	# 鼠标所指的细节在放大时保持屏幕位置。
	_interrupt()
	var start: float = state.scale
	state.scale = clampf(start * multiplier, .7, 3.5)
	var offset := origin - size * .5
	state.pan -= offset * (lens.size / maxf(1., size.y)) * (1. - start / state.scale)
	_mix = 1.
	_bound_pan()
	_render()
	changed.emit()


func _bound_pan():
	var span: float = state.span * .465
	state.pan = state.pan.clamp(Vector2(-span, -span), Vector2(span, span))


## 只保存光学状态。切换灯光、填写题面后仍可回到原构图。
func detail(origin: Vector2):
	_interrupt()
	_from = body.quaternion
	_from_pan = state.pan
	_from_scale = state.scale
	_from_span = state.span
	if _overview.is_empty():
		_overview = {"pan": state.pan, "scale": state.scale, "rotation": state.rotation, "face": state.face}
		state.pan -= (origin - size * .5) * lens.size / maxf(1., size.y)
		state.scale = clampf(state.scale * 2., 2.4, 3.5)
		_bound_pan()
	else:
		state.pan = _overview.pan
		state.scale = _overview.scale
		state.rotation = _overview.rotation
		state.face = _overview.face
		_overview.clear()
	_mix = 0.
	set_process(true)
	changed.emit()


func slide(pixels: Vector2):
	_interrupt()
	state.pan += pixels * lens.size / maxf(1., size.y)
	_bound_pan()
	_render()
	changed.emit()


func _gui_input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.pressed:
			grab_focus()
			if event.shift_pressed and event.button_index == MOUSE_BUTTON_LEFT:
				_drag = 0
				detail(event.position)
			elif event.double_click and event.button_index == MOUSE_BUTTON_LEFT:
				face("")
			elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
				zoom(1.14, event.position)
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				zoom(1. / 1.14, event.position)
			elif event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
				_drag = event.button_index
		elif event.button_index == _drag:
			_drag = 0
		accept_event()
	elif event is InputEventMouseMotion and _drag:
		if _drag == MOUSE_BUTTON_LEFT and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
			spin(event.relative * .011 / maxf(1., state.scale))
		elif _drag == MOUSE_BUTTON_RIGHT and event.button_mask & MOUSE_BUTTON_MASK_RIGHT:
			slide(event.relative)
		else:
			_drag = 0
		accept_event()

