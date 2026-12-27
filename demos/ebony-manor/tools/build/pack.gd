extends SceneTree
## 原生资源直接入包，不带编辑器缓存和源模型。检查通过后才打开目标文件。
const INCLUDED = ["glb", "gd", "gdshader", "tscn", "godot", "hdr", "json", "ogg", "bin", "webp", "png"]
const LABELS = ["atlas", "common", "film", "journal", "journal_ui", "menu", "observe", "salon", "world"]
var pack = PCKPacker.new()
var lengths = 0
var included = {}
var audio = {}
var locale = {}
var fail = false


func reject(reason: String):
	push_error(reason)
	fail = true


func add_folder(path: String):
	# The Godot editor may extract embedded textures as <glb>_<image>.png
	# beside each source file. The runtime decodes the original GLB directly.
	var files := DirAccess.get_files_at(path)
	var embedded := PackedStringArray()
	for file in files:
		if file.ends_with(".glb"):
			embedded.append(file.get_basename() + "_")
	for sub in DirAccess.get_directories_at(path):
		if not sub.begins_with("."):
			add_folder(path.path_join(sub))
	for file in files:
		if file.begins_with(".") or file.get_extension() not in INCLUDED:
			continue
		if file.ends_with(".png") and _sidecar(file, embedded):
			continue
		if path == "res://art/people" and not file.ends_with("_rig.glb"):
			continue
		var key = path.path_join(file)
		var fd = FileAccess.open(key, FileAccess.READ)
		if not fd:
			reject("无法读取 " + key)
			continue
		if fd.get_length() == 0 or (fd.get_length() < 256 and fd.get_line().begins_with("version https://git-lfs")):
			reject("资源为空或仍是 LFS 指针 " + key + " (git lfs pull)")
		lengths += fd.get_length()
		fd.close()
		included[key.trim_prefix("res://")] = true


func _sidecar(file: String, embedded: PackedStringArray) -> bool:
	for prefix in embedded:
		if file.begins_with(prefix):
			return true
	return false


func require_file(file: String):
	if not included.has(file):
		reject("发行包缺少 " + file)
	if file.ends_with(".ogg"):
		audio[file] = true
	if file.begins_with("locale/"):
		locale[file] = true


func check_clip(file: String, fps: int, frames: int):
	require_file(file)
	if not included.has(file):
		return
	var stream = AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes("res://" + file))
	# 制作时向上取整。避开整帧边界的浮点尾差，容差小于 24 kHz 的一个采样。
	if stream == null or frames < 1 or ceili(stream.get_length() * fps - 0.0001) != frames:
		reject("录音与标注帧长不符 " + file)


func dictionary(file: String) -> Dictionary:
	require_file(file)
	var data = JSON.parse_string(FileAccess.get_file_as_string("res://" + file))
	if not data is Dictionary or data.is_empty():
		reject("无效或空白词表 " + file)
		return {}
	for key in data:
		if not data[key] is String or data[key].strip_edges().is_empty():
			reject("译文或口型为空 " + file + " / " + key)
	return data


func check_language(movie: Dictionary) -> bool:
	var labels := {}
	for table in LABELS:
		var part = dictionary("locale/en/%s.json" % table)
		for key in part:
			if labels.has(key) and labels[key] != part[key]:
				reject("英文译名冲突 " + key)
		labels.merge(part)
	var titles := [movie.title]
	for member in movie.cast.values():
		titles.append_array([member.name, member.role])
	for scene in movie.scenes:
		titles.append(scene.stamp)
	var subtitles := []
	for i in movie.chapters.size():
		var chapter = movie.chapters[i]
		titles.append_array([chapter.title, chapter.stamp])
		subtitles.append(dictionary("locale/en/lines/%02d.json" % (i + 1)))
	for title in titles:
		if not title.is_empty() and not labels.has(title):
			reject("缺英文题字或人名 " + title)
	var mouths = dictionary("locale/en/mouth.json")
	var takes := {}
	var lines := {}
	var envelope := RegEx.create_from_string("^[0-9]+$")
	for cut in movie.cuts:
		if cut.id == "":
			if cut.voice != "" or cut.text != "" or cut.mouth != "" or cut.length or cut.length_en:
				reject("无台词编号的镜头带有对白数据，起始帧 %s" % cut.start)
			continue
		var chapter := int(cut.chapter)
		if chapter < 0 or chapter >= subtitles.size() or not subtitles[chapter].erase(cut.id) or lines.has(cut.id):
			reject("英文字幕缺失、重复或章节错误 " + cut.id)
		lines[cut.id] = true
		if cut.text.strip_edges().is_empty() or cut.voice.is_empty() or cut.lead < 0:
			reject("台词、配音编号或起音有误 " + cut.id)
		# 重播唱片时台词编号不同，但两种语言均应使用同一录音和口型。
		var timing := [cut.length, cut.length_en, cut.mouth]
		if takes.has(cut.voice) and takes[cut.voice] != timing:
			reject("复用录音的口型或时长冲突 " + cut.voice)
		takes[cut.voice] = timing
		for english in [false, true]:
			var path = "cinema/voice/%s%s.ogg" % ["en/" if english else "", cut.voice]
			var frames = cut.length_en if english else cut.length
			var mouth = mouths.get(cut.voice, "") if english else cut.mouth
			if not mouth is String or mouth.length() != frames or not envelope.search(mouth) or cut.lead + frames > cut.duration:
				reject("口型与配音帧长或镜头时间不符 " + path)
			check_clip(path, movie.fps, frames)
	for i in subtitles.size():
		if not subtitles[i].is_empty():
			reject("英文字幕存在未使用条目，第 %d 章" % (i + 1))
	if takes.is_empty() or mouths.size() != takes.size():
		reject("英文口型表与实际录音集合不一致")
	return not fail


func check_timeline(movie: Dictionary) -> bool:
	# 接入点使用原演出段号。同一段可以接多幅空镜，章首从第一幅开始。
	if not movie.get("spaces") is Array or movie.spaces.is_empty() or movie.fps != 30:
		reject("缺少环境镜头轨道或帧率有误")
		return false
	var cursor := 0
	var space_index := 0
	var chapter := -1
	var tracks := {}
	for i in movie.cuts.size():
		var cut = movie.cuts[i]
		if i == 0 or cut.chapter != chapter:
			chapter += 1
			if chapter != cut.chapter or chapter >= movie.chapters.size():
				reject("演出段 %d 的章节不连续" % i)
				return false
			var entry = movie.chapters[chapter]
			if entry.index != i or absf(entry.start * movie.fps - cursor) > 0.001:
				reject("第 %d 章未从首幅画面开始" % (chapter + 1))
		while space_index < movie.spaces.size() and movie.spaces[space_index].before == i:
			var shot = movie.spaces[space_index]
			var name = shot.space
			if name.strip_edges().is_empty() or tracks.has(name) or shot.shot != "space:" + name:
				reject("环境镜头轨道名重复或不符 %s" % name)
			if shot.chapter != chapter or shot.scene != cut.scene:
				reject("环境镜头与演出段章节或场次不符 %s" % name)
			tracks[name] = true
			for second in [shot.dawn, shot.dusk]:
				if second < 0 or second >= 86400 or second != int(second):
					reject("环境镜头日内秒数有误 %s" % name)
			if shot.dawn > shot.dusk:
				reject("环境镜头时段倒置 %s" % name)
			if shot.id or shot.speaker or shot.card or shot.text or shot.voice or shot.mouth or shot.length or shot.length_en:
				reject("环境镜头混入对白或章卡 %s" % name)
			if shot.start != cursor or shot.duration <= 0 or shot.duration != int(shot.duration):
				reject("环境镜头 %s 在第 %d 帧衔接有误" % [name, cursor])
			cursor += int(shot.duration)
			space_index += 1
		if cut.start != cursor or cut.duration <= 0 or cut.duration != int(cut.duration) or cut.get("space"):
			reject("演出段 %d 在第 %d 帧衔接有误" % [i, cursor])
		cursor += int(cut.duration)
	if space_index != movie.spaces.size() or chapter + 1 != movie.chapters.size() or cursor != movie.frames:
		reject("环境接入点、章节或影片总帧数不符")
	return not fail


func check_screening() -> bool:
	var movie = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/cut.json"))
	var props = JSON.parse_string(FileAccess.get_file_as_string("res://cinema/music/foley.json"))
	if not (movie is Dictionary and movie.get("cast") and movie.get("cuts") and props is Array and not props.is_empty()):
		reject("剧情剪辑表或拟音表无效")
		return false
	if not check_timeline(movie) or not check_language(movie):
		return false
	for actor in movie.cast:
		require_file("art/people/%s_rig.glb" % actor)
		require_file("portraits/%s.png" % actor)
		require_file("cinema/portraits/%s.png" % actor)
	for actor in ["butler", "maid"]:
		for kind in ["", "warm/", "worried/"]:
			require_file("cinema/portraits/free/%s%s.png" % [kind, actor])
	var mixer = load("res://cinema/mix.gd")
	for id in mixer.MOTIFS:
		require_file("cinema/sound/motifs/%s.ogg" % id)
	for id in mixer.SFX:
		require_file("cinema/music/%s.ogg" % id)
	for cut in movie.cuts + movie.spaces:
		for sound in [cut.score, "thud" if cut.sfx == "blow" else cut.sfx]:
			if sound != "":
				require_file("cinema/music/%s.ogg" % sound)
	for cue in props:
		var folder = "sound" if cue.name.begins_with("motifs/") else "music"
		check_clip("cinema/%s/%s.ogg" % [folder, cue.name], movie.fps, cue.frames)
		if cue.start < 0 or cue.frames <= 0 or cue.start + cue.frames > movie.frames:
			reject("拟音时间越界 " + cue.name)
	for room in ["wind", "snow", "fire", "clock", "motor", "nocturne", "relay", "page", "talk", "accept"]:
		require_file("audio/%s.ogg" % room)
	for floor_name in ["stone", "oak", "rug", "drift"]:
		for i in 4:
			require_file("audio/%s%d.ogg" % [floor_name, i])
	for file in included:
		if (file.ends_with(".ogg") and not audio.has(file)) or (file.begins_with("locale/") and not locale.has(file)):
			reject("未引用的声音或语言资源 " + file)
	return not fail


func _initialize():
	var dest = OS.get_environment("EBONY_OUT")
	if not dest.ends_with(".pck"):
		push_error("Expected a writable .pck path in EBONY_OUT")
		quit(1)
		return
	add_folder("res://")
	for file in [
		"main/game.tscn",
		"main/entrance.tscn",
		"detective/session.gd",
		"detective/desk/desk.gd",
		"detective/bridge.gd",
		"detective/stage/director.gd",
		"detective/scenery/set_dressing.gd",
		"detective/lab/lab.gd",
		"detective/artifact/inspector.gd",
		"detective/short/quick.gd",
		"detective/film/film.gd",
		"detective/notebook/notebook.gd",
		"detective/sound/soundscape.gd",
		"detective/sound/instruments.bin",
		"detective/sound/score.json",
		"cinema/player.gd",
		"cinema/progress.gd",
		"cinema/acting/host.bin",
		"locale/language.gd",
		"cinema/mix.gd",
		"cinema/cut.json",
		"cinema/mixing/arrangement.json",
		"cinema/music/foley.json",
		"cinema/music/keys.ogg",
		"cinema/music/hearth_fire.ogg",
		"cinema/music/snow_window.ogg",
		"project.godot",
		"data/story.json",
		"explore/clearance.bin",
		"art/estate/manor.json",
		"art/people/detective_rig.glb",
		"art/salon/salon.glb",
		"art/seal.png"
	]:
		require_file(file)
	if fail or not check_screening():
		quit(1)
		return
	if pack.pck_start(dest) != OK:
		reject("无法写入 " + dest)
		quit(1)
		return
	for file in included:
		var key = "res://" + file
		if pack.add_file(key, ProjectSettings.globalize_path(key)) != OK:
			reject("打包失败 " + key)
			quit(1)
			return
	var cache = "user://native_classes.cfg"
	var registry = FileAccess.open(cache, FileAccess.WRITE)
	registry.store_line("list=Array[Dictionary]([])")
	registry.close()
	if pack.add_file("res://.godot/global_script_class_cache.cfg", ProjectSettings.globalize_path(cache)) != OK:
		quit(1)
		return
	var result = pack.flush()
	if result == OK:
		print("Windows data | %d resources | %.2f MiB" % [included.size(), lengths / 1048576.])
	quit(result)
