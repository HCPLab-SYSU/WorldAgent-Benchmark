extends SceneTree
## 通过 run.ps1 在同一隔离目录依次冷启动，覆盖改名中断、损坏恢复和再次保存。
const Reading = preload("res://main/reading.gd")
const Operator = preload("res://camera/lens.gd")
const Trails = preload("res://world/trails.gd")
var recording = preload("res://world/timeline.gd").new()
var book := Reading.new()
var rig
var failed := false


func _initialize():
	call_deferred("_run")


func _check(ok: bool, label: String):
	if not ok:
		failed = true
		push_error(label)


func _point(t: float) -> Dictionary:
	var frame: Dictionary = recording.at(t)
	rig.follow("writer", frame, true)
	rig.switch_eyes(frame)
	return {
		"time": t, "speed": 2, "direction": -1, "rig": rig.remember(),
		"running": true, "roaming": false
	}


func _run():
	var work := OS.get_environment("APPDATA").replace("\\", "/")
	if not work.get_file().begins_with("EbonyObservation-") or not OS.get_user_data_dir().begins_with(work + "/"):
		push_error("请用 checks/observation_save/run.ps1 隔离存档目录")
		quit(1)
		return
	var stage = Operator.Level.new()
	root.add_child(stage)
	stage.add_child(stage.lights)
	stage.lights.install(Sky.new())
	stage.add_child(stage.weather)
	stage.add_child(stage.salon)
	rig = Operator.new(root, stage)
	var early := _point(44123.75)
	var late := _point(recording.duration)
	var frame: Dictionary = recording.at(early.time).duplicate(true)
	book.load_user(rig, recording)
	var phase := OS.get_cmdline_user_args()[0]
	match phase:
		"prepare":
			_check(book.add(early) and book.save_latest(early), "建立旧档")
			var old := FileAccess.get_file_as_bytes(Reading.FILE)
			_check(book.add(late) and book.save_latest(late), "建立新档")
			_check(DirAccess.rename_absolute(Reading.FILE, Reading.TEMP) == OK, "新档尚未更名")
			_write(Reading.BACKUP, old)
		"interrupted":
			_check(book.latest == early and book.marks == [early], "临时文件不能抢先成为正式档")
			_check(DirAccess.rename_absolute(Reading.TEMP, Reading.FILE) == OK, "完成新档更名")
		"committed":
			_check(book.latest == late and book.marks == [late, early], "正式档优先于遗留备份")
			_mixed(early, late)
		"reload":
			_check(book.latest == early and book.marks == [late, early], "修复后再次启动保留两个有效镜头")
			_check(not FileAccess.file_exists(Reading.BACKUP) and not FileAccess.file_exists(Reading.TEMP), "清理旧文件")
			if book.marks.size() == 2:
				_rewind(frame)
			_check(DirAccess.rename_absolute(Reading.FILE, Reading.BACKUP) == OK, "建立完好备份")
			_write(Reading.FILE, PackedByteArray([1, 2, 3]))
		"recover":
			_recover(early, late)
		"verify":
			_check(book.latest == late and book.marks == [late, early], "从备份恢复后再次保存丢失书签")
			_check(not FileAccess.file_exists(Reading.BACKUP), "成功换入新档后遗留备份")
		_:
			_check(false, "未知阶段")
	_check(recording.at(early.time) == frame, "读写观察档改变了原案采样")
	if not failed:
		print("Observation save OK ", phase)
	quit(int(failed))


func _write(path: String, bytes: PackedByteArray):
	var file := FileAccess.open(path, FileAccess.WRITE)
	_check(file != null and file.store_buffer(bytes), "无法写入测试档 " + path)
	if file:
		file.close()


func _encoded(data: Dictionary) -> PackedByteArray:
	var body := var_to_bytes(data)
	return Reading._digest(body) + body


func _mixed(early: Dictionary, late: Dictionary):
	var bytes := FileAccess.get_file_as_bytes(Reading.FILE)
	var data: Dictionary = bytes_to_var(bytes.slice(Reading.DIGEST_BYTES))
	# 正式档完整但属于其他案件或版本，不能借旧备份绕过归属检查。
	for patch in [{"source": "other"}, {"version": Reading.VERSION + 1}]:
		_write(Reading.FILE, _encoded(data.merged(patch, true)))
		book.load_user(rig, recording)
		_check(book.latest.is_empty() and book.marks.is_empty(), "错误载入旧备份 " + str(patch))
	# 文件完整但部分字段已不适用于本版。旧备份仍在，不能用它替换全部有效书签。
	var bad := early.duplicate(true)
	bad.rig.subject = "missing"
	data.latest = bad
	data.marks = [bad, late, early.merged({"time": recording.duration + 1.}, true), early]
	_write(Reading.FILE, _encoded(data))
	book.load_user(rig, recording)
	_check(book.latest.is_empty() and book.marks == [late, early], "跳过失效镜头，保持有效书签顺序")
	_check(book.save_latest(early), "存在遗留备份时仍能重新保存")
	var clean: Dictionary = bytes_to_var(FileAccess.get_file_as_bytes(Reading.FILE).slice(Reading.DIGEST_BYTES))
	_check(clean.marks == [late, early] and clean.latest == early, "失效条目仍在磁盘中")


func _recover(early: Dictionary, late: Dictionary):
	_check(book.latest == early and book.marks == [late, early], "截断的正式档遮住了完好备份")
	var old := FileAccess.get_file_as_bytes(Reading.BACKUP)
	var data: Dictionary = bytes_to_var(old.slice(Reading.DIGEST_BYTES))
	var broken := old.duplicate()
	broken[-1] ^= 1
	for invalid in [broken, _encoded(data.merged({"source": "other"}, true)),
			_encoded(data.merged({"version": Reading.VERSION + 1}, true))]:
		_write(Reading.BACKUP, invalid)
		book.load_user(rig, recording)
		_check(book.latest.is_empty() and book.marks.is_empty(), "误用损坏或不兼容的备份")
	_write(Reading.BACKUP, old)
	var oversized := PackedByteArray()
	oversized.resize(Reading.MAX_BYTES + 1)
	for invalid in [oversized, broken]:
		_write(Reading.FILE, invalid)
		book.load_user(rig, recording)
		_check(book.latest == early and book.marks == [late, early], "损坏的正式档未回退到有效备份")
	# 模拟校验后临时文件丢失，正式档不能在换入失败时毁掉唯一可用的备份。
	_check(not Reading._replace(), "临时文件丢失仍报告成功")
	_check(FileAccess.get_file_as_bytes(Reading.BACKUP) == old, "换入失败后备份已丢失")
	_write(Reading.FILE, broken)
	book.load_user(rig, recording)
	_check(book.save_latest(late), "恢复后无法更新续看")


func _rewind(frame: Dictionary):
	var bytes := FileAccess.get_file_as_bytes(Reading.FILE)
	for point in book.marks:
		_check(rig.restore(point.rig), "恢复跟随镜头")
		var view := Trails.read(recording, rig.subject, point.time)
		_check(view.time == point.time, "行踪时间偏离书签")
		if point.time == recording.duration:
			_check(view.status == "out" and not rig.eyes, "离场时应停止使用随身视角")
		else:
			var pose: Dictionary = frame.poses.writer
			_check(rig.eyes and view.point == Vector2(pose.x, pose.z), "回到在途时刻应恢复人物和随身视角")
			_check(view.segments.size() == 1 and not view.segments[0].complete
				and view.segments[0].end == frame.time and view.segments[0].path[-1] == view.point,
				"从终局返回后行踪含有未来路段")
	_check(bytes == FileAccess.get_file_as_bytes(Reading.FILE), "查行踪改写了观察档")
