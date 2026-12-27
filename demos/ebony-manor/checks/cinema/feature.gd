extends SceneTree
## 用 checks/cinema/feature/run.ps1 为源码和发行包建立同样的空白用户目录。
## 快测按起止帧、发声中点正向及倒序跳转。--full 额外使用主场景的 30 Hz 更新跑完整片。
# 布景分区有时与故事地点同名，门外、西廊对谈和书房内部仍要分开验。
const ROOMS := {
	"hall":"hall", "hearth":"hall", "stair":"hall", "east":"hall", "west":"hall", "piano":"hall",
	"arch":"vestibule", "dinner":"dining", "sick":"doctor", "court":"courtyard", "glass":"glass",
	"gate":"gate", "study":"study", "kitchen":"kitchen", "salon":"salon", "merchant":"merchant"
}
const EMPTY_ROOMS := {
	"clock":"hall", "hall":"hall", "blackout":"hall", "keys":"hall", "snow":"estates",
	"door":"west", "merchant":"rear", "window":"courtyard", "trail":"gate", "dinner":"dining",
	"engine":"generator", "wheel":"generator", "still":"generator"
}
const FPS := 30.
const TOTAL := 59181
var game
var film
var errors: Array[String] = []
var voices := {}
var lines := {}
var cameras := {}
# 按逐场排练表核对场序、入场和转场，不调用被测调度器推断结果。
# ca5df8f 验收的演出时长逐场保留。插入空镜可以平移整段，不能挤占台词或动作。
const LENGTHS := {
	"call":[240, 122, 151, 84, 213, 60, 105, 120, 93, 102, 108, 69, 168, 90, 75],
	"news":[102, 81, 247, 162, 59, 99, 186, 174, 148, 153, 158, 141],
	"supper":[115, 167, 124, 146, 104, 146, 54, 130, 148, 126],
	"match":[105, 42, 115, 84, 60, 153, 138, 95, 161],
	"tray":[165, 164, 83, 243, 109, 171, 78, 41, 106, 134, 197, 93, 75, 153, 100, 163],
	"exam":[130, 109, 90, 195, 65, 125, 102, 138],
	"iron":[235, 129, 168, 167, 143, 100, 102, 171, 41, 166, 108, 155],
	"goodnight":[102, 122, 143, 59, 99, 133, 160, 48, 132, 63, 91, 151],
	"sleeve":[165, 192, 142, 78, 124, 137, 175, 98, 131],
	"rabbit":[141, 152, 115, 133, 135, 75, 170, 123, 93, 170],
	"page":[145, 168, 162, 132, 190, 176, 90, 151, 139, 182, 102, 164, 99],
	"scribe":[129, 117, 132, 53, 139, 163, 105, 194, 131, 131, 93, 94, 148, 129, 131, 134, 93],
	"oil":[159, 160, 100, 124, 59, 145, 55, 114, 75, 46, 108, 102, 164],
	"steam":[132, 122, 124, 164, 148, 101, 165, 69, 175],
	"press":[112, 118, 118, 98, 177, 176, 225, 125, 66, 114, 69, 155, 69, 86, 108, 84],
	"decoy":[220, 141, 133, 111, 125, 135, 82, 121, 66, 107, 71, 163, 93, 101, 163, 190, 78, 117, 96],
	"butter":[174, 184, 221, 112, 169, 38, 72, 101, 173, 126, 123, 160, 132, 234],
	"bills":[134, 113, 64, 138, 174, 110, 112, 84],
	"blow":[231, 54, 51, 81, 91, 87, 107, 166, 90, 195, 160, 96, 132, 111, 117, 75, 78],
	"watch":[126, 182, 156, 178, 71, 175, 102, 245, 99, 134, 103, 148, 112, 111],
	"coat":[177, 127, 50, 156, 154, 91, 96, 174, 61, 130],
	"prints":[177, 192, 139, 203, 193, 103, 236, 105],
	"latch":[108, 111, 118, 85, 205, 121, 85, 145, 168, 63, 172, 96],
	"soot":[192, 127, 213, 138, 143, 172, 68, 129],
	"flowers":[102, 108, 185, 45, 184, 87],
	"promise":[155, 115, 138, 189, 169, 123, 132],
	"contract":[165, 136, 150, 100, 255, 210, 247, 93, 129, 209, 125, 77, 237],
	"song":[126, 143, 127, 89, 141, 141, 156, 98, 143, 130, 91, 102],
	"cups":[133, 134, 188, 122, 78, 175, 164, 87, 158, 275, 174, 106, 139],
	"ash":[135, 151, 96, 144, 129, 59, 200, 123, 124, 138],
	"letter":[171, 131, 162, 93, 160, 47, 143, 88, 82, 75, 195, 66, 77, 71, 142, 129, 151, 56, 157, 155],
	"testimony":[99, 138, 117, 154, 123, 72, 93, 179, 78, 210, 157, 69, 69, 145, 219],
	"attack":[50, 81, 66, 231],
	"room":[96, 121, 80, 76, 86, 111, 114, 206],
	"brother":[148, 174, 80, 136, 57, 108],
	"thaw":[122, 68, 138],
	"escape":[126, 244, 123],
	"byline":[131, 109, 111, 55, 81, 145, 93, 97, 315],
}
# docs/screenplay/weather.md 的拍摄表。依次是接入点、轨道名、帧数、首尾钟面（时分）。
const SPACES := [
	[0, "track", 162, 655, 700],
	[0, "avenue", 168, 700, 701],
	[0, "lantern", 108, 701, 702],
	[0, "chimney", 138, 702, 703],
	[0, "threshold", 144, 703, 704],
	[0, "fanlight", 132, 704, 704],
	[0, "lacquer", 108, 704, 704],
	[5, "landing", 93, 704, 705],
	[10, "westpass", 129, 706, 707],
	[15, "winter_window", 174, 707, 718],
	[15, "fanlight_later", 138, 718, 730],
	[17, "ember", 105, 730, 736],
	[23, "pier", 102, 736, 736],
	[27, "winter_night", 144, 1936, 1936],
	[30, "seat", 96, 1936, 1936],
	[43, "westreturn", 102, 748, 748],
	[50, "breakfast", 102, 948, 948],
	[62, "handle", 111, 948, 1048],
	[70, "range", 123, 1048, 1236],
	[82, "east_sun", 147, 1236, 1645],
	[82, "east_night", 120, 1730, 2306],
	[103, "ice", 144, 736, 1006],
	[116, "seat_day", 93, 1236, 1236],
	[137, "lacquer_day", 96, 1548, 1548],
	[143, "engine_smoke", 162, 708, 721],
	[156, "range_cold", 138, 736, 1036],
	[181, "salon_door", 123, 2009, 2048],
	[200, "blue_table", 162, 502, 536],
	[212, "backlight", 156, 536, 1136],
	[214, "east_late", 117, 1146, 1442],
	[222, "rail", 102, 1442, 1536],
	[253, "morning_table", 153, 136, 936],
	[271, "frost", 135, 954, 1236],
	[283, "pantry", 102, 1236, 1536],
	[291, "greenhouse", 123, 1536, 1736],
	[297, "winter_dusk", 150, 1736, 2036],
	[329, "west_eve", 138, 1136, 1936],
	[342, "cold_glass", 135, 1936, 2100],
	[342, "glass_morrow", 132, 815, 1336],
	[411, "release", 174, 1736, 1736],
]
const SPACE_ROOMS := {
	"track":"gate", "avenue":"estates", "lantern":"garden", "chimney":"estates", "threshold":"gate",
	"fanlight":"hall", "lacquer":"hall", "landing":"hall", "westpass":"west", "winter_window":"courtyard",
	"fanlight_later":"hall", "ember":"hall", "pier":"gate", "winter_night":"courtyard", "seat":"dining",
	"westreturn":"west", "breakfast":"dining", "handle":"west", "range":"kitchen", "east_sun":"east",
	"east_night":"east", "ice":"courtyard", "seat_day":"dining", "lacquer_day":"hall", "engine_smoke":"estates",
	"range_cold":"kitchen", "salon_door":"salon", "blue_table":"dining", "backlight":"rear", "east_late":"east",
	"rail":"hall", "morning_table":"dining", "frost":"estates", "pantry":"kitchen", "greenhouse":"garden",
	"winter_dusk":"courtyard", "west_eve":"west", "cold_glass":"courtyard", "glass_morrow":"courtyard", "release":"gate"
}
const CHAPTER_FRAMES := [0, 7766, 14386, 21284, 28531, 35880, 43498, 50755]
const CHAPTER_CUTS := [0, 46, 94, 143, 200, 253, 304, 352]
const REPLAYS := [[53106, 55028], [55028, 55456], [55456, 56346], [57377, 57870]]
var timeline := []
var spaces := []
var space_samples := {}
var space_frames := 0
const ARRIVE := {
	"call":["writer", 6], "match":["butler", 43], "tray":["butler", 47], "goodnight":["merchant", 83],
	"sleeve":["butler", 96], "page":["nurse", 118], "blow":["butler", 228], "coat":["writer", 254],
	"flowers":["pianist", 292], "ash":["pianist", 343]
}
const FOCUS := {
	68:"nurse", 82:"detective", 91:"merchant", 103:"hunter", 110:"gardener",
	117:"old_lady", 130:"writer", 131:"writer", 134:"writer", 135:"writer",
	136:"writer", 142:"detective", 146:"merchant",
	162:"maid", 164:"maid", 166:"pianist", 189:"detective", 206:"maid", 226:"maid", 227:"detective",
	252:"detective", 253:"detective", 258:"writer", 282:"nurse", 296:"pianist", 311:"doctor",
	328:"pianist", 342:"detective", 351:"pianist", 354:"detective", 363:"writer",
	372:"writer", 401:"pianist", 402:"writer", 403:"pianist", 417:"detective"
}
var english := {}
var mouths := {}
var en_voices := {}
var original := {}
var clothes := {}
var tray: MeshInstance3D
var coat: MeshInstance3D
var dry: Material
var samples := []
var shown := {}
var elapsed_frames := 0
var daylight_before: Array
var world_before: Dictionary
var view_before: Dictionary
var reading_before: PackedByteArray


func _initialize():
	call_deferred("_start")


func check(ok: bool, reason: String):
	if not ok and reason not in errors:
		errors.append(reason)
		if errors.size() <= 20:
			printerr("FAIL ", reason)


func _isolated() -> bool:
	var user := OS.get_user_data_dir().replace("\\", "/").to_lower()
	var profile := OS.get_environment("APPDATA").replace("\\", "/").to_lower()
	var local := OS.get_environment("LOCALAPPDATA").replace("\\", "/").to_lower()
	return DisplayServer.get_name() == "headless" and AudioServer.get_driver_name() == "Dummy" \
		and user.begins_with(profile + "/") \
		and profile.get_base_dir().get_file().begins_with("ebonyfeature-") \
		and local == profile.get_base_dir() + "/local" and profile.ends_with("/user") \
		and not FileAccess.file_exists("user://reading.bin") \
		and not FileAccess.file_exists("user://screening-v1.cfg.tmp") \
		and not FileAccess.file_exists("user://screening-v1.cfg.bak") \
		and not FileAccess.file_exists("user://screening-v1.cfg")


func _start():
	if not _isolated():
		printerr("请使用 checks/cinema/feature/run.ps1 分配独立存档目录。")
		quit(2)
		return
	game = load("res://main/game.tscn").instantiate()
	root.add_child(game)
	for tick in 1000:
		if game.screen != "loading":
			break
		await process_frame
	game.set_process(false)
	film = game.feature
	check(game.screen == "menu", "未从菜单开始")
	# 全片对照先读中文原稿，再按 F6 核对随动的英文字幕和配音。
	game.options.choose(game, "ui_lang/0")
	game.options.choose(game, "voice_lang/0")
	_inventory()
	if errors.is_empty():
		_enter()
		_sweep()
		_weather()
		_languages()
		_boundaries()
		await _buttons()
		_progress_recovery()
		await _drag_keyboard()
		_story()
		_controls()
		await _modes()
		if "--full" in OS.get_cmdline_user_args() and errors.is_empty():
			await _whole()
		_unchanged()
	if game.screen == "story":
		game.act("menu")
	print("EBONY_FEATURE ", "PASS" if errors.is_empty() else "FAIL", " ", {
		"cuts": samples.size(), "spaces": space_samples.size(), "space_frames": space_frames, "scenes": film.data.scenes.size(), "actors": shown.size(),
		"lines": lines.size(), "takes": voices.size(), "english_takes": en_voices.size(), "timeline": film.data.frames,
		"special_cameras": FOCUS.size(), "played_frames": elapsed_frames, "failures": errors.size()
	})
	game.queue_free()
	for tick in 3:
		await process_frame
	quit(int(not errors.is_empty()))


func _inventory():
	var data: Dictionary = film.data
	check(data.frames == TOTAL and data.fps == FPS and film.duration == TOTAL / FPS, "正片时长")
	check(data.cuts.size() == 420 and data.scenes.size() == 38 and data.chapters.size() == 8, "剪辑规模")
	check(data.get("spaces", []).size() == SPACES.size(), "40 个独立环境镜头")
	if not errors.is_empty():
		return
	check(data.cast.size() == 13 and game.cast.nodes.size() == 13, "演员数量")
	for n in range(1, 9):
		var page: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://locale/en/lines/%02d.json" % n))
		for id in page:
			check(not english.has(id) and id.begins_with("%02d_" % n), "英文台词分章或重复 " + id)
		english.merge(page)
	mouths = JSON.parse_string(FileAccess.get_file_as_string("res://locale/en/mouth.json"))
	var cursor := 0
	var scene := -1
	var scene_keys := LENGTHS.keys()
	var next_scene := 0
	var chapter := -1
	var n := 0
	var day := 1
	for i in data.cuts.size():
		var c: Dictionary = data.cuts[i]
		var label := "段 %d " % i
		if i in CHAPTER_CUTS:
			chapter += 1
			var page: Dictionary = data.chapters[chapter]
			check(cursor == CHAPTER_FRAMES[chapter] and page.index == i and absf(page.start * FPS - cursor) < .00001, label + "章节")
		if i == next_scene:
			scene += 1
			next_scene += LENGTHS[scene_keys[scene]].size()
		var s: Dictionary = data.scenes[scene]
		while n < SPACES.size() and SPACES[n][0] == i:
			var spec: Array = SPACES[n]
			var gap: Dictionary = data.spaces[n]
			var name: String = spec[1]
			check(gap.before == i and gap.space == name and gap.shot == "space:" + name, "环境镜次序 " + name)
			check(gap.start == cursor and gap.duration == spec[2] and gap.scene == scene and gap.chapter == chapter, "环境镜接缝 " + name)
			check(gap.dawn == _clock(spec[3]) and gap.dusk == _clock(spec[4]), "环境镜钟面 " + name)
			# 以原案 07:36 为零。昨晚与今晨较早的镜头只能取起始布景。
			if name in ["ice", "engine_smoke", "blue_table", "morning_table", "west_eve", "glass_morrow"]:
				day += 1
			var world := maxi(0, (day - 1) * 86400 + _clock(spec[3]) - _clock(736))
			if name in ["winter_night", "seat"]:
				world = 0
			check(gap.world_time == world and gap.ambience_base == ("blackout" if world >= 172800 else "hall"), "环境镜案件时间与停电 " + name)
			check(gap.id == "" and gap.speaker == "" and gap.text == "" and gap.voice == "" and gap.card == "" and gap.length == 0 and gap.length_en == 0, "环境镜混入台词或章卡 " + name)
			spaces.append(gap)
			timeline.append([-1, gap])
			cursor += int(spec[2])
			n += 1
		var lengths: Array = LENGTHS[scene_keys[scene]]
		var first := next_scene - lengths.size()
		check(c.start == cursor and c.duration == lengths[i - first], label + "接缝或动作帧数")
		check(chapter == c.chapter and scene == c.scene, label + "章节场次")
		if i == first:
			check(s.key == scene_keys[scene] and s.index == i and s.start == cursor and s.place in ROOMS, label + "场次")
			for id in s.actors:
				check(id in data.cast and id in game.cast.nodes, label + "演员 " + id)
			for id in s.get("arrivals", {}):
				var enter := first
				if ARRIVE.has(s.key) and ARRIVE[s.key][0] == id:
					enter = ARRIVE[s.key][1]
				check(s.arrivals[id] == data.cuts[enter].start, label + "进场时刻 " + id)
		timeline.append([i, c])
		cursor += int(lengths[i - first])
		if c.id == "":
			check(c.voice == "" and c.text == "" and c.speaker == "" and c.length == 0 and c.length_en == 0 and c.mouth == "", label + "无对白段")
			continue
		check(not lines.has(c.id) and c.text != "" and c.voice != "", label + "台词")
		check(c.speaker == "vera" if i == 165 else c.speaker in data.cast, label + "说话者")
		check(c.voice == ("01_001" if i in [176, 337, 385] else c.id), label + "母带编号")
		lines[c.id] = i
		_track(c, voices, "", c.text, c.mouth, c.length)
		_track(c, en_voices, "en/", english.get(c.id, ""), mouths.get(c.voice, ""), c.length_en)
	check(scene == 37 and chapter == 7 and n == 40 and timeline.size() == 460 and cursor == TOTAL, "场次或章节不全")
	check(lines.size() == 327 and voices.size() == 324, "对白或录音数量")
	check(english.size() == 327 and mouths.size() == 324 and en_voices.size() == 324, "英文对白、口型或录音数量")


func _clock(hhmm: int) -> int:
	return floori(hhmm / 100.) * 3600 + (hhmm % 100) * 60


func _track(c: Dictionary, takes: Dictionary, folder: String, words: String, mouth: String, frames: float):
	var label: String = folder + c.id + " "
	check(not words.strip_edges().is_empty() and (folder == "" or words != c.text), label + "台词内容")
	check(c.lead >= 0 and frames > 0 and c.lead + frames <= c.duration, label + "发声范围")
	check(mouth.length() == frames and mouth.is_valid_int() and not mouth.begins_with("-") and not mouth.begins_with("+"), label + "口型")
	if not takes.has(c.voice):
		var path := "res://cinema/voice/%s%s.ogg" % [folder, c.voice]
		var clip := AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes(path))
		takes[c.voice] = [clip.get_length() * FPS if clip else 0., c.speaker, words, mouth]
	var voice: Array = takes[c.voice]
	check(voice[0] > frames - 1.001 and voice[0] <= frames + .001, label + "音频帧数 %s / %s" % [voice[0], frames])
	check(voice[1] == c.speaker and voice[2] == words and voice[3] == mouth, label + "录音错配")


func _enter():
	for id in ["butler", "maid"]:
		clothes[id] = game.cast.nodes[id].find_child("Tailoring", true, false)
		original[id] = clothes[id].mesh
	coat = game.cast.nodes.writer.find_child("Tailoring", true, false)
	dry = coat.get_active_material(0)
	tray = game.cast.nodes.butler.find_child("Tray_Nickel", true, false)
	game.act("observe")
	game.seek(287991.)
	game._process(0.)
	game.mark_view()
	game.act("menu")
	reading_before = FileAccess.get_file_as_bytes(game.reading.FILE)
	world_before = game.state.duplicate(true)
	daylight_before = _light()
	view_before = game.viewpoint().duplicate(true)
	check(not reading_before.is_empty() and game.reading.marks.size() == 1, "观察档未写入")
	game.act("story")
	check(game.screen == "story" and film.playing and film.seconds == 0., "默认自动开场")
	var portraits: Array = film.data.cast.keys()
	for role in ["maid", "butler"]:
		for costume in ["free/", "free/warm/", "free/worried/"]:
			portraits.append(costume + role)
	for id in portraits:
		var portrait := Image.load_from_file("res://cinema/portraits/%s.png" % id)
		check(id in film.titles.dialogue.portraits and portrait.detect_alpha() != Image.ALPHA_NONE and portrait.get_used_rect().has_area(), "透明立绘 " + id)
	check(film.picture.rig.lens.current and not game.rig.lens.current, "放映机未接管相机")


func _unchanged():
	check(world_before == game.state and game.recording.at(world_before.time) == world_before, "案件状态被改动")
	check(game.viewpoint() == view_before, "观察进度或镜头被改动")
	check(reading_before == FileAccess.get_file_as_bytes(game.reading.FILE), "观察档被改动")


func _sweep():
	for i in film.data.cuts.size():
		var c: Dictionary = film.data.cuts[i]
		film.seek(c.start / FPS)
		check(film.index == i, "首帧 %d" % i)
		_inspect(c)
		film.seek(_middle(c))
		samples.append(_inspect(c))
		var ui: Dictionary = film.ui()
		if c.id != "":
			for side in ["left", "right"]:
				var id: String = ui[side]
				var free: bool = id in clothes and clothes[id].mesh != original[id]
				check(ui[side + "_free"] == free, "立绘与持物服装不符 " + c.id + side)
			check(ui.actor == c.speaker and ui.narrator == c.vo, "旁白身份 " + c.id)
			if not c.vo and not ui.observation:
				check(ui.left != ui.right and ui.left in [c.speaker, c.peer] and ui.right in [c.speaker, c.peer], "对谈立绘 " + c.id)
				if c.scene == 21:
					var lens: Camera3D = film.picture.rig.lens
					var left := lens.unproject_position(game.cast.nodes[ui.left].global_position + Vector3.UP * 1.52)
					var right := lens.unproject_position(game.cast.nodes[ui.right].global_position + Vector3.UP * 1.52)
					check(left.x < right.x, "雪地立绘与实景左右颠倒 " + c.id)
				check(ui.left_mood in ["", "warm", "worried"] and ui.right_mood in ["", "warm", "worried"], "立绘表情 " + c.id)
			var nameplate: String = "薇拉" if i == 165 else film.data.cast[c.speaker].name
			check(ui.speaker == ("门后的声音" if i == 12 else nameplate), "发言人 " + c.id)
			check(film.mix._line == c.voice and film.mix._speech.stream != null, "混音 " + c.id)
		else:
			check(film.mix._line == "", "空镜有残留语音 %d" % i)
		film.seek((c.start + c.duration - 1.) / FPS)
		check(film.index == i, "末帧 %d" % i)
		_inspect(c)
	for i in range(samples.size() - 1, -1, -1):
		var c: Dictionary = film.data.cuts[i]
		film.seek(_middle(c))
		var got := _inspect(c)
		check(_same_camera(samples[i][0], got[0]) and samples[i].slice(1) == got.slice(1), "倒序跳转与正向不一致 %d" % i)
	check(shown.size() == 13, "未见全体演员")
	_unchanged()


func _light() -> Array:
	var lamp = game.stage.lights
	return [lamp._sun.light_energy, lamp._sun.light_color, lamp.environment.ambient_light_energy,
		lamp.environment.tonemap_exposure, lamp.outdoor_storm]


func _space(c: Dictionary) -> Array:
	var key: String = c.space
	var frame := floori(film.seconds * FPS + .00001) - int(c.start)
	var label := "空镜 " + key + " "
	check(film.index == -1 and film.cut == c and frame >= 0 and frame < c.duration, label + "时间定位")
	var ui: Dictionary = film.ui()
	check(ui.chapter == c.chapter and ui.stamp == "" and ui.card == "" and ui.subtitle == "", label + "标题或对白")
	check(ui.left == "" and ui.right == "" and ui.actor == "" and ui.speaker == "", label + "残留立绘")
	if key == "track" and frame == 0:
		check(ui.fade == 1., "开场未从黑场起")
	if key != "track" or frame >= 38:
		check(is_zero_approx(ui.fade), label + "意外黑场")
	check(film.mix._line == "" and not film.mix._speech.playing and film.footfalls._tracks.is_empty(), label + "残留人声或脚步")
	var photo = film.picture
	var e = photo.episodes
	var camera: Camera3D = photo.rig.lens
	check(camera.current and camera.global_transform.is_finite() and camera.fov > 0., label + "摄影机")
	check(photo.rig.room == SPACE_ROOMS[key] and game.stage.active == SPACE_ROOMS[key], label + "取景房间")
	check(game.stage.is_visible_in_tree() and not game.stage.present.is_empty() and not photo.table.is_visible_in_tree(), label + "没有实景")
	check(not game.cast.is_visible_in_tree() and e.current == "", label + "残留演员或专场")
	for item in photo.inserts.values():
		check(not item.is_visible_in_tree(), label + "残留物证特写")
	for item in [e.parcel, e.overcoat, e.handover, e.search_case, e.dinner, e.dynamo, e.reading,
			e.discovery, e.blackout, e.trail, e.chase, e.piano, e.letter]:
		check(not item.is_visible_in_tree(), label + "残留动作道具 " + str(item.name))
	check(game.stage.lights.outdoor_storm == (key != "release"), label + "雪势")
	# 停电后的白天仍有天光。核对实际出镜房间的电灯状态，不能靠画面明暗猜供电。
	var power := int(c.before < 156)
	for room in game.stage.sections.values():
		if room.is_visible_in_tree():
			check(room._power == power, label + "电灯供电 " + room.name)
	if game.stage.salon.is_visible_in_tree():
		check(game.stage.salon._last_power == power, label + "会客室供电")
	# 落地钟和壁炉钟在片头、倒叙和停电后仍要走到拍摄表规定的钟点。
	var wall: float = c.dawn + frame * (c.dusk - c.dawn) / c.duration
	for clock in [game.stage.sections.hall._hall._clock, game.stage.salon._furniture._clock]:
		check(absf(fposmod(clock._last + _clock(736), 86400.) - wall) < .0001, label + "落地钟时间")
		check(absf(angle_difference(clock._minute.rotation.z, -2.397 - TAU * fposmod(wall, 3600.) / 3600.)) < .00001, label + "分针")
		check(absf(angle_difference(clock._hour.rotation.z, -.824 - TAU * fposmod(wall, 43200.) / 43200.)) < .00001, label + "时针")
	check(absf(fposmod(e.mantel._last + _clock(736), 86400.) - wall) < .0001, label + "壁炉钟时间")
	return [[camera.global_transform, camera.fov], photo.rig.room, _light(), wall]


func _weather():
	# 首、中、尾先顺看再用英文倒回。将跨插镜的实景、道具和脚步一起复查。
	for c in spaces:
		var at: int = c.before
		if at > 0:
			_at(at - 1, int(film.data.cuts[at - 1].duration) - 1)
		var shots := {}
		for f in [0, floori(c.duration * .5), int(c.duration) - 1]:
			film.seek((c.start + f) / FPS)
			shots[f] = _space(c)
		check(not _same_camera(shots[0][0], shots[int(c.duration) - 1][0]), "空镜没有机位运动 " + c.space)
		space_samples[c.space] = shots
		_at(at, 0)
	_key(KEY_F6)
	for n in range(spaces.size() - 1, -1, -1):
		var c: Dictionary = spaces[n]
		for f in [int(c.duration) - 1, floori(c.duration * .5), 0]:
			film.seek((c.start + f) / FPS)
			var got := _space(c)
			var expected: Array = space_samples[c.space][f]
			check(_same_camera(got[0], expected[0]) and got.slice(1) == expected.slice(1), "英文倒带的机位、光或钟面不一致 " + c.space)
	_key(KEY_F6)
	check(space_samples.size() == 40, "环境镜轨道不全")
	for pair in [["east_sun", 146, "east_night"], ["cold_glass", 134, "glass_morrow"]]:
		var left: Array = space_samples[pair[0]][pair[1]][0]
		var right: Array = space_samples[pair[2]][0][0]
		check(left[1] == right[1] and left[0].origin.distance_to(right[0].origin) < .002 and left[0].basis.z.distance_to(right[0].basis.z) < .001, "昼夜对景跳轴 " + pair[0])
	# 同一把空椅、同一条走廊，日夜须在真实的布景光照中可分辨。
	check(space_samples.seat_day[0][2][0] > space_samples.seat[0][2][0], "昼夜空椅的天光未区分")
	check(space_samples.east_sun[0][2][0] > space_samples.east_night[119][2][0], "东廊没有入夜")
	check(space_samples.morning_table[152][2][0] > space_samples.morning_table[0][2][0], "餐厅长夜没有转亮")
	# 直接从持物专场跳到无人房间，再跨午夜回到空镜，不允许沿用上个镜头的亮度与角色。
	for pair in [[12, 0], [235, 20], [257, 32], [355, 35], [409, 39], [417, 1]]:
		_at(pair[0], 33)
		var c: Dictionary = spaces[pair[1]]
		film.seek(c.start / FPS)
		_space(c)
	_unchanged()


func _middle(c: Dictionary) -> float:
	return (c.start + (c.lead + floorf(c.length * .5) if c.id != "" else floorf(c.duration * .5))) / FPS


# 按录音的短语起点和剧本原文截字，不能在改口、失言前看见整句。
func _caption(c: Dictionary, en: bool, dub: bool) -> String:
	if c.id == "":
		return ""
	var words: String = english[c.id] if en else c.text
	var pos := floori(film.seconds * FPS + .00001) - int(c.start + c.lead)
	if c.id not in ["01_051", "08_009"]:
		# 相邻对话不闪空框。超过八帧的静默才等到起声前两帧。
		var first := 0 if c.lead <= 8 else int(c.lead) - 2
		return words if pos + int(c.lead) >= first else ""
	if pos < 0:
		return ""
	if c.id == "01_051":
		if pos < (115 if dub else 107):
			return words.get_slice(" Never mind." if en else "算了。", 0)
	else:
		var times := [23, 40, 55, 107, 156] if dub else [26, 31, 47, 82, 124]
		var next := [" That", " blue", " was", " with", " It"] if en else ["那条", "蓝鲸", "才", "尾巴", "哪儿"]
		for n in times.size():
			if pos < times[n]:
				return words.get_slice(next[n], 0)
	return words


func _languages():
	_key(KEY_F6)
	for i in film.data.cuts.size():
		var c: Dictionary = film.data.cuts[i]
		if c.id == "":
			continue
		film.seek((c.start + c.lead + floorf(c.length_en * .5)) / FPS)
		check(film.index == i and film.mix._line == "en/" + c.voice and film.mix._speech.stream != null, "英文混音 " + c.id)
		check(film.ui().subtitle == _caption(c, true, true), "英文字幕 " + c.id)
		film.seek((c.start + c.duration - 1.) / FPS)
		check(film.ui().subtitle == english[c.id], "英文句尾 " + c.id)
	# 同一句上独立切换界面与配音，检查真正的混音、字幕和跳时结果。
	for en in [true, false]:
		for dub in [false, true]:
			_key(KEY_F7)
			for i in [21, 362]:
				var c: Dictionary = film.data.cuts[i]
				for offset in range(-1, int(c.duration - c.lead)):
					var at: float = (c.start + c.lead + offset) / FPS
					film.seek(at)
					check(film.ui().subtitle == _caption(c, en, dub), "断句 %d %s %s 帧 %d" % [i, en, dub, offset])
					if offset == 1:
						check(film.mix._line == ("en/" if dub else "") + c.voice, "独立切换配音")
		_key(KEY_F7)
		if en:
			_key(KEY_F6)


# 插入镜头会保存并恢复相机，Godot 分解与重组 Transform3D 时会有单精度舍入。
func _same_camera(a: Array, b: Array) -> bool:
	return a[0].is_equal_approx(b[0]) and a[1] == b[1]


# 独立于调度表列出每个专场的演员与地点，避免用调度器本身推导期望值。
func _episode(i: int, frame: int) -> Array:
	match i:
		10, 12, 13, 57, 383: return ["tea", "west", ["butler"]]
		15, 16: return ["discovery", "study", ["host", "doctor"]]
		24, 25, 184: return ["letter", "case", []]
		212, 213: return ["retirement", "rear", ["merchant"]]
		222, 223: return ["blackout", "hall", ["detective"]]
		225: return ["blackout", "hall", ["maid"]]
		245: return ["discovery", "merchant", ["merchant"]]
		263, 264, 265, 266, 267, 268, 269, 270:
			return ["trail", "gate", ["detective", "gardener", "hunter"]]
		0: return ["piano", "hall", ["detective", "pianist"]]
		319, 320: return ["piano", "hall", ["writer", "pianist"]]
		391, 392: return ["visitor", "rear", ["writer"]]
		408, 409, 410:
			return ["chase", "gate", ["writer"] if frame < 403 else []]
	return ["", "", []]


func _inspect(c: Dictionary) -> Array:
	var i: int = film.index
	var label := "段 %d " % i
	var rig = film.picture.rig
	var s: Dictionary = film.data.scenes[int(c.scene)]
	var camera: Camera3D = rig.lens
	var framing := [camera.global_transform, camera.fov]
	check(camera.current and camera.global_transform.is_finite() and camera.fov > 0., label + "镜头")
	var frame := floori(film.seconds * FPS + .00001)
	var local := frame - int(c.start)
	var elapsed := frame - int(s.start)
	var episode := _episode(i, elapsed)
	var part: String = episode[0]
	var ui: Dictionary = film.ui()
	var detail := ""
	var target := ""
	match i:
		7, 14, 40: detail = "matches"
		36: detail = "spill"
		77, 81:
			if (i == 77 and local < 162) or (i == 81 and local >= 32 and local < 140):
				detail = "sleeve"
				target = "packet"
		111, 112:
			detail = "wrapper"
			target = "weight"
		113, 114, 120:
			if i != 113 or local >= 100:
				detail = "register"
				target = "draft" if i == 120 else "book"
		192, 193:
			if i == 193 or local >= 97:
				detail = "paper"
				target = "menu"
		224, 233, 235, 389, 390:
			detail = "lining"
			target = "case"
		412, 415: detail = "byline"
	var inserts: Dictionary = film.picture.inserts
	for key in ["matches", "spill", "sleeve", "wrapper", "register", "paper", "lining", "byline"]:
		check(inserts[key].is_visible_in_tree() == (detail == key), label + "特写显隐 " + key)
	if detail == "sleeve":
		check(inserts.sleeve._ink.is_visible_in_tree() == (i == 81 and local >= 84), label + "落款出现时间")
	var prop: bool = detail != "" or part == "letter" or (part == "" and c.shot.begins_with("prop:"))
	var empty: bool = part == "" and c.shot.begins_with("view:")
	var wet_sleeve := i == 257 and local >= 65
	var small := detail != "" or wet_sleeve or i in [9, 21, 24, 25, 37, 232, 234, 236, 237, 319, 320, 355] or FOCUS.has(i) or (part == "trail" and elapsed >= 354 and elapsed < 711)
	check(ui.observation == small and ui.narrator == c.vo, label + "字幕形式")
	check(ui.subtitle == _caption(c, false, false), label + "字幕内容")
	check(film.picture.episodes.current == part, label + "专场调度")
	check(game.stage.visible != prop and film.picture.table.visible == prop, label + "布景")
	var roles: Array = episode[2]
	if part == "" and not prop and not empty:
		for id in s.actors:
			if ARRIVE.has(s.key) and id == ARRIVE[s.key][0] and i < ARRIVE[s.key][1]:
				continue
			if id == "maid" and (i == 86 and local >= 91 or i in [87, 88, 89, 90, 91, 92, 93]):
				continue
			roles.append(id)
	check(game.cast.visible == (not roles.is_empty()), label + "人物层")
	var actors := {}
	for id in game.cast.nodes:
		var actor: Node3D = game.cast.nodes[id]
		check(actor.is_visible_in_tree() == (id in roles), label + "出场 " + id)
		if actor.is_visible_in_tree():
			shown[id] = true
			actors[id] = [actor.transform, actor.get_child(0).transform, game.cast.silhouettes[id].prone]
	if prop:
		if target == "":
			target = "draft" if detail != "" else ("case" if part == "letter" else c.shot.trim_prefix("prop:"))
		check(film.picture.table._active == ("disc" if target == "scratch" else target), label + "特写")
	else:
		var room: String = episode[1]
		if part == "":
			room = EMPTY_ROOMS[c.shot.trim_prefix("view:")] if empty else ROOMS[s.place]
			if i == 151:
				room = "generator"
			if i == 291:
				room = "garden"
		check(rig.room == room and not game.stage.present.is_empty(), label + "地点 " + room)
		var world_time: float = c.get("world_time", s.time)
		check(game.stage.lights.outdoor_storm == (world_time < game.recording.event_time("storm_off")), label + "雪势")
	if not c.vo and c.speaker != "" and not small:
		check(c.speaker in actors and c.peer in actors, label + "对谈双方未入场")
	if FOCUS.has(i):
		var focus: String = FOCUS[i]
		check(focus in actors and not camera.is_position_behind(game.cast.nodes[focus].position + Vector3.UP), label + "特殊机位主体 " + focus)
	if i in [130, 131, 134, 135, 166, 167, 168, 169, 170, 171, 172, 179, 180]:
		var faces := ["writer"] if i < 134 else ["writer", "pianist"]
		if i >= 166:
			faces = ["pianist"] if i == 166 else ["detective", "pianist", "merchant"]
		for id in faces:
			check(id in actors and camera.is_position_in_frustum(_face_center(id)), label + "人物面部未入画 " + id)
	if part == "" and not prop and c.shot in ["talk", "hold", "enter"] and not FOCUS.has(i):
		# 几组固定反打另立构图。抽手后镜头抬高与宣读封套是有意的镜内运动。
		var axis: String = s.key
		match i:
			6, 8, 9, 37, 38, 39, 42: axis = "借火"
			21: axis = "冷茶改口"
			30, 31: axis = "晚宴宾客"
			87, 88, 89, 90, 92, 93: axis = "单问费恩"
			232, 234: axis = "俯身搜箱"
			236: axis = "起身%d" % local
			237: axis = "露西追问"
			257:
				if wet_sleeve:
					axis = "滴水袖口%d" % local
			355: axis = "红封套%d" % local
		if not cameras.has(axis):
			cameras[axis] = framing
		check(_same_camera(cameras[axis], framing), label + "对话机位漂移 " + axis)
	_props(i, c, part, actors, local)
	return [framing, actors, i, ui.subtitle, ui.observation, ui.left, ui.right, ui.left_mood, ui.right_mood, ui.left_free, ui.right_free, film.mix._line]


func _props(i: int, c: Dictionary, part: String, actors: Dictionary, local: int):
	var label := "段 %d " % i
	var e = film.picture.episodes
	check(e.dinner.visible == (i == 27), label + "十三席回忆")
	check(e.dynamo.visible == (i in [94, 95, 143, 150, 151, 154, 155]), label + "检修灯与飞轮")
	check(e.reading.visible == (i >= 353 and i <= 371 and i != 367), label + "宣读时的红封套")
	check(e.chase.visible == (part == "chase"), label + "追逐雪印泄漏")
	check(e.parcel.is_visible_in_tree() == (i in [96, 98, 99, 100, 101, 102]), label + "递交空套")
	var wet := i >= 254 and i <= 262
	check(e.overcoat.is_visible_in_tree() == (wet or i == 253) and (coat.get_active_material(0) != dry) == wet, label + "湿外套复原")
	if wet or i == 253:
		check(e.overcoat._towel.is_visible_in_tree() and e.overcoat._pocket.is_visible_in_tree() == wet, label + "毛巾与袋口")
		check(e.overcoat.get_node("Melt0").is_visible_in_tree() == wet, label + "袖口水滴")
	var gift := i in [411, 413, 414, 416, 417]
	check(e.handover.is_visible_in_tree() == gift, label + "琴边递稿")
	if gift:
		var page: Node3D = e.handover._sheet
		check(page.is_visible_in_tree() and film.picture.rig.lens.is_position_in_frustum(page.global_position), label + "稿纸未入画")
		var credits := {}
		for bit in page.get_children():
			if bit is Label3D and bit.text in ["By", "Vera", "Last line by", "Cole"]:
				credits[bit.text] = bit.is_visible_in_tree()
		check(credits == {"By":true, "Vera":true, "Last line by":i >= 416, "Cole":i >= 416}, label + "实景稿纸提前透露或缺少署名")
	var search := i >= 226 and i <= 237 and i not in [233, 235]
	check(e.search_case.is_visible_in_tree() == search, label + "搜箱")
	if search:
		check(e.search_case._box.is_visible_in_tree() and not e.search_case._box.get_node("Shellac").is_visible_in_tree(), label + "空箱泄露唱片")
	if i in [11, 52, 333, 384]:
		var cups = film.picture.table._props.cups
		check(cups.hands.is_visible_in_tree() == (i in [11, 384]) and cups.chipped.is_visible_in_tree() and not cups.whole.is_visible_in_tree(), label + "双手托盘与缺口杯")
	var keys := part == "piano" and not (i == 0 and local >= 90 and local < 136)
	check(e.piano.is_visible_in_tree() == keys, label + "琴键特写交接 第 %d 帧" % local)
	check(e.letter.visible == (part == "letter") \
		and e.trail.visible == (part == "trail") and e.discovery.visible == (part == "discovery"), label + "道具串场")
	if e.retirement._packet:
		check(e.retirement._packet.visible == (part == "retirement"), label + "唱片封套")
	var weight = film.picture.hand_props._weight
	check((is_instance_valid(weight) and weight.visible) == (i == 378), label + "作家手里的镇纸")
	if part == "letter":
		check(e.letter._post.visible == (i != 184) and e.letter._lock.visible == (i == 184) \
			and film.picture.table._set.case.visible == (i == 184), label + "来信与提箱暗锁")
	if part == "discovery":
		var victim := "merchant" if i == 245 else "host"
		check(game.cast.silhouettes[victim].prone, label + "受害者未倒地")
		var clock = e.discovery._clock
		check((is_instance_valid(clock) and clock.is_visible_in_tree()) == (i == 245), label + "落地小钟")
		if i == 245 and clock:
			check(absf(angle_difference(clock.get_node("Hour").rotation.y, -TAU * .05)) < .00001 \
				and absf(angle_difference(clock.get_node("Minute").rotation.y, -TAU * .6)) < .00001, label + "停表并非十二点三十六分")
	for id in ["maid", "butler"]:
		if not actors.has(id):
			continue
		var serving: bool = int(c.scene) == 6 if id == "maid" else (part == "tea" or int(c.scene) in [0, 1, 3, 4] \
			or c.id in ["07_022", "07_023", "07_024", "07_025"])
		check((clothes[id].mesh == original[id]) == serving, label + "持物服装 " + id)
		if id == "butler":
			check(tray.visible == serving, label + "管家茶盘")


func _at(i: int, offset: int):
	var c: Dictionary = film.data.cuts[i]
	film.seek((c.start + offset) / FPS)
	check(film.index == i, "专场跳转 %d" % i)
	_inspect(c)


func _opening():
	# 两次弹错的都是中间一音。手、黑键、原琴在切回大厅时同时归位。
	for shift in [0, 112]:
		for n in 3:
			_at(0, shift + [30, 50, 71][n])
			var piano = film.picture.episodes.piano
			check(piano._pianist.skin.is_visible_in_tree() and not piano._hand.is_visible_in_tree() and not piano._keyboard.concert.visible, "艾琳弹琴的手")
			for k in 4:
				var angle: float = piano._keyboard._keys[k].rotation.x
				check(angle > .03 if k == [0, 3, 2][n] else is_zero_approx(angle), "片头错音 %d / %d" % [n, k])
	for f in [89, 90, 135, 136, 90, 89]:
		_at(0, f)
		var keyboard = film.picture.episodes.piano._keyboard
		check(keyboard.concert.visible == (f in [90, 135] and keyboard._prior), "片头原琴归位 %d" % f)
	var matches = film.picture.inserts.matches
	for f in [39, 44]:
		_at(7, f + 36)
		var stick: Transform3D = matches._match.global_transform
		var camera: Camera3D = film.picture.rig.lens
		var framing := [camera.global_transform, camera.fov]
		check(matches._roy.is_visible_in_tree() and matches._cole.is_visible_in_tree() and camera.is_position_in_frustum(stick.origin), "两人交接火柴")
		_at(40, f)
		check(stick.is_equal_approx(matches._match.global_transform) and _same_camera(framing, [camera.global_transform, camera.fov]), "借火回忆错位")
	_at(14, 40)
	check(not matches._roy.is_visible_in_tree() and matches._cole.is_visible_in_tree(), "空划后只留下科尔的手")
	_at(28, 90)
	var toast: Node3D = game.cast.nodes.host.get_node("Toast")
	check(toast.is_visible_in_tree(), "父亲手里的酒杯")
	_at(36, 0)
	var cup: Node3D = film.picture.inserts.spill._cup
	check(not toast.is_visible_in_tree() and cup.is_visible_in_tree() and cup.basis.y.y > .99, "切到手部酒杯")
	_at(36, 46)
	var impact := cup.transform
	_at(36, 125)
	check(cup.basis.y.y < .2 and cup.position.z > impact.origin.z + .4, "失手后滚杯")
	_at(36, 46)
	check(impact.is_equal_approx(cup.transform), "倒回滚杯")
	_at(42, 152)
	_at(43, 0)
	check(tray.is_visible_in_tree(), "问到茶杯才带入马丁")


func _departure():
	_at(86, 0)
	var lucy: Node3D = game.cast.nodes.maid
	var start := lucy.position
	_at(86, 90)
	check(lucy.position.distance_to(start) > 1. and not film.picture.rig.lens.is_position_in_frustum(lucy.position + Vector3.UP), "晚安后露西走出画面")
	_at(86, 91)
	_at(87, 0)
	_at(86, 0)
	check(lucy.position.is_equal_approx(start), "倒回晚安没有回到原位")
	_at(96, 110)
	var packet: Node3D = film.picture.episodes.parcel._packet
	var give := packet.global_transform
	_at(97, 0)
	check(not packet.is_visible_in_tree(), "交接插入镜头仍有第二只空套")
	_at(98, 0)
	check(packet.is_visible_in_tree() and not give.is_equal_approx(packet.global_transform), "空套未交到罗伊手里")
	_at(96, 110)
	check(give.is_equal_approx(packet.global_transform), "空套未回到马丁手里")


func _case():
	var lining = film.picture.inserts.lining
	for i in [224, 389]:
		_at(i, 0)
		var shut: float = lining._lid.rotation.x
		_at(i, 40)
		check(shut - lining._lid.rotation.x > 1.5, "箱盖没有弹开")
	for i in [233, 235, 390, 235, 233]:
		_at(i, 59)
		check(lining._pull._hand.is_visible_in_tree() == (i == 235), "只有马丁翻开内衬")
		check(lining._lining.rotation.x < -1. if i == 235 else is_zero_approx(lining._lining.rotation.x), "夹层露出时机")
		if i == 235:
			check(lining._case.get_node("Shellac").is_visible_in_tree(), "内衬下没有唱片")
			_at(235, 110)
			check(is_zero_approx(lining._lining.rotation.x), "切回大厅前未放平内衬")
	_at(236, 0)
	var lens: Camera3D = film.picture.rig.lens
	var low := lens.global_transform
	var wide := lens.fov
	_at(236, 85)
	check(lens.global_position.y > low.origin.y and lens.global_basis.z.y < low.basis.z.y and lens.fov < wide, "搜箱后没有随马丁起身")
	_at(355, 0)
	var before := lens.global_position
	_at(355, 92)
	check(lens.global_position.x < before.x and lens.global_position.z > before.z, "红封套没有推近")


func _coat_and_page():
	_at(257, 64)
	var lens: Camera3D = film.picture.rig.lens
	var wide := lens.fov
	_at(257, 65)
	check(lens.fov < wide, "滴水袖口没有切入特写")
	_at(257, 133)
	var drop: Node3D = film.picture.episodes.overcoat.get_node("Melt0")
	var high := drop.global_position
	_at(257, 134)
	check(high.y - drop.global_position.y > .028 and lens.is_position_in_frustum(drop.global_position), "袖口水珠没有在画面中落下")
	_at(258, 21)
	var detail := lens.global_transform
	_at(258, 22)
	check(detail.origin.distance_to(lens.global_position) > .5, "护住袋口后未切回人物")
	_at(253, 0)
	_at(257, 133)
	check(high.is_equal_approx(drop.global_position), "倒回后水珠错位")
	_at(411, 0)
	var page: Node3D = film.picture.episodes.handover._sheet
	var from := page.global_position
	_at(411, 130)
	var joint := page.global_position
	check(from.distance_to(joint) > .2, "艾琳未把稿纸递出去")
	_at(412, 0)
	_at(413, 0)
	check(joint.distance_to(page.global_position) < .013, "署名特写前后交接位置断裂")
	_at(413, 80)
	check(page.global_position.y > joint.y + .11, "罗伊未举稿")
	_at(417, 92)
	check(page.global_position.y < joint.y, "静默后没有放低稿纸")
	_at(411, 0)
	check(from.is_equal_approx(page.global_position), "倒带没有还给艾琳")


func _face_center(id: String) -> Vector3:
	var attention = game.cast.attention[id]
	var sk: Skeleton3D = attention._sk
	var neck := sk.global_transform * sk.get_bone_global_pose(attention._neck)
	return neck.origin + neck.basis.y.normalized() * .143


func _continuations():
	# 科尔从「半句」讲到面包，隔着艾琳的肩不停机。琴和刻字的对答也共用一条推轨。
	# 比较跨句这一步与前一步，避免第二句重新起步、换轴或跳焦段。
	var lens: Camera3D = film.picture.rig.lens
	for i in [130, 134]:
		var end := int(film.data.cuts[i].duration) - 1
		_at(i, end - 1)
		var first := lens.global_transform
		var fov := lens.fov
		_at(i, end)
		var last := lens.global_transform
		var delta := last.origin - first.origin
		var turn := last.basis.z - first.basis.z
		var span := lens.fov - fov
		fov = lens.fov
		_at(i + 1, 0)
		check(delta.length() > .0001 and (lens.global_position - last.origin).distance_to(delta) < .00001, "跨句推轨断开 %d" % i)
		check((lens.global_basis.z - last.basis.z).distance_to(turn) < .00001 and absf(lens.fov - fov - span) < .0001, "跨句换轴或变焦 %d" % i)
	# 女儿听到母亲的声音后，先给反应，再从费恩解释正反面起恢复固定三人镜。
	_at(166, 48)
	var close := lens.global_position.distance_to(_face_center("pianist")) * tan(deg_to_rad(lens.fov * .5))
	_at(167, 0)
	var wide := lens.global_position.distance_to(_face_center("pianist")) * tan(deg_to_rad(lens.fov * .5))
	check(close < wide and not film.ui().observation, "艾琳的反应镜没有切回三人对谈")
	check(_same_camera(samples[167][0], samples[180][0]), "唱片试音前后三人机位漂移")


func _boundaries():
	_continuations()
	_coat_and_page()
	_opening()
	_departure()
	_case()
	# 同一镜内从主场切入特写再倒回，不能把替换的物件留在原场景中。
	for frame in [161, 162, 161]:
		_at(77, frame)
	for frame in [31, 32, 103, 104, 139, 140, 139, 103, 31]:
		_at(81, frame)
	for frame in [99, 100, 144, 99]:
		_at(113, frame)
	for i in [77, 97, 114, 33, 120, 125]:
		_at(i, 1)
		if i in [97, 33, 125]:
			var original_prop: String = film.cut.shot.trim_prefix("prop:")
			check(film.picture.table._set[original_prop].is_visible_in_tree(), "借用过的实物缺失 " + original_prop)
	for frame in [96, 97, 162, 96]:
		_at(192, frame)
	_at(193, 60)
	_at(367, 0)
	check(film.picture.table.get_node("menu/Dinner/Whale").is_visible_in_tree(), "蓝鲸菜单未还原")
	for i in 3:
		_at(319, [76, 95, 115][i])
		var keyboard = film.picture.episodes.piano._keyboard
		check(not keyboard.concert.visible and keyboard._keys[i].rotation.x > .03, "琴键未按下 %d" % i)
	_at(320, 67)
	var piano = film.picture.episodes.piano._keyboard
	for key in piano._keys:
		check(is_zero_approx(key.rotation.x), "未弹的末音")
	_at(321, 0)
	check(piano.concert.visible == piano._prior, "未还原原琴")
	_at(264, 176)
	_at(264, 177)
	_at(266, 202)
	_at(267, 0)
	for i in [223, 225]:
		_at(i, 0)
		check(is_equal_approx(film.ui().fade, 0. if i == 223 else 1.), "受袭开场明暗")
		_at(i, int(film.data.cuts[i].duration) - 1)
		check(is_equal_approx(film.ui().fade, 1. if i == 223 else 0.), "受袭收尾明暗")
	var stamps := {
		5:"清晨七点零五分　大厅", 10:"清晨七点零七分　书房外", 11:"清晨七点零七分　书房外",
		14:"清晨七点零七分　大厅", 15:"七点三十分　书房", 17:"送茶后二十九分钟　七点三十六分　大厅",
		40:"清晨七点零五分　大厅", 41:"清晨七点零七分　大厅", 383:"清晨七点零七分　书房外"
	}
	for i in stamps:
		_at(i, 0)
		check(film.ui().stamp == stamps[i], "回忆时刻 %d" % i)
	var previous := 0.
	var fixed: Array = []
	for offset in [0, 32, 33, 46, 47, 94, 95, 122]:
		_at(410, offset)
		var lens: Camera3D = film.picture.rig.lens
		var framing := [lens.global_transform, lens.fov]
		if fixed.is_empty():
			fixed = framing
		if offset <= 46:
			check(_same_camera(fixed, framing), "越门中的弯道机位漂移")
		else:
			check(lens.global_position.y > fixed[0].origin.y and lens.global_basis.z.y > fixed[0].basis.z.y, "没有转向雪印")
			if offset == 122:
				var tracks: Array = film.picture.episodes.chase.tracks.contacts
				check(tracks.map(func(m): return m.step) == range(36, 44) and tracks.all(func(m): return m.id == "writer" and m.print.is_visible_in_tree()), "越门后只留科尔的鞋印 %s" % [tracks.map(func(m): return m.step)])
		var cole: Node3D = game.cast.nodes.writer
		check(cole.position.z > previous and not game.cast.nodes.hunter.visible and not film.footfalls._tracks.has("hunter"), "科尔未独自跑远")
		previous = cole.position.z
		if not cole.visible:
			check(not lens.is_position_in_frustum(cole.position + Vector3.UP), "尚未出画就隐藏科尔")
			check(not film.footfalls._tracks.has("writer"), "离场后仍有脚步")


# 让场景的真实 HUD 生成命中区，再把鼠标事件交给游戏，防止隐藏面板仍拦截点击。
func _hit(action: String, dialogue_only := false) -> Rect2:
	for hit in game.panel.hits:
		if hit[1] == action:
			var box: Rect2 = hit[0]
			# 鼠标松开也会唤出底部工具栏，单独核对对白框内的同名按钮。
			if dialogue_only and box.get_center().y > game.panel.h * .9:
				continue
			check(game.panel.action_at(box.get_center()) == action, "控件被遮挡 " + action)
			return box
	return Rect2()


func _buttons():
	for i in [1, 12, 24, 110, 131, 134, 135, 166, 167, 192, 266, 319, 409]:
		var c: Dictionary = film.data.cuts[i]
		_at(i, 120 if i == 192 else int(c.lead + c.length * .5))
		await process_frame
		await process_frame
		var box := _hit("story/nextline")
		var subtitle: bool = c.vo or film.ui().observation
		check(box.has_area() and (_hit("story/mode", true).has_area() == (not subtitle)), "字幕交互 %d" % i)
		if not box.has_area():
			continue
		var click := InputEventMouseButton.new()
		click.position = box.get_center()
		click.button_index = MOUSE_BUTTON_LEFT
		click.pressed = true
		game._input(click)
		click.pressed = false
		game._input(click)
		var next: int = i + 1
		while next < film.data.cuts.size() and film.data.cuts[next].voice == "":
			next += 1
		check(film.index == next and film.playing, "点击字幕下一句 %d" % i)
	_key(KEY_C)
	await process_frame
	await process_frame
	check(not film.captions and not _hit("story/nextline").has_area(), "字幕关掉后仍有对白热区")
	_key(KEY_C)


func _story():
	var world = game.recording
	var death: float = world.event_time("merchant_death_unseen")
	var escape: float = world.event_time("killer_escaped")
	var replay := []
	var clock_seen := false
	check(death == 320400. and world.at(death - 1.).poses.merchant.status == "retired" \
		and world.at(death).poses.merchant.status == "dead", "出版商遇害时刻")
	check(world.event_time("storm_off") == 547200. and escape == 554400. \
		and world.at(escape - 1.).outcome == null and world.at(escape).outcome == "killer_escaped" \
		and world.at(escape).poses.writer.status == "out", "雪停与逃脱")
	for i in film.data.cuts.size():
		var c: Dictionary = film.data.cuts[i]
		var s: Dictionary = film.data.scenes[int(c.scene)]
		if c.shot == "view:clock" and c.chapter == 3:
			clock_seen = true
			film.seek(_middle(c))
			check(film.ui().stamp == "唱针落下后三分钟", "唱片的时间提示")
		if c.chapter < 7:
			check(c.action not in ["strike", "shove", "flee"], "提前揭露袭击者")
		if s.time == world.event_time("writer_attack") and c.chapter < 7:
			check("writer" not in s.actors and c.speaker != "writer", "受袭时泄露身份")
		if c.action in ["strike", "shove", "flee"]:
			replay.append([c.action, "gate" if c.action == "flee" else s.actors[1]])
			check(s.actors[0] == "writer", "回溯时身份错误")
			film.seek((c.start + c.duration - 1.) / FPS)
			if c.action == "shove":
				check(game.cast.silhouettes[s.actors[1]].prone, "未表现倒地 " + s.actors[1])
			if c.action == "flee":
				check(not game.stage.lights.outdoor_storm and film.picture.rig.room == "gate", "逃离庄园时的天气与位置")
	check(replay == [["shove", "host"], ["strike", "detective"], ["shove", "merchant"], ["flee", "gate"]], "揭晓后的重演顺序")
	check(clock_seen, "缺少时间提示")
	# 同一段录音伪造了不在场证明。开场不暴露唱片来源，回溯才交代时间差。
	_at(165, 45)
	check(film.cut.id == "04_090" and film.cut.speaker == "vera" and film.cut.gramophone and film.cut.vo and film.ui().role == "留声机录音" and not game.cast.visible, "薇拉仅以一声口述出现")
	for id in ["01_001", "04_025", "07_028", "08_024"]:
		var c: Dictionary = film.data.cuts[lines[id]]
		film.seek(_middle(c))
		check(c.record and c.voice == "01_001" and c.vo and not game.cast.nodes.host.is_visible_in_tree(), "唱片 " + id)
		check(film.ui().role == ("门后的声音" if id == "01_001" else "留声机录音"), "录音来源 " + id)
	check("七点零四分" in film.data.cuts[lines["08_022"]].text and "三分钟" in film.data.cuts[lines["08_022"]].text, "假口供时间")
	check("十二点三十六分" in film.data.cuts[lines["05_037"]].text, "摔停的小钟")
	_unchanged()


func _key(key: Key):
	var event := InputEventKey.new()
	event.keycode = key
	event.pressed = true
	game._input(event)


func _checkpoint(at: float, label: String):
	var cfg := ConfigFile.new()
	check(film.resume_time == at and cfg.load(film.SAVE) == OK \
		and absf(cfg.get_value("film", "position", -1.) - at) < .000001, label + " 未保存最新片位")


func _progress_recovery():
	# 分秒、四位整数、章节循环小数均须可读。无指数的小数不能误当成指数。
	for stamp: String in ["37.25", "456", "1196.25", "1.1451234477", "2.5e2", "11E-1"]:
		var raw := ("[film]\r\nposition=" + stamp + "\r\n").to_utf8_buffer()
		var sample: Dictionary = film.Progress._decode(raw, film.duration)
		check(sample.get("position") == stamp.to_float(), "续看秒数解析错误 " + stamp)
	for pair in timeline:
		var frame := int(pair[1].start)
		var cfg := ConfigFile.new()
		cfg.set_value("film", "position", frame / FPS)
		var point: Dictionary = film.Progress._decode(cfg.encode_to_text().to_utf8_buffer(), film.duration)
		check(floori(point.get("position", -1.) * FPS + .00001) == frame, "续看错过首帧 %d" % frame)
	var partial := "[film]\nposition=nan\ncaptions=false\nvoice=1".to_utf8_buffer()
	check(film.Progress._decode(partial, film.duration) == {"captions":false}, "片位损坏丢失了有效偏好")
	# 真实旧档无版号。开关类型损坏时保留有效秒数和另一个正常开关。
	var legacy := ConfigFile.new()
	legacy.set_value("film", "position", 321)
	legacy.set_value("film", "captions", "false")
	legacy.set_value("film", "voice", false)
	check(legacy.save(film.SAVE) == OK, "创建旧版存档")
	var player = load("res://cinema/player.gd").new()
	root.add_child(player)
	check(player.resume_time == 321. and player.captions and not player.voiced, "旧秒数或开关容错")
	player.free()
	film.seek(501.25)
	film.save()
	var good := FileAccess.get_file_as_bytes(film.SAVE)
	film.seek(740.25)
	film.save()
	check(FileAccess.get_file_as_bytes(film.Progress.BACKUP) == good, "前一份有效进度未备份")
	for bad in ["", "nan", "1e999", "-1", "1972.7", "9999", "[1, 2]"]:
		var file := FileAccess.open(film.SAVE, FileAccess.WRITE)
		file.store_string("[film]\nposition=" + bad)
		file.close()
		var saved: Dictionary = film.Progress.load_user(film.duration)
		check(saved.get("position") == 501.25, "损坏进度未回退到备份 " + bad)
	film.seek(512.)
	film.save()
	_checkpoint(512., "损坏后恢复")
	check(FileAccess.get_file_as_bytes(film.Progress.BACKUP) == good \
		and not FileAccess.file_exists(film.Progress.TEMP), "损坏主档覆盖了好备份或遗留临时文件")
	var saved := FileAccess.get_file_as_bytes(film.SAVE)
	film.seek(750.)
	for flag in ["silent", "clean"]:
		film.set(flag, true)
		film.save()
		film.set(flag, false)
		check(film.resume_time == 512. and FileAccess.get_file_as_bytes(film.SAVE) == saved, "取景覆盖进度 " + flag)


func _drag_keyboard():
	_key(KEY_SPACE)
	await process_frame
	await process_frame
	var track := _hit("story/timeline")
	check(track.has_area() and not film.playing, "暂停后未找到进度条")
	var before := FileAccess.get_file_as_bytes(film.SAVE)
	var drag := InputEventMouseButton.new()
	drag.button_index = MOUSE_BUTTON_LEFT
	drag.position = track.get_center()
	drag.pressed = true
	game._input(drag)
	for i in 12:
		var move := InputEventMouseMotion.new()
		move.position = drag.position + Vector2(i * 8., 0.)
		game._input(move)
	check(film.seconds > film.duration * .5 and FileAccess.get_file_as_bytes(film.SAVE) == before,
		"拖动时没有预览或逐帧改写了存档")
	_key(KEY_HOME)
	drag.pressed = false
	game._input(drag)
	check(film.playing and film.seconds == 0., "松开旧拖动覆盖了 Home")
	drag.pressed = true
	game._input(drag)
	drag.pressed = false
	game._input(drag)
	check(film.playing and absf(film.seconds - film.duration * .5) < .001, "正常拖动结束未恢复播放")
	_checkpoint(film.seconds, "拖动松手")


func _controls():
	film.seek(740.25)
	_key(KEY_SPACE)
	game._process(.1)
	check(not film.playing and film.seconds == 740.25, "空格暂停")
	_key(KEY_TAB)
	_key(KEY_ESCAPE)
	check(not film.panel and not film.playing and game.screen == "story", "章节遮罩恢复暂停")
	for command in ["salon", "observe", "cinema", "bookmark", "play"]:
		game.act(command)
	check(game.screen == "story" and not film.playing and film.seconds == 740.25, "放映期间误触观察操作")
	_key(KEY_RIGHT)
	check(film.seconds == 750.25 and not film.playing, "快进")
	_checkpoint(750.25, "暂停快进")
	_key(KEY_LEFT)
	check(film.seconds == 740.25 and not film.playing, "快退")
	_key(KEY_SPACE)
	for n in film.data.chapters.size():
		_key(KEY_TAB)
		check(film.panel and not film.playing, "章节面板")
		game.act("story/chapter/%d" % n)
		check(absf(film.seconds * FPS - CHAPTER_FRAMES[n]) < .00001 and not film.panel and film.playing, "切章 %d" % n)
		var first := ["track", "", "", "engine_smoke", "blue_table", "morning_table", "", ""]
		if first[n] != "":
			check(film.index == -1 and film.cut.get("space") == first[n], "没有落到章首空镜 %d" % n)
		else:
			check(film.index == CHAPTER_CUTS[n], "没有落到章卡 %d" % n)
	_key(KEY_END)
	game._process(.1)
	check(not film.playing and film.ui().end and film.cut.card == "ending", "片尾停留")
	_checkpoint(0., "跳到片尾")
	check(film.Progress.load_user(film.duration).get("position") == 0., "已完播的剧情从备份恢复了旧进度")
	var clock = film.titles._playback
	check(clock._time(film.seconds, film.duration) == clock._time(roundf(film.duration)), "末帧计时与片长不一致")
	check(clock._time(59.95, film.duration) == "00:59", "放映中计时提前进位")
	_key(KEY_SPACE)
	check(film.playing and film.seconds == 0., "从片尾重播")
	_manual()
	_unchanged()


func _manual():
	check(not film.manual, "默认自动播放")
	check(film.notebook.known(0.).is_empty() and film.notebook.known(TOTAL / FPS).size() == 71, "手记解锁范围")
	film.seek(740.25)
	var early: Array = film.notebook.known(film.seconds)
	check(not early.is_empty() and early.size() < 71, "前半段手记")
	for entry in early:
		check(entry.at <= film.seconds and entry.chapter <= film.cut.chapter, "手记提前揭露 " + entry.id)
	_key(KEY_J)
	game._process(.1)
	check(film.notes and not film.playing and film.seconds == 740.25, "手记未冻结进度")
	_checkpoint(740.25, "翻阅手记")
	_key(KEY_ESCAPE)
	check(not film.notes and film.playing and game.screen == "story", "关闭手记未续播")
	_key(KEY_SPACE)
	_key(KEY_J)
	_key(KEY_J)
	check(not film.notes and not film.playing, "手记未恢复暂停")
	_key(KEY_SPACE)
	film.seek(_middle(film.data.cuts[lines["01_040"]]))
	_key(KEY_ENTER)
	check(film.cut.id == "01_041", "自动模式下一句")
	_key(KEY_UP)
	check(film.cut.id == "01_040", "上一句")
	_key(KEY_DOWN)
	check(film.cut.id == "01_041", "下一句")
	_key(KEY_UP)
	_key(KEY_P)
	for id in ["01_040", "01_041", "01_042", "01_043"]:
		for step in 200:
			if not film.playing:
				break
			game._process(.1)
		check(film.manual and film.waiting and not film.playing and film.cut.id == id, "逐句等待 " + id)
		var seconds: float = film.seconds
		_checkpoint(seconds, "逐句等待 " + id)
		check(absf(seconds + .001 - (film.cut.start + film.cut.duration) / FPS) < .000001 and film.ui().subtitle == film.cut.text, "句尾保留字幕 " + id)
		game._process(.1)
		check(film.seconds == seconds, "逐句等待期间仍在播放")
		var expected: int = -1 if id == "01_043" else film.index + 1
		_key(KEY_SPACE if id == "01_040" else KEY_ENTER)
		check(film.playing and not film.waiting and film.index == expected, "逐句继续且保留无对白镜头 " + id)
	_key(KEY_P)
	check(not film.manual, "恢复自动播放")
	check(film.cut.get("space") == "landing" and absf(film.seconds * FPS - 1770.) < .00001, "逐句继续跳过楼梯空镜")
	check(film.notebook.known(film.seconds).size() == 1, "空镜接在第一条手记解锁之后")
	_key(KEY_UP)
	check(film.cut.id == "01_043" and film.notebook.known(film.seconds).is_empty(), "从空镜回上一句没有收回手记")
	film.seek(1800. / FPS)
	_key(KEY_DOWN)
	check(film.cut.id == "01_044", "空镜下一句没有跳到借火")


func _modes():
	# 跨章空镜有独立的播放位置。暂停保存后要回到该镜中间，不跳到章卡。
	var gap: Dictionary = spaces[24]
	var at: float = (gap.start + 71.) / FPS
	film.seek(at)
	_key(KEY_SPACE)
	var scale := minf(game.panel.w / 1600., game.panel.h / 900.)
	# The 3.0.1 title page places the detective entry above the feature.
	var story_y := -40. if game.panel.cover.has_method("navigate") else -115.
	game.panel.cursor = Vector2(game.panel.w * .235, game.panel.h * .5 + story_y * scale)
	_key(KEY_ESCAPE)
	await process_frame
	await process_frame
	check(_hit("story").has_point(game.panel.cursor), "返回菜单时的光标应停在从头播放按钮内")
	check(game.panel.cover.options(game)[game.panel.cover.choice][0] == "story_continue", "暂停返回时未选中继续剧情")
	_key(KEY_ENTER)
	check(film.playing and absf(film.seconds - at) < .000001 and film.cut.get("space") == "engine_smoke", "空镜续看")
	_space(gap)
	film.seek(740.25)
	_key(KEY_C)
	_key(KEY_V)
	_key(KEY_ESCAPE)
	check(clothes.butler.mesh == original.butler and clothes.maid.mesh == original.maid and tray.visible, "退出未还原持物")
	check(game.screen == "menu" and game.rig.lens.current and not film.picture.rig.lens.current, "退出放映")
	var config := ConfigFile.new()
	check(config.load(film.SAVE) == OK and config.get_value("film", "position") == 740.25 \
		and not config.get_value("film", "voice") and not config.get_value("film", "captions"), "放映存档")
	var saved := FileAccess.get_file_as_bytes(film.SAVE)
	game.act("resume")
	game._process(0.)
	check(game.screen == "watch", "恢复观察")
	check(_light() == daylight_before, "放映后未归还观察模式的天光和风雪")
	_unchanged()
	_reenact(saved)
	_unchanged()
	game.act("salon")
	game._process(.05)
	var origin: Vector3 = game.cast.position
	var point: Vector2 = game.practice.pilot.point
	game.act("menu")
	check(saved == FileAccess.get_file_as_bytes(film.SAVE), "会客室改写放映档")
	game.act("story_continue")
	check(film.playing and film.seconds == 740.25 and not film.captions and not film.voiced, "继续剧情")
	_key(KEY_C)
	_key(KEY_V)
	game.act("menu")
	game.act("resume")
	game._process(0.)
	check(game.screen == "walk" and game.cast.position == origin and game.practice.pilot.point == point, "恢复会客室")
	game.act("exit_walk")
	game._process(0.)
	game.act("menu")
	game.act("story")
	check(film.seconds == 0. and film.playing and film.voiced and film.captions, "重新开场")


func _reenact(saved: PackedByteArray):
	var before: Dictionary = game.viewpoint()
	var places := ["study", "hall", "merchant", "gate"]
	for i in places.size():
		_key(KEY_K)
		check(game.links_open, "K 打开剧情重演")
		game._process(.1)
		check(game.reel.position == before.time, "选择重演时观察时钟未暂停")
		_key(KEY_1 + i)
		check(floori(film.excerpt.x * FPS) == REPLAYS[i][0] and floori(film.excerpt.y * FPS) == REPLAYS[i][1] - 1, "重演起止帧 %d" % i)
		check(game.screen == "story" and film.ui().linked and film.scene.place == places[i], "重演入口 %d" % i)
		_key(KEY_TAB)
		_key(KEY_J)
		check(not film.notes and not film.panel, "重演打开了正片手记或章节")
		_key(KEY_LEFT)
		check(film.seconds >= film.excerpt.x and film.scene.place == places[i], "越过重演起点")
		if i % 2 == 0:
			_key(KEY_ESCAPE)
		else:
			film.seek(film.excerpt.y + 5.)
			check(film.scene.place == places[i] and film.index == [386, 390, 398, 410][i], "越过重演终点")
			game._process(.1)
		check(game.screen == "watch" and film.excerpt == Vector2.ZERO and game.rig.lens.current, "没有返回观察")
		check(game.viewpoint() == before and not game.links_open, "重演改动了原时钟或构图")
		check(saved == FileAccess.get_file_as_bytes(film.SAVE), "重演改写了续看进度")
		game._process(0.)
		# 前三场以对白作结。逐句模式应在末句仍能停留，继续时只退回一次。
		if i < 3:
			_key(KEY_K)
			_key(KEY_1 + i)
			_key(KEY_P)
			film.seek(film.excerpt.y - .02)
			game._process(.1)
			check(game.screen == "story" and film.waiting and not film.playing \
				and film.cut.id == ["08_025", "08_027", "08_032"][i], "重演漏掉逐句末句 %d" % i)
			_key([KEY_SPACE, KEY_ENTER, KEY_P][i])
			game._process(.1)
			check(game.screen == "watch" and game.viewpoint() == before \
				and saved == FileAccess.get_file_as_bytes(film.SAVE), "重演末句继续后未归还原镜头或覆盖续看")
			game._process(0.)
	_key(KEY_K)
	_key(KEY_ESCAPE)
	check(game.screen == "watch" and not game.links_open, "关闭重演选择")


func _whole():
	var slot := 0
	for frame in TOTAL:
		var c: Dictionary = timeline[slot][1]
		if frame == c.start + c.duration:
			slot += 1
			c = timeline[slot][1]
		var expected: int = timeline[slot][0]
		check(film.playing and film.index == expected and film.cut.start == c.start and absf(film.seconds * FPS - frame) < .00001, "逐帧错位 %d" % slot)
		if expected == -1:
			_space(c)
			space_frames += 1
		elif film.index == expected:
			_inspect(c)
		game._process(1. / FPS)
		if "atlas" in film and film.atlas.active:
			check(absf(film.seconds*FPS-frame-1)<.00001, "图谱没有在章节边界暂停")
			film.atlas.close(film)
		elapsed_frames += 1
		# 主场景已停用自动更新。定期让引擎处理音频回调与延迟释放，不推动影片时钟。
		if elapsed_frames % 9000 == 0:
			print("EBONY_FEATURE 逐帧 ", elapsed_frames, " / ", TOTAL)
		if elapsed_frames % 120 == 0:
			await process_frame
	check(space_frames == 5181 and elapsed_frames == TOTAL, "空镜或正片帧数")
	check(film.seconds == TOTAL / FPS and not film.playing and film.ui().end and film.resume_time == 0., "第 59181 帧未正常结束")
	game._process(.1)
	check(film.seconds == TOTAL / FPS and not film.playing, "剧终后未停住")
	var ended := ConfigFile.new()
	check(ended.load(film.SAVE) == OK and ended.get_value("film", "position") == 0., "完播后仍保留旧的续看位置")
