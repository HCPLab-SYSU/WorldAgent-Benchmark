extends RefCounted
## 大厅与会客室共用同款钟。案件时间从零累计，表盘沿用会客室的 7 点 36 分起算。
const START := 7. * 3600. + 36. * 60.
# 原始表针网格在静止状态下相对十二点的夹角。
const HOUR_REST := .824
const MINUTE_REST := 2.397
var _hour: Node3D
var _minute: Node3D
var _last := -INF


func _init(model: Node3D):
	_hour = model.find_child("*HourHand*", true, false)
	_minute = model.find_child("*MinuteHand*", true, false)
	set_elapsed(0.)


func set_elapsed(seconds: float):
	if _last == seconds:
		return
	_last = seconds
	var wall_time := START + seconds
	_hour.rotation.z = -HOUR_REST - fposmod(wall_time, 43200.) * TAU / 43200.
	_minute.rotation.z = -MINUTE_REST - fposmod(wall_time, 3600.) * TAU / 3600.
