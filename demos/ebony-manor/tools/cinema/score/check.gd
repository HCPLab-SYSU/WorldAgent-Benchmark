extends SceneTree
## 在 Dummy 驱动上越过每个文件的结尾，核实整曲回绕、短声停止。
const LOOPS = ["snow", "doubt", "hearth", "blackout", "danger", "truth"]
const ONCE = ["cut", "shiver", "recall", "needle", "glass", "knock", "thud"]


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	if AudioServer.get_driver_name() != "Dummy":
		push_error("请使用 --audio-driver Dummy")
		quit(1)
		return
	var players := {}
	for id in LOOPS + ONCE:
		var path := "res://cinema/music/%s.ogg" % id
		var clip := AudioStreamOggVorbis.load_from_buffer(FileAccess.get_file_as_bytes(path))
		if not clip or clip.get_length() < 1.0:
			push_error("无法解码 " + path)
			quit(1)
			return
		clip.loop = id in LOOPS
		var p := AudioStreamPlayer.new()
		root.add_child(p)
		p.stream = clip
		p.volume_db = -30
		players[id] = p
	for p in players.values():
		p.play(p.stream.get_length() - .22)
	await create_timer(.88).timeout
	var failed := false
	for id in players:
		var p: AudioStreamPlayer = players[id]
		var pos := p.get_playback_position()
		if (id in LOOPS and (not p.playing or pos < .1 or pos > 2.0)) or (id in ONCE and p.playing):
			push_error("片尾状态不符 %s %s %.3f" % [id, p.playing, pos])
			failed = true
		print("%-10s %.2fs -> %s, %.3fs" % [id, p.stream.get_length(), p.playing, pos])
		p.stop()
		p.queue_free()
	# 停止循环流后，等 Dummy 混音线程归还最后一块 Ogg 播放缓冲再退出。
	await create_timer(.26).timeout
	quit(1 if failed else 0)
