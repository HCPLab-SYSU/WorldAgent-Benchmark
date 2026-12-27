extends RefCounted
const Lang = preload("res://locale/language.gd")
const FILE = "user://display.ini"
const DEFAULT_VOICE := 2  # English
var config = ConfigFile.new()
var sensitivity := 100
var invert_y := false
var fast_walk := false
var pause_away := true
var text_size := 100
var music_level := 100
var voice_level := 100
var dirty := false
var _save_at := 0
var failed := false


func _option(group: String, key: String, allowed: Array, fallback: int) -> int:
	var value = config.get_value(group, key, fallback)
	return value if value is int and value in allowed else fallback


func _flag(group: String, key: String, fallback: bool) -> bool:
	var value = config.get_value(group, key, fallback)
	return value if value is bool else fallback


func _level(key: String) -> int:
	var value = config.get_value("audio", key, 100)
	return clampi(value, 0, 100) if value is int else 100


func load_user(game):
	if config.load(FILE) != OK:
		config.clear()
	var language = config.get_value("language", "interface", "en")
	Lang.en = not (language is String and language == "zh")
	Lang.audio_mode = _option("language", "voice", [0, 1, 2], DEFAULT_VOICE)
	var quality = config.get_value("picture", "quality", 1)
	game.quality = quality if quality is int and quality >= 0 and quality < game.video.PRESETS.size() else 1
	var v = game.video
	v.preset(game.quality)
	v.cap = _option("picture", "cap", v.CAPS, 60)
	v.scale = _option("picture", "scale", v.SCALES, v.scale)
	v.aa = _option("picture", "aa", [0, 1, 2, 3], v.aa)
	v.shadows = _option("picture", "shadows", [0, 1, 2], v.shadows)
	v.fog = _option("picture", "fog", [0, 1, 2], v.fog)
	v.ao = _flag("picture", "ao", v.ao)
	v.indirect = _flag("picture", "indirect", v.indirect)
	v.meter = _flag("picture", "meter", false)
	v.economy = _flag("picture", "economy", true)
	v.compact_textures = _flag("picture", "compact_textures", false)
	v.film_frame = _flag("picture", "film_frame", false)
	var d = game.display
	d.mode = _option("display", "mode", d.MODES, Window.MODE_FULLSCREEN)
	d.last_full = _option("display", "last_full", [Window.MODE_FULLSCREEN, Window.MODE_EXCLUSIVE_FULLSCREEN], Window.MODE_FULLSCREEN)
	var size = config.get_value("display", "window", d.window_size)
	if size is Vector2i and size.x >= 320 and size.y >= 180 and size.x <= 16384 and size.y <= 16384:
		d.window_size = size
	var screen = config.get_value("display", "monitor", -1)
	d.monitor = screen if screen is int else -1
	d.maximized = _flag("display", "maximized", false)
	var sync = config.get_value("picture", "sync", game.sync_mode)
	if sync is int:
		game.set_sync(sync)
	var volume = config.get_value("audio", "volume", .62)
	var music = config.get_value("audio", "music", true)
	var muted = config.get_value("audio", "mute", false)
	game.volume = clampf(volume, 0., 1.) if (volume is float or volume is int) and is_finite(volume) else .62
	game.music = music if music is bool else true
	game.muted = muted if muted is bool else false
	music_level = _level("music_level")
	voice_level = _level("voice_level")
	text_size = _option("language", "text_size", [100, 115, 130], 100)
	var look = config.get_value("control", "sensitivity", 100)
	sensitivity = clampi(look, 40, 200) if look is int else 100
	invert_y = _flag("control", "invert_y", false)
	fast_walk = _flag("control", "fast_walk", false)
	pause_away = _flag("control", "pause_away", true)


func changed():
	dirty = true
	_save_at = Time.get_ticks_msec() + 400


func flush(game, immediate := false):
	if dirty and (immediate or Time.get_ticks_msec() >= _save_at):
		save_user(game)


func save_user(game):
	dirty = false
	# 未确认的显示模式即使被其他设置触发存档，也不进正式文件。
	var d: Dictionary = game.display.snapshot() if game.display.previous.is_empty() else game.display.previous
	config.set_value("display", "mode", d.mode)
	config.set_value("display", "last_full", d.last_full)
	config.set_value("display", "monitor", d.monitor)
	config.set_value("display", "window", d.size)
	config.set_value("display", "maximized", d.maximized)
	config.set_value("language", "interface", "en" if Lang.en else "zh")
	config.set_value("language", "voice", Lang.audio_mode)
	config.set_value("language", "text_size", text_size)
	config.set_value("picture", "quality", game.quality)
	config.set_value("picture", "sync", game.sync_mode)
	for key in ["cap", "scale", "aa", "shadows", "fog", "ao", "indirect", "economy", "meter", "film_frame", "compact_textures"]:
		config.set_value("picture", key, game.video.get(key))
	for key in ["sensitivity", "invert_y", "fast_walk", "pause_away"]:
		config.set_value("control", key, get(key))
	config.set_value("audio", "music_level", music_level)
	config.set_value("audio", "voice_level", voice_level)
	config.set_value("audio", "volume", game.volume)
	config.set_value("audio", "music", game.music)
	config.set_value("audio", "mute", game.muted)
	var temp := FILE + ".tmp"
	failed = config.save(temp) != OK
	if not failed:
		var verify := ConfigFile.new()
		failed = verify.load(temp) != OK or verify.encode_to_text() != config.encode_to_text()
	if not failed:
		failed = DirAccess.rename_absolute(temp, FILE) != OK
	if failed:
		game.message("设置未能保存")
