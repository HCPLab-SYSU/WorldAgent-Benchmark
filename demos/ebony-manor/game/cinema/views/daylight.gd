extends RefCounted
## 银幕钟只决定太阳高度。供电和风雪仍由案件采样决定，插叙不继承放映进度。
const ScreenClock = preload("res://cinema/episodes/screen_clock.gd")
const Clockwork = preload("res://manor/clockwork.gd")
const THAW := 547200.


static func hour_at(scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> float:
	return fposmod(Clockwork.START + ScreenClock.at(scene, cut, index, seconds), 86400.) / 3600.


static func sample(scene: Dictionary, cut: Dictionary, index: int, seconds: float) -> float:
	var hour := hour_at(scene, cut, index, seconds)
	# 冬日长夜仍有雪地反光。上午随破晓增亮，午后逐渐收至蓝调暮色。
	var sun := smoothstep(4.8, 12.25, hour) * (1. - smoothstep(12.25, 20.45, hour))
	var level := lerpf(.11, .80, sun)
	if cut.get("world_time", scene.get("time", 0.)) >= THAW:
		# 云层散开后短暂回亮，到门前的傍晚仍应比午后暗。
		level += .16 * smoothstep(0., .7, sun)
	return level
