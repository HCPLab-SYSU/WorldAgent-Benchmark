extends RefCounted
## 只读剧情存档中的秒数和两个开关。旧版没有剪辑标识，仍按绝对秒数续看。
const FILE := "user://screening-v1.cfg"
const TEMP := FILE + ".tmp"
const BACKUP := FILE + ".bak"
const MAX_BYTES := 4096


static func _read(path: String) -> PackedByteArray:
	var file := FileAccess.open(path, FileAccess.READ)
	if not file or file.get_length() > MAX_BYTES:
		return PackedByteArray()
	return file.get_buffer(file.get_length())


static func _decode(bytes: PackedByteArray, duration: float) -> Dictionary:
	# 只接受 [film] 内的标量，避免半写入的配置触发 ConfigFile 解析错误。
	var film := false
	var fields := {}
	for raw in bytes.get_string_from_ascii().split("\n"):
		var line := raw.get_slice(";", 0).strip_edges()
		if line.begins_with("["):
			film = line == "[film]"
		elif film and line.count("=") == 1:
			fields[line.get_slice("=", 0).strip_edges()] = line.get_slice("=", 1).strip_edges()
	var progress := {}
	for key in ["voice", "captions"]:
		if fields.get(key) in ["true", "false"]:
			progress[key] = fields[key] == "true"
	var value: String = fields.get("position", "")
	# 先拒绝损坏的超长数字和异常指数，避免引擎在转换时溢出。
	if value.length() > 32 or not value.is_valid_float():
		return progress
	if value.containsn("e"):
		var exponent := value.to_lower().get_slice("e", 1)
		if exponent.length() > 4 or absi(exponent.to_int()) > 308:
			return progress
	var stamp := value.to_float()
	if is_finite(stamp) and 0. <= stamp and stamp < duration:
		progress.position = stamp
		# The high-water mark belongs only to the title's read-only atlas. Older
		# profiles without it are migrated from their valid resume position.
		var reached: String = fields.get("chapters", "")
		if reached.length() == 1 and reached.is_valid_int() and reached.to_int() in range(9):
			progress.chapters = reached.to_int()
	return progress


static func load_user(duration: float) -> Dictionary:
	var current := _decode(_read(FILE), duration)
	# 正常的零进度表示已完播，不能用备份里的旧位置复活「继续剧情」。
	if not current.has("position"):
		var backup := _decode(_read(BACKUP), duration)
		if backup.has("position"):
			return backup
	return current


static func store(config: ConfigFile, duration: float) -> bool:
	var bytes := config.encode_to_text().to_utf8_buffer()
	var previous := _read(FILE)
	if previous == bytes:
		return true
	var file := FileAccess.open(TEMP, FileAccess.WRITE)
	if not file:
		return false
	var written := file.store_buffer(bytes)
	file.close()
	if not written or _read(TEMP) != bytes:
		DirAccess.remove_absolute(TEMP)
		return false
	# 写完并核验后再换入。损坏的主档不能覆盖上一次成功的备份。
	var move_primary := _decode(previous, duration).has("position")
	if move_primary and DirAccess.rename_absolute(FILE, BACKUP) != OK:
		DirAccess.remove_absolute(TEMP)
		return false
	if DirAccess.rename_absolute(TEMP, FILE) != OK:
		if move_primary:
			DirAccess.rename_absolute(BACKUP, FILE)
		DirAccess.remove_absolute(TEMP)
		return false
	return true
