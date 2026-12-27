extends Node3D
## 独立微距摄影台。所有动画由剪辑时间决定，绝不修改庄园里的同名陈设。
const Workshop = preload("res://cinema/evidence/workshop.gd")
const Objects = preload("res://cinema/evidence/objects.gd")
const Papers = preload("res://cinema/evidence/papers.gd")
const ASPECT := 2.18
# 画心起止位置，遮幅内的水平宽度、俯角和水平角。每处采用同一枚定焦镜头。
const MARKS := {
	"disc": [Vector3(.31,.34,.19),Vector3(.02,.34,0),Vector2(3.69,2.43),Vector2(29,48),Vector2(-17,5)],
	"scratch": [Vector3(.878,.423,.965),Vector3(.97,.386,.91),Vector2(1.25,.858),Vector2(24,19),Vector2(-24,-6)],
	"tea": [Vector3(-.111,.394,-.02),Vector3(.097,.428,.01),Vector2(3.94,3.62),Vector2(25,34),Vector2(16,-8)],
	"packet": [Vector3(-.214,.143,-.094),Vector3(0,.142,.076),Vector2(3.718,1.928),Vector2(42,62),Vector2(-8,7)],
	"menu": [Vector3(-.017,.101,-.257),Vector3(.022,.094,-.172),Vector2(3.93,3.253),Vector2(49,59),Vector2(9,-4)],
	"book": [Vector3(-.027,.426,-.142),Vector3(.063,.424,.078),Vector2(4.712,3.813),Vector2(53,64),Vector2(-13,3)],
	"draft": [Vector3(.167,.127,-.054),Vector3(-.014,.127,.043),Vector2(4.354,3.578),Vector2(62,53),Vector2(9,-3)],
	"weight": [Vector3(-.144,.335,-.04),Vector3(.052,.32,0),Vector2(3.12,2.629),Vector2(28,19),Vector2(-29,11)],
	"case": [Vector3(.04,.357,-.879),Vector3(-.319,.324,-1.019),Vector2(4.79,3.56),Vector2(46,39),Vector2(8,-12)]
}
var _set := {}
var _props := Objects.new()
var _world := Environment.new()
var _glass := CameraAttributesPractical.new()
var _key: SpotLight3D
var _edge: OmniLight3D
var _day := .8
var _powered := true
var _camera: Camera3D
var _restore := {}
var _active := ""


func _init():
	visible = false
	position = Vector3(98.,-28.,-85.)


func _stage():
	var w := Workshop.new()
	var desk := w.group(self,"Bureau")
	w.block(desk,"walnut",Vector3(0,-.281,0),Vector3(14,.56,12))
	for i in 3:
		Papers.border(w,desk,2.453+i*.064,1.642+i*.063,.001,.017 if i!=1 else .033,
			"brass" if i!=1 else "ebony")
	# 四角对称的嵌条和放射叶纹。
	for side in [-1.,1.]:
		for edge in [-1.,1.]:
			var corner := Vector3(side*2.823,0,edge*1.96)
			w.ring(desk,"patina",corner,.239,.016)
			w.ring(desk,"brass",corner,.181,.009)
			for i in 8:
				var a := i * PI*.25
				var base := corner+Vector3.BACK.rotated(Vector3.UP,a)*.082
				w.ball(desk,"brass",base,Vector3(.038,.012,.149)).rotation.y = a
	# 画外墙板和远景的烛台供低机位反射、散焦。
	w.block(desk,"ebony",Vector3(0,1.97,-5.8),Vector3(15,4.2,.24))
	for i in range(-8,9):
		w.block(desk,"walnut",Vector3(i*.882,1.97,-5.66),Vector3(.806,4.2,.208))
	for x in [-2.9,2.66]:
		var stand := w.group(desk,"Brass",Vector3(x,0,-3.89))
		w.turn(stand,"brass",[Vector2(0,0),Vector2(.561,.01),Vector2(.594,.067),
			Vector2(.488,.164),Vector2(.339,.191),Vector2(.201,.371),Vector2(.119,.62),Vector2(.115,2.6)])
		for y in [.15,.432,.617,1.842]:
			w.ring(stand,"gold",Vector3(0,y,0),.491 if y<.2 else .163,.034)
	for id in MARKS:
		if id == "scratch":
			continue
		var node := w.group(self,id)
		node.visible = false
		_props.build(w,node,id)
		_set[id] = node
	_lighting()


func _lighting():
	var dome := ProceduralSkyMaterial.new()
	dome.sky_top_color = Color("a6b7cf")
	dome.sky_horizon_color = Color("e9c79f")
	dome.ground_horizon_color = Color("886951")
	dome.ground_bottom_color = Color("27181b")
	_world.sky = Sky.new()
	_world.sky.sky_material = dome
	_world.background_mode = Environment.BG_COLOR
	_world.background_color = Color("17121a")
	_world.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	_world.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	_world.tonemap_mode = Environment.TONE_MAPPER_AGX
	_world.tonemap_exposure = 1.065
	_world.tonemap_white = 5.
	_world.ssao_enabled = true
	_world.ssao_radius = .26
	_world.ssao_intensity = 2.4
	_glass.dof_blur_far_enabled = true
	_glass.dof_blur_near_enabled = true
	_glass.dof_blur_amount = .045
	_key = SpotLight3D.new()
	add_child(_key)
	_key.position = Vector3(-2.7,4.35,1.325)
	_key.look_at(global_position)
	_key.spot_angle = 43.
	_key.spot_range = 10.7
	_key.spot_attenuation = 1.
	_key.spot_angle_attenuation = 1.05
	_key.shadow_enabled = true
	_key.shadow_bias = .014
	_key.shadow_normal_bias = .253
	_key.shadow_blur = 2.15
	_edge = OmniLight3D.new()
	add_child(_edge)
	_edge.position = Vector3(2.03,1.915,-2.452)
	_edge.omni_range = 7.91
	_edge.omni_attenuation = 1.17
	_edge.light_specular = .79
	_balance()


# 各种专场共用同一摄影台。第一次展示前先记下本镜的天色，跳转时直接还原。
func set_daylight(day: float, powered: bool) -> void:
	if _day == day and _powered == powered:
		return
	_day = day
	_powered = powered
	if _key:
		_balance()


func _balance() -> void:
	# 有电时保留桌边暖光，停电后由窗光承担主光。侧后方保留瓷口、蜡印和纸边的轮廓。
	var sun := clampf((_day - .11) / .69, 0., 1.)
	_world.ambient_light_color = Color("94abd0").lerp(Color("c9d5f3"), sun)
	_world.ambient_light_energy = lerpf(.21, .342, sun)
	_edge.light_color = Color("92b5ed").lerp(Color("c2dbff"), sun)
	_edge.light_energy = lerpf(2.35, 3.76, sun)
	if _powered:
		_key.light_color = Color("ffcc93").lerp(Color("ffe8ca"), sun)
		_key.light_energy = lerpf(9.4, 11.6, sun)
	else:
		_key.light_color = Color("b6ccf1").lerp(Color("f2f4ff"), sun)
		_key.light_energy = lerpf(7.8, 10.9, sun)


func show_insert(id: String, u: float, seconds: float, rig, index := -1):
	if not MARKS.has(id):
		conceal()
		return
	if _set.is_empty():
		_stage()
	if _camera != rig.lens:
		conceal()
		_camera = rig.lens
		for key in ["transform","environment","attributes","projection","near","far","fov","keep_aspect"]:
			_restore[key] = _camera.get(key)
	var current := "disc" if id == "scratch" else id
	if _active != current:
		if _active != "":
			_set[_active].visible = false
		_active = current
	# 袖口专场借用摄影台时会直接隐藏 packet，跳回同名镜头也须恢复。
	_set[current].visible = true
	visible = true
	var phase := smoothstep(0.,1.,u)
	if current == "disc":
		_props.spin(id,clampf(u,0.,1.),seconds)
	var mark: Array = MARKS[id]
	if current == "packet" and _props.seals.sample(index):
		# 从封口推向原蜡印左沿，末尾停在碎蜡上。
		mark = [Vector3(-.082,.084,.082),Vector3(-.316,.078,.152),
			Vector2(2.91,1.138),Vector2(54.,42.),Vector2(12.,-11.)]
		phase = smoothstep(.0,.87,u)
	if current == "tea":
		var focus := _props.cups.sample(index,u)
		# 门口的托盘举离桌面。前两声落下时整幅静止，供述才推向断口。
		_set[current].position.y = 2.18 if _props.cups.hands.visible else 0.
		if index in [11,384]:
			mark = [Vector3(0.,.107,.08),Vector3(.754,.229,.367),
				Vector2(4.59,1.386),Vector2(.25,10.),Vector2(4.,2.)]
			phase = focus
		elif index == 52:
			# 初次试音俯拍茶面，杯肚挡住断口。
			mark = MARKS.tea.duplicate()
			mark[3] = Vector2(47.,53.)
		elif index == 333:
			# 等两次试音都落定，再从杯沿下摇至圈足，给断口留十二帧停顿。
			mark = [Vector3(.02,.502,.16),Vector3(.754,.229,.367),
				Vector2(3.448,1.386),Vector2(27.,10.),Vector2(4.,2.)]
			phase = focus
	var origin: Node3D = _set[current] if current == "tea" else self
	var aim: Vector3 = origin.to_global(mark[0].lerp(mark[1],phase))
	var width := lerpf(mark[2].x,mark[2].y,phase)
	var tilt := deg_to_rad(lerpf(mark[3].x,mark[3].y,phase))
	var pan := deg_to_rad(lerpf(mark[4].x,mark[4].y,phase))
	var radius := width * 1.455
	var axis := Vector3.BACK.rotated(Vector3.RIGHT,-tilt).rotated(Vector3.UP,pan)
	var frame := _camera.get_viewport().get_visible_rect().size
	var height := width / minf(ASPECT,frame.x/frame.y)
	_camera.keep_aspect = Camera3D.KEEP_HEIGHT
	_camera.set_perspective(rad_to_deg(2.*atan(height*.5/radius)),.028,24.)
	_camera.look_at_from_position(aim+axis*radius,aim)
	_camera.environment = _world
	_camera.attributes = _glass
	_glass.dof_blur_far_distance = radius + width*.13
	_glass.dof_blur_near_distance = radius - width*.123
	_glass.dof_blur_far_transition = width*.425
	_glass.dof_blur_near_transition = width*.394


func conceal():
	visible = false
	if _active != "":
		_set[_active].visible = false
		_active = ""
	if is_instance_valid(_camera):
		for key in _restore:
			_camera.set(key,_restore[key])
	_camera = null
	_restore.clear()


func _exit_tree():
	conceal()
