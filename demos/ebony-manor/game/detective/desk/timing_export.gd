extends RefCounted
## Only aggregate chapter counters are eligible for export. Never serialize a game frame.

static func elapsed(milliseconds: int) -> String:
	var seconds = int(milliseconds / 1000)
	return "%02d : %02d : %02d" % [int(seconds / 3600), int(seconds / 60) % 60, seconds % 60]

static func encode(summary: Dictionary) -> String:
	if summary.get("format") != "manor.playtime/1" or not summary.get("chapters") is Array:
		return ""
	var rows = []
	var total = 0
	for src in summary.chapters:
		if not src is Dictionary or rows.size() >= 8:
			return ""
		var row = {"chapter": rows.size() + 1, "total_ms": 0}
		for field in ["scene", "reading", "puzzle", "exploration"]:
			if not (src.get(field) is int or src.get(field) is float) or src[field] < 0:
				return ""
			row[field] = int(src[field])
			row.total_ms += row[field]
		total += row.total_ms
		rows.append(row)
	if rows.size() != 8:
		return ""
	return JSON.stringify({
		"format": "manor.playtime/1", "unit": "ms", "total_ms": total, "chapters": rows
	}, "\t")

static func _write(d, path: String, document: String) -> void:
	if path.get_extension().to_lower() != "json":
		d.toast("请选择扩展名为 .json 的文件名。")
		return
	var target = FileAccess.open(path, FileAccess.WRITE)
	if target == null:
		d.toast("无法在所选位置创建文件。")
		return
	var ok = target.store_string(document)
	target.flush()
	ok = ok and target.get_error() == OK
	target.close()
	d.toast("已导出游玩时间。" if ok else "写入未完成，请检查剩余磁盘空间。")

static func _save_as(d, root: Control, data: Dictionary) -> void:
	if not is_instance_valid(root) or d.review or d.page != "pause":
		return
	var summary = data.get("timing_summary")
	var encoded := encode(summary) if summary is Dictionary else ""
	if not encoded:
		d.toast("本案没有可导出的计时记录。")
		return
	d.frame["timing_summary"] = summary
	var dialog = FileDialog.new()
	dialog.title = "导出本案游玩时间"
	dialog.access = FileDialog.ACCESS_FILESYSTEM
	dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	dialog.filters = PackedStringArray(["*.json ; 游玩时间"])
	dialog.use_native_dialog = true
	root.add_child(dialog)
	dialog.current_dir = OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS)
	dialog.current_file = "乌木庄园-游玩时间-" + Time.get_date_string_from_system() + ".json"
	dialog.file_selected.connect(func(path):
		_write(d, path, encoded)
		dialog.queue_free()
	)
	dialog.canceled.connect(dialog.queue_free)
	dialog.popup_centered_ratio(0.7)

static func begin(d, root: Control) -> void:
	if d.busy or d.review or not d.frame.get("timing_enabled"):
		return
	d.request("summary", {"run_id": d.frame.run_id}, func(data): _save_as(d, root, data))

static func forget(d) -> void:
	if d.busy or d.review or not d.frame.get("timing_enabled"):
		return
	d.request("forget", {"run_id": d.frame.run_id}, func(data):
		d.arg.erase("alert")
		d.frame.merge(data, true)
		d.redraw()
		d.toast("已停止计时并清除本案的时间统计。案卷和阅读位置已保留。")
	)
