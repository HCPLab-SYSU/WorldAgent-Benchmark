extends RefCounted
## Optional local readings. Only a visible line and an installed Windows voice
## reach the OS. No fallback to an unspecified voice or remote service.
const CAST := {
	"narrator": [0, 1., .96], "detective": [1, .94, 1.01], "host": [1, .90, .92],
	"butler": [1, .91, .96], "doctor": [0, .97, 1.02], "writer": [1, 1.02, 1.04],
	"merchant": [1, .95, 1.05], "cook": [0, .98, 1.04], "pianist": [0, 1.06, .95],
	"nurse": [0, 1.04, 1.02], "maid": [0, 1.08, 1.01], "gardener": [1, .92, .94],
	"hunter": [1, .89, .98], "old_lady": [0, .94, .89],
}
const RATE := {"urgent": 1.09, "angry": 1.05, "soft": .96, "sad": .92, "guarded": .95}
var _voices: Array[String] = []
var _running := false
var _paused := false
var _elapsed := 0.
var _limit := 0.
var _owned_id := 0
var _checked := false
var rate := 1.


static func local_voice(v: Dictionary) -> bool:
	var id := String(v.get("id", "")).to_lower().replace("/", "\\")
	var name := String(v.get("name", "")).to_lower()
	var lang := String(v.get("language", "")).to_lower().replace("_", "-")
	if not (lang == "zh" or lang.begins_with("zh-") or lang == "cmn" or lang.begins_with("cmn-")):
		return false
	if id.is_empty():
		return false
	for word in ["http:", "https:", "cloud", "online", "remote", "neural", "在线", "云端"]:
		if id.contains(word) or name.contains(word):
			return false
	# SAPI Desktop and Microsoft OneCore language-pack token names.
	var token := id.get_slice("\\", id.get_slice_count("\\") - 1)
	return token.begins_with("tts_ms_zh-") or token.begins_with("mstts_v110_zh")


func available() -> bool:
	if not _checked:
		_checked = true
		if OS.get_name() != "Windows" or DisplayServer.get_name() == "headless" or AudioServer.get_driver_name() == "Dummy":
			return false
		if not ProjectSettings.get_setting("audio/general/text_to_speech", false):
			return false
		if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
			return false
		var secondary: Array[String] = []
		for v in DisplayServer.tts_get_voices():
			if local_voice(v):
				if String(v.language).to_lower().replace("_", "-") in ["zh", "zh-cn", "zh-hans-cn"]:
					_voices.append(String(v.id))
				else:
					secondary.append(String(v.id))
		if _voices.is_empty():
			_voices = secondary
	return not _voices.is_empty()


func read(beat: Dictionary, level: float):
	stop()
	var line := String(beat.get("text", "")).strip_edges()
	if line.is_empty() or level <= .001 or not available():
		return
	var actor: Array = CAST.get(beat.get("speaker", "narrator"), CAST.narrator)
	var mood := String(beat.get("mood", "neutral"))
	var pitch: float = actor[1] + (.04 if mood == "urgent" else (-.04 if mood == "sad" else 0.))
	var speed: float = clampf(rate * actor[2] * RATE.get(mood, 1.), .55, 2.)
	var voice: String = _voices[mini(actor[0], _voices.size() - 1)]
	_owned_id += 1
	_elapsed = 0.
	_limit = 5. + line.length() * .5 / speed
	_running = true
	DisplayServer.tts_speak(line, voice, clampi(roundi(level * 88), 1, 100), pitch, speed, _owned_id, true)


func tick(dt: float) -> bool:
	if _running and not _paused:
		_elapsed += dt
		if _elapsed > _limit:
			stop()
		elif _elapsed > .45 and not DisplayServer.tts_is_speaking():
			_running = false
	return _running


func pause(value: bool):
	if not _running or _paused == value:
		return
	_paused = value
	if value:
		DisplayServer.tts_pause()
	else:
		DisplayServer.tts_resume()


func stop():
	if _running:
		DisplayServer.tts_stop()
		_running = false
	_paused = false


func speaking() -> bool:
	return _running

