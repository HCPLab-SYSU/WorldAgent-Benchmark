extends RefCounted
## 在不透明加载页下建好摄影台和道具，给首次出现的材质一个绘制帧。
## 这里只调用摄影系统，放映机、手记、音频和观察时钟都不改变位置。
# 门口托盘用静止茶面，试杯要另画一次波纹。递巾和湿外套分别在章卡和入场时出现。
const PROPS := [0, 7, 24, 28, 36, 52, 77, 81, 96, 111, 114, 120, 193, 212, 224, 226, 253, 254, 353, 411, 412]
const SAMPLE_FRAMES := {0: 30, 52: 17} # 落键中途，以及两杯涟漪和勺子同时可见时。


static func needed(args: PackedStringArray) -> bool:
	if DisplayServer.get_name() == "headless" or not RenderingServer.is_render_loop_enabled():
		return false
	# 直接进观察与试走时，继续按需加载剧情资产。
	for option in ["--film", "--observe", "--wander", "--salon", "--detective", "--gallery"]:
		if option in args and "--story" not in args and "--continue-story" not in args:
			return false
	for option in args:
		if option.begins_with("--atlas-preview="):
			return false
	return true


static func prepare(game) -> void:
	var film = game.feature
	if film.picture.rig or game.screen != "loading":
		return
	var faces = film.titles.dialogue
	if faces.streaming:
		faces.prepare(film.data)
	var ids: Array = [] if faces.streaming else faces.portrait_list(film.data)
	var stamp := Time.get_ticks_msec()
	for i in ids.size():
		faces.prepare_portrait(ids[i])
		game.progress = .82 + .09 * (i + 1.) / ids.size()
		if Time.get_ticks_msec() - stamp >= 28:
			await game.get_tree().process_frame
			if game.quitting:
				return
			stamp = Time.get_ticks_msec()
	game.subtitle = "整理证物"
	var saved: Vector3 = game.cast.position
	film.picture.begin(game, film)
	for i in PROPS.size():
		var index: int = PROPS[i]
		var cut: Dictionary = film.data.cuts[index]
		var scene: Dictionary = film.data.scenes[int(cut.scene)]
		var offset := float(SAMPLE_FRAMES.get(index, floorf(cut.duration * .45)))
		var at: float = (cut.start + offset) / film.FPS
		film.picture.expose(game, scene, cut, index, at)
		game.progress = (.82 + .17 * (i + 1.) / PROPS.size()) if faces.streaming else (.91 + .08 * (i + 1.) / PROPS.size())
		await game.get_tree().process_frame
		if game.quitting:
			break
	film.picture.finish(game)
	game.cast.position = saved
	# 观察模式会先打开演员父节点，首个观察帧再依房间重排演员。
	for actor in game.cast.nodes.values():
		actor.hide()
