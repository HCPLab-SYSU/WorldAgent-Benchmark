extends Node3D

const Props = preload("res://manor/props.gd")
const Stylist = preload("res://actors/artist.gd")
const Adornments = preload("res://actors/company/adornments.gd")
const Body = preload("res://actors/company/player.gd")
const Gait = preload("res://actors/hero/gait.gd")
const SalonLayout = preload("res://walk/layout.gd")
const Attention = preload("res://actors/attention.gd")
const Gesture = preload("res://actors/gesture.gd")
const Tea = preload("res://actors/tea.gd")
const FacePose = preload("res://actors/face/expression.gd")
const LEADS = ["detective", "butler", "pianist"]
const TRIAL = {"butler": Vector4(-1.011, .021, -1.24, 21.), "pianist": Vector4(1.461, .0, -.213, -53.)}
const LABELS = {
	"detective": "侦探",
	"butler": "管家",
	"pianist": "钢琴师",
	"host": "庄园主人",
	"writer": "作家",
	"merchant": "商人",
	"maid": "女佣",
	"cook": "厨师",
	"nurse": "护士",
	"doctor": "医生",
	"old_lady": "老妇人",
	"hunter": "猎人",
	"gardener": "园丁"
}
const STATUS = {
	"dead": "已故",
	"active": "在场",
	"out": "已离开庄园",
	"retiring": "正在回房",
	"retired": "已回房",
	"hunting": "追踪中",
	"covering": "返回大厅",
	"desperate": "失控",
	"fleeing": "逃离中",
	"detained": "已被拘留"
}
const ContactShadow = preload("res://actors/contact_shadow.gd")
var nodes = {}
var drivers = {}
var faces = {}
var silhouettes = {}
var attention = {}
var gestures = {}
var gait
var strike = -1.
var _events := {}
var _trial = false
var _tea: Tea
var _posed := {}
var _shadow_mat := ContactShadow.shared()


func cues(events: Array) -> void:
	_events = Attention.event_times(events)
	strike = _events.get("writer_attack", -1.)
	if drivers.has("writer"):
		drivers.writer.set_attack_time(strike)


func add_actor(id: String, compact := false) -> void:
	var actor := Node3D.new()
	actor.name = id
	nodes[id] = actor
	add_child(actor)
	var model = Props.open("res://art/people/" + id + "_rig.glb")
	if compact and id in LEADS:
		Props.trim_atlases(model, true)
	actor.add_child(model)
	if id == "detective":
		actor.scale = Vector3.ONE * Gait.MODEL_SCALE
		gait = Gait.new(model)
	else:
		drivers[id] = Body.new(id, model)
		if id == "writer":
			drivers[id].set_attack_time(strike)
	Stylist.dress(model, id)
	Adornments.dress(model, id)
	# 保留第一层供所有摄像机观察，第八层单独接收近景反光。
	for surface in model.find_children("*", "MeshInstance3D", true, false):
		surface.set_layer_mask_value(8, true)
	faces[id] = FacePose.new(model, id)
	attention[id] = Attention.new(model, id)
	if id in LEADS:
		gestures[id] = Gesture.new(id, model)
	var shadow := ContactShadow.new(model, id == "detective", _shadow_mat)
	silhouettes[id] = shadow
	actor.add_child(shadow)
	if id == "butler":
		_tea = Tea.new(model)
	actor.visible = false


func stand_in_salon():
	_trial = true
	_posed.clear()
	for id in nodes:
		nodes[id].visible = id in LEADS
	for id in TRIAL:
		var a = TRIAL[id]
		nodes[id].position = Vector3(a.x, a.y, a.z)
		nodes[id].rotation.y = deg_to_rad(a.w)
	for a in attention.values():
		a.reset()
	for g in gestures.values():
		g.reset()
	gait.reset()


func walk(
	point: Vector2,
	y: float,
	yaw: float,
	distance: float,
	dt: float,
	seconds: float,
	speaker: String,
	feeling: String,
	partner: String = "",
	volume: float = .87,
	beat: float = 0.,
	line: String = "",
	duration: float = 3.6
):
	var actor: Node3D = nodes.detective
	actor.position = Vector3(point.x, y, point.y)
	actor.rotation.y = yaw
	var surface: Callable = SalonLayout.sole_height if SalonLayout.near_rug_edge(point) else Callable()
	gait.update(distance, distance / maxf(.00001, dt), dt, surface, true)
	for id in LEADS:
		if id != "detective":
			drivers[id].apply({"walk": 0., "phase": 0., "status": "active"}, seconds * 460.)
		var speaking = volume if speaker == id else 0.
		var other = partner if id == "detective" and partner in TRIAL else "detective"
		var engaged: bool = partner in TRIAL and id in [partner, "detective"]
		gestures[id].apply(engaged, speaker == id, line, beat, duration, dt)
		if id == "detective" and dt > 0.:
			gait.fit_coat()
		attention[id].listen(
			nodes[id], nodes[other], engaged, speaking, beat, dt, speaker == id
		)
		faces[id].update(seconds, speaking, feeling if id == speaker else "normal", attention[id])
		silhouettes[id].place(false, true)
	_tea.update(seconds)


func frame_at(frame: Dictionary, visible_rooms: Dictionary, locations: Dictionary, whole: bool):
	if _trial:
		_tea.hide()
		_trial = false
	for id in nodes:
		var actor: Node3D = nodes[id]
		var p = frame.poses[id]
		var home: String = locations[id]
		actor.visible = p.status != "out" and (whole or visible_rooms.has(home))
		if not actor.visible:
			continue
		# 同一份只读采样在暂停步行时可跨多帧复用。仍逐人刷新可见性，首次入镜时才摆姿。
		if is_same(_posed.get(id), frame):
			continue
		_posed[id] = frame
		var dead: bool = p.status == "dead"
		var outside: bool = home in ["garden", "gate", "courtyard"]
		var lift := 0. if outside else .018
		actor.position = Vector3(p.x, lift, p.z)
		actor.rotation.y = p.yaw
		var driver = gait if id == "detective" else drivers[id]
		var expression = attention[id].replay(driver, frame, locations, _events, strike)
		faces[id].update(frame.time / 460., 0., expression, attention[id])
		silhouettes[id].place(dead, false)


func pick(camera: Camera3D, point: Vector2, stage) -> String:
	var best := ""
	var nearest := INF
	for id in nodes:
		var actor: Node3D = nodes[id]
		if not actor.visible:
			continue
		var foot := actor.global_position
		var top := foot + Vector3.UP * 1.81
		if id != "detective" and silhouettes[id].prone:
			foot = actor.to_global(Vector3(0, .14, .82))
			top = actor.to_global(Vector3(0, .16, -.83))
		var center := (foot + top) * .5
		if camera.is_position_behind(center):
			continue
		var a = camera.unproject_position(foot)
		var b = camera.unproject_position(top)
		var delta = Geometry2D.get_closest_point_to_segment(point, a, b).distance_to(point)
		var width = clampf(a.distance_to(b) * .189, 11., 102.)
		var weight = delta / width + camera.global_position.distance_to(foot) * .004
		if delta < width and weight < nearest:
			# 射向鼠标所指的部位。透过半开的门看到肩膀时，人物中心可能仍在门后。
			var hit := camera.project_position(point, -camera.to_local(center).z)
			if not stage.can_pick(camera.global_position, hit):
				continue
			nearest = weight
			best = id
	return best
