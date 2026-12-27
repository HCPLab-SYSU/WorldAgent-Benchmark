extends RefCounted
## 放映机的世界时钟来自场次，摄影、对白和表演使用剪辑时间。两个时钟都能任意倒回。
const Lang = preload("res://locale/language.gd")
const Goodnight = preload("res://cinema/blocking/goodnight.gd")
const Care = preload("res://cinema/blocking/care.gd")
const Opening = preload("res://cinema/blocking/opening.gd")
const ScreenClock = preload("res://cinema/episodes/screen_clock.gd")
const Wrapper = preload("res://cinema/episodes/wrapper.gd")
const Lining = preload("res://cinema/episodes/lining.gd")
const Matches = preload("res://cinema/episodes/matches.gd")
const Spill = preload("res://cinema/episodes/spill.gd")
const Operator = preload("res://camera/lens.gd")
const Sets = preload("res://cinema/sets.gd")
const Conversation = preload("res://cinema/conversation.gd")
const Lens = preload("res://cinema/lens.gd")
const Views = preload("res://cinema/views.gd")
const Daylight = preload("res://cinema/views/daylight.gd")
const Acting = preload("res://cinema/performance.gd")
const Table = preload("res://cinema/evidence.gd")
const StageLight = preload("res://cinema/stage_light.gd")
const HandProps = preload("res://cinema/hand_props.gd")
const Injury = preload("res://cinema/blocking/injury.gd")
const Business = preload("res://cinema/blocking/business.gd")
const Testimony = preload("res://cinema/blocking/testimony.gd")
const Carry = preload("res://cinema/blocking/carry.gd")
const Episodes = preload("res://cinema/episodes.gd")
const Paper = preload("res://cinema/episodes/paper_cut.gd")
const Sleeve = preload("res://cinema/episodes/sleeve.gd")
const Register = preload("res://cinema/episodes/register.gd")
const Byline = preload("res://cinema/episodes/byline.gd")
const Beats = preload("res://cinema/blocking/beats.gd")
const Framing = preload("res://cinema/blocking/framing.gd")
var clock: ScreenClock
var episodes: Episodes
var inserts := {}
var carry := Carry.new()
var hand_props := HandProps.new()
var light: StageLight
var rig
var table
var lens := Lens.new()
var conversation := Conversation.new()
var _previous := {}
var views := Views.new()
var sun := preload("res://cinema/views/sun.gd").new()
var frost: Node3D
var acting: Acting
var _scenes: Dictionary = {}


func begin(game, player):
	if not rig:
		carry.prepare(game.cast)
		rig = Operator.new(player, game.stage)
		frost = preload("res://cinema/views/rime.gd").new()
		player.add_child(frost)
		acting = Acting.new(game.cast)
		var last := {}
		for n in player.data.cuts.size():
			var current: Dictionary = player.data.cuts[n]
			if last.get("scene") == current.scene:
				_previous[n] = last
			if not current.vo and current.speaker != "":
				last = current
		table = Table.new()
		player.add_child(table)
		light = StageLight.new()
		player.add_child(light)
		episodes = Episodes.new()
		player.add_child(episodes)
		clock = ScreenClock.new(episodes.mantel)
		player.add_child(clock)
		inserts = {
			"paper":Paper.new(table), "sleeve":Sleeve.new(table),
			"register":Register.new(table), "byline":Byline.new(table),
			"wrapper":Wrapper.new(table),
			"lining":Lining.new(table),
			"matches":Matches.new(table),
			"spill":Spill.new(table)
		}
		for action in inserts.values():
			player.add_child(action)
	clock.capture(game.stage)
	rig.lens.current = true
	rig.preset("hall")
	game.cast.position = Vector3.ZERO
	game.cast.frame_at(game.state, game.stage.present, game.places, false)
	game.cast.show()


func finish(game):
	if not rig:
		return
	sun.restore()
	frost.conceal()
	table.conceal()
	light.conceal()
	hand_props.reset()
	carry.reset()
	episodes.conceal()
	Opening.reset(game.cast)
	clock.restore()
	for action in inserts.values():
		action.conceal()
	acting.reset()
	game.rig.lens.current = true
	game.stage.show()
	game.cast.hide()
	game.cast._posed.clear()


func _world(game, scene: Dictionary, cut: Dictionary) -> Dictionary:
	var key := Vector2i(int(cut.scene), int(cut.get("world_time", scene.time)))
	if not _scenes.has(key):
		var frame: Dictionary = game.recording.at(key.y)
		# 插叙里没有采样轨迹的人。原世界的隐形路人不能开关布景里的门。
		frame.poses = {}
		if scene.stamp.begins_with("昨晚"):
			frame.time = 12. * 3600.
		_scenes[key] = frame
	var current: Dictionary = _scenes[key]
	if cut.shot == "view:blackout" and current.powered:
		var blackout: Dictionary = current.duplicate()
		blackout.powered = false
		return blackout
	return current


# 近景共用一张摄影台。只有当前动作可以暂时替换桌上的物件。
static func detail(index: int, local: float) -> String:
	if Wrapper.active(index, local):
		return "wrapper"
	if Lining.active(index, local):
		return "lining"
	if Matches.active(index, local):
		return "matches"
	if Spill.active(index, local):
		return "spill"
	if Paper.active(index, local):
		return "paper"
	if Sleeve.active(index, local):
		return "sleeve"
	if Register.active(index, local):
		return "register"
	if Byline.active(index, local):
		return "byline"
	return ""


func expose(game, scene: Dictionary, cut: Dictionary, index: int, seconds: float):
	if Lang.english_voice() and not cut.voice.is_empty():
		cut = cut.duplicate()
		cut.mouth = Lang.mouth(cut)
		cut.length = cut.length_en
	var local: float = seconds - cut.start / 30.
	var duration: float = cut.duration / 30.
	var u := clampf(local / duration, 0., 1.)
	var shot: String = cut.shot
	var day := Daylight.sample(scene, cut, index, seconds)
	var frame := _world(game, scene, cut)
	sun.restore()
	var space: String = "greenhouse_close" if index == 291 else cut.get("space", "")
	frost.sample(space, day, seconds)
	var seat: bool = cut.get("space", "") == "seat"
	if not seat and index not in [8, 9, 28, 29, 30, 31, 32, 34, 35]:
		Opening.reset(game.cast)
	hand_props.clear_unless_needed(scene, cut)
	var part := episodes.select(index)
	var insert := detail(index, local)
	for key in inserts:
		if key != insert:
			inserts[key].conceal()
	if part == "letter" or not insert.is_empty() or (shot.begins_with("prop:") and part != "tea"):
		table.set_daylight(day, frame.powered)
		light.conceal()
		game.cast.hide()
		game.stage.hide()
		if part == "letter":
			episodes.letter.compose(rig, game.cast, acting, scene, cut, index, seconds, table)
		elif not insert.is_empty():
			inserts[insert].compose(rig, game.cast, acting, scene, cut, index, seconds)
		else:
			table.show_insert(shot.trim_prefix("prop:"), u, seconds, rig, index)
		return
	table.conceal()
	game.stage.show()
	if part == "tea":
		carry.reset()
	if index == -1:
		# 环境镜可从任意一句直接跳入。餐厅闪回要按昨晚的十三席陈设。
		game.cast.hide()
		carry.reset()
		hand_props.reset()
		if seat:
			Opening.Supper.dress(game.cast.nodes.host, game.stage)
		views.compose(rig, cut.space, u, index)
	elif episodes.perform(rig, game.cast, acting, scene, cut, index, seconds):
		if part == "blackout":
			carry.update(game.cast, scene, cut, seconds)
	elif shot.begins_with("view:"):
		game.cast.hide()
		if not clock.compose(rig, game.stage, scene, cut, index, seconds) and not episodes.dinner.compose(rig, game.stage, scene, cut, index, seconds) and not (
				episodes.dynamo.compose(rig, game.stage, scene, cut, index, seconds)):
			views.compose(rig, shot.trim_prefix("view:"), u, index)
	else:
		game.cast.show()
		_people(game.cast, scene, cut, index, seconds, local, duration, u)
		hand_props.update(game.cast, scene, cut, local, table)
		carry.update(game.cast, scene, cut, seconds)
		if index in [96, 98, 99, 100, 101, 102]:
			episodes.parcel.present(rig, game.cast, scene, cut, index, seconds)
		if index >= 226 and index <= 237 and index not in [233, 235]:
			episodes.search_case.present(rig, game.cast, scene, cut, index, seconds)
		if index >= 253 and index <= 262:
			episodes.overcoat.present(rig, game.cast, scene, cut, index, seconds)
		if index in [411, 413, 414, 416, 417]:
			episodes.handover.present(rig, game.cast, scene, cut, index, seconds)
		if int(cut.scene) == 30:
			episodes.reading.present(rig, game.cast, scene, cut, index, seconds)
		if part == "piano":
			episodes.piano.compose(rig, game.cast, acting, scene, cut, index, seconds)
	var view: Dictionary = rig.apply()
	view.inside = rig.room not in Views.EXTERIOR
	view.ambience = seconds
	view.daylight = day
	if part == "retirement":
		frame = episodes.retirement.frame(frame, seconds)
	elif part == "visitor":
		frame = episodes.visitor.frame(frame, seconds)
	game.stage.reveal(rig.lens, frame, view)
	sun.expose(game.stage.lights, not view.inside, day, Daylight.hour_at(scene, cut, index, seconds), space, frame.storm)
	clock.settle(game.stage, scene, cut, index, seconds)
	episodes.dynamo.settle(game.stage)
	if index == -1:
		light.conceal()
	else:
		light.update(rig.lens, episodes.cast_for_light(scene, index), game.cast, frame)


func _people(cast, scene: Dictionary, cut: Dictionary, index: int, seconds: float, local: float, duration: float, u: float):
	var setup: Dictionary = Sets.SETS[scene.place]
	var who: Array = scene.actors
	var actor_nodes: Array = []
	for id in cast.nodes:
		cast.nodes[id].visible = id in who and (id != "maid" or Goodnight.present(index, local)) and (
			seconds * 30. + .0001 >= scene.get("arrivals", {}).get(id, 0.))
	for id in who:
		actor_nodes.append(cast.nodes[id])
	var focus := maxi(0, who.find(cut.speaker))
	var other := who.find(cut.peer)
	if other < 0:
		other = 1 if focus == 0 else 0
	var hit: bool = cut.action in ["strike", "shove"]
	var flee: bool = cut.action == "flee"
	var step := smoothstep(0., clampf(duration * .67, 1.1, 2.17), local)
	const Marks = preload("res://cinema/blocking/marks.gd")
	const Lunge = preload("res://cinema/blocking/lunge.gd")
	var previous: Dictionary = _previous.get(index, {})
	var motion := []
	for i in who.size():
		motion.append(Business.travel(setup, cut, index, actor_nodes[i], i, local, duration))
	Goodnight.block(setup, actor_nodes, motion, index, local)
	Care.position_maid(cast, index, local, motion)
	if index < 46:
		Opening.block(setup, actor_nodes, motion, index, local, duration)
	var talk: float = local - cut.lead / 30.
	var voice: float = cut.length / 30.
	var envelope: String = cut.mouth
	var at := floori(talk * 30.)
	var lips := 0.
	if at >= 0 and at < envelope.length():
		var left := float(envelope.unicode_at(at) - 48) / 9.
		var right := float(envelope.unicode_at(mini(at + 1, envelope.length() - 1)) - 48) / 9.
		lips = lerpf(left, right, fposmod(talk * 30., 1.))
	for i in who.size():
		if not actor_nodes[i].visible:
			continue
		var target := Marks.face(scene, setup, cut, previous, actor_nodes, i, motion[i], local)
		target = Business.face(actor_nodes[i], motion[i], target, previous.is_empty())
		target = Goodnight.face(actor_nodes[i], motion[i], target)
		if index < 46:
			target = Opening.face(actor_nodes[i], motion[i], target, index, local)
		var action: String = cut.action if focus == i else "listen"
		action = Injury.action(cut, action)
		var mood: String = cut.mood if i == focus else _reaction(cut, i == other)
		var play := talk
		if hit:
			play = local
			if i == 1:
				action = "fall" if cut.action == "shove" else "stagger"
				mood = "shock"
				if action == "fall":
					play -= Acting.CONTACT
		if flee:
			action = "look"
			mood = "afraid"
		# 表演的第零秒是开口时刻，收势也必须扣掉句首留白。
		var cue := {
			"seconds":seconds, "local":play, "duration":duration - cut.lead / 30.,
			"status":"fleeing" if flee else "active",
			"action":action, "mood":mood, "speech":voice if i == focus and not cut.vo else 0.,
			"mouth":lips if i == focus and not cut.vo else 0., "target":target, "turn":motion[i].turn,
			"walk":motion[i].walk, "distance":motion[i].distance
		}
		if hit or action == "stagger":
			var blend := local if hit else minf(local, duration - local)
			Lunge.perform(acting, who[i], cue, blend)
		else:
			acting.apply(who[i], cue)
		Injury.apply(acting, who[i], cue, scene, cut, local)
		if motion[i].has("steps") and who[i] != "detective":
			Lunge.plant(acting._writer if who[i] == "writer" else cast.drivers[who[i]], motion[i])
		Testimony.apply(cast, acting, who[i], cue, cut, index, local, duration)
		Care.apply(cast, who[i], index, local)
		if index < 46:
			Opening.apply(cast, who[i], index, local, duration)
	if not hit and not flee:
		if index < 46 and Opening.compose(conversation, lens, rig, setup, actor_nodes, index, local, duration):
			return
		if Goodnight.compose(conversation, rig, setup, actor_nodes, index, local) or Care.compose(lens, rig, cast, index, local):
			return
		if not Beats.compose(lens, rig, setup, actor_nodes, index, seconds, u):
			Framing.compose(conversation, rig, setup, actor_nodes, scene, cut, index)
		return
	if flee:
		# 沿门道中线后退，避免视线穿过门扇或被石柱遮住。
		var midpoint: Vector3 = (actor_nodes[0].position + actor_nodes[1].position) * .5
		rig.mode = "film"
		rig.eyes = false
		rig.close = false
		rig.place("gate", midpoint + Vector3.UP * 1.05, 8. - 5. * u, 5., 31., 5.12)
		return
	lens.compose(rig, setup, actor_nodes, {
		"shot":cut.shot, "focus":focus, "partner":other, "index":index,
		"u":u, "seconds":seconds, "move":step,
		"dead":1 if cut.action == "shove" and local > 1.44 else -1
	})


func _reaction(cut: Dictionary, involved: bool) -> String:
	if not involved:
		return "think" if cut.mood in ["shock", "sharp", "firm"] else "calm"
	if cut.mood == "warm":
		return "warm"
	if cut.mood in ["shock", "sharp"]:
		return "afraid"
	if cut.mood in ["sad", "afraid"]:
		return "low"
	return "think"
