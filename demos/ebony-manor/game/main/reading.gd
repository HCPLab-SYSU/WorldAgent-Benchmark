extends RefCounted
## 续看与书签只保存回放位置和镜头。舞台装好陈设后才能校验镜头。
const Transport = preload("res://main/transport.gd")
const FILE := "user://reading.bin"
const TEMP := FILE + ".tmp"
const BACKUP := FILE + ".bak"
const VERSION := 1
const LIMIT := 12
const MAX_BYTES := 65536
const DIGEST_BYTES := 32

var latest: Dictionary = {}
var marks: Array = []
var _rig
var _duration: float
var _source: String


func load_user(rig, recording) -> void:
	_rig = rig
	_duration = recording.duration
	var story = JSON.parse_string(FileAccess.get_file_as_string(recording.SOURCE))
	_source = story.source
	latest = {}
	marks = []
	# 仅在正式档丢失或不完整时尝试备份。完整档的版本和原案标识仍有优先权。
	var body := _checked_body(FILE)
	if body.is_empty():
		body = _checked_body(BACKUP)
	if body.is_empty():
		return
	# 只解码值类型，不反序列化对象。
	var data = bytes_to_var(body)
	if not data is Dictionary or not data.get("version") is int or data.version != VERSION:
		return
	if not data.get("source") is String or data.source != _source:
		return
	if _valid(data.get("latest")):
		latest = data.latest
	if data.get("marks") is Array and data.marks.size() <= LIMIT:
		for point in data.marks:
			if _valid(point):
				marks.append(point)


func _valid(point) -> bool:
	if not point is Dictionary or point.is_typed() or point.size() != 6:
		return false
	if not point.get("time") is float or not (point.time >= 0. and point.time <= _duration):
		return false
	if not point.get("speed") is int or point.speed < 0 or point.speed >= Transport.SPEEDS.size():
		return false
	if not point.get("direction") is int or point.direction not in [-1, 1]:
		return false
	if not point.get("running") is bool or not point.get("roaming") is bool:
		return false
	if not point.get("rig") is Dictionary or not _rig or not _rig.valid_snapshot(point.rig):
		return false
	return not point.roaming or point.rig.mode == "fly"


func save_latest(point: Dictionary) -> bool:
	return _valid(point) and _commit(point.duplicate(true), marks)


func add(point: Dictionary) -> bool:
	if marks.size() >= LIMIT or not _valid(point):
		return false
	var next := marks.duplicate()
	next.push_front(point.duplicate(true))
	return _commit(latest, next)


func remove(index: int) -> bool:
	if index < 0 or index >= marks.size():
		return false
	var next := marks.duplicate()
	next.remove_at(index)
	return _commit(latest, next)


static func _digest(body: PackedByteArray) -> PackedByteArray:
	var context := HashingContext.new()
	context.start(HashingContext.HASH_SHA256)
	context.update(body)
	return context.finish()


static func _read(path: String) -> PackedByteArray:
	var file := FileAccess.open(path, FileAccess.READ)
	if not file:
		return PackedByteArray()
	var length := file.get_length()
	return file.get_buffer(length) if length <= MAX_BYTES else PackedByteArray()


static func _checked_body(path: String) -> PackedByteArray:
	var bytes := _read(path)
	if bytes.size() <= DIGEST_BYTES:
		return PackedByteArray()
	var body := bytes.slice(DIGEST_BYTES)
	return body if bytes.slice(0, DIGEST_BYTES) == _digest(body) else PackedByteArray()


func _commit(current: Dictionary, entries: Array) -> bool:
	var body := var_to_bytes({
		"version": VERSION, "source": _source, "latest": current, "marks": entries
	})
	var bytes := _digest(body) + body
	if bytes.size() > MAX_BYTES:
		return false
	var file := FileAccess.open(TEMP, FileAccess.WRITE)
	if not file:
		return false
	var written := file.store_buffer(bytes)
	file.close()
	if not written or _read(TEMP) != bytes or not _replace():
		DirAccess.remove_absolute(TEMP)
		return false
	latest = current
	marks = entries
	return true


static func _replace() -> bool:
	# 从备份恢复后的首次保存不能用损坏的正式档覆盖备份，换入新档成功后再清理。
	var move_primary := FileAccess.file_exists(FILE) and (
		not FileAccess.file_exists(BACKUP) or not _checked_body(FILE).is_empty()
	)
	if move_primary and DirAccess.rename_absolute(FILE, BACKUP) != OK:
		return false
	if DirAccess.rename_absolute(TEMP, FILE) != OK:
		if move_primary:
			DirAccess.rename_absolute(BACKUP, FILE)
		return false
	if FileAccess.file_exists(BACKUP):
		DirAccess.remove_absolute(BACKUP)
	return true
