extends RefCounted
## 一个放映位置共用两套对白。原案记录、角色键和时间永远保持原值。
const DIRECTORY := "res://locale/en/"
static var en := true
static var audio_mode := 0
static var _labels := {}
static var _lines := {}
static var _envelopes := {}


static func window_title(detective := false) -> String:
	if detective:
		return "Ebony Manor · The Ninth Bell" if en else "乌木庄园 · 九点钟声"
	return "Ebony Manor · Echoes in the Snow" if en else ProjectSettings.get_setting("application/config/name")


static func _read(name: String) -> Dictionary:
	var file := DIRECTORY + name + ".json"
	var data = JSON.parse_string(FileAccess.get_file_as_string(file))
	if data is Dictionary:
		return data
	push_error("语言资源不可读 " + file)
	return {}


static func prepare() -> void:
	if _labels.is_empty():
		for file in DirAccess.get_files_at(DIRECTORY):
			if file.ends_with(".json") and file != "mouth.json":
				_labels.merge(_read(file.get_basename()))
		for i in range(1, 9):
			_lines.merge(_read("lines/%02d" % i))


static func text(original: String) -> String:
	if not en or original.is_empty():
		return original
	prepare()
	return _labels.get(original, original)


static func line(id: String, original: String) -> String:
	if not en or id.is_empty():
		return original
	prepare()
	return _lines.get(id, original)


static func english_voice() -> bool:
	return en if audio_mode == 0 else audio_mode == 2


static func mouth(cut: Dictionary) -> String:
	if not english_voice() or cut.voice.is_empty():
		return cut.mouth
	if _envelopes.is_empty():
		_envelopes = _read("mouth")
	return _envelopes.get(cut.voice, cut.mouth)


static func voice(cut: Dictionary) -> String:
	return ("en/" if english_voice() and not cut.voice.is_empty() else "") + cut.voice
