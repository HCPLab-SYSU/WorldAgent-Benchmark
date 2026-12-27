extends RefCounted
## 断句跟随正在播放的母带，语言切换和倒带只根据当前帧计算。
const Lang = preload("res://locale/language.gd")
const LINES := {
	"01_051": [
		["马丁，给爸爸换壶热的……", "Martin, would you take Father some fresh tea…", 0, 0],
		["算了。", " Never mind.", 107, 115]
	],
	"08_009": [
		["你骗人！", "Liar!", 0, 0],
		["那条", " That", 26, 23],
		["蓝鲸", " blue whale", 31, 40],
		["才巴掌大，", " was the size of my palm,", 47, 55],
		["尾巴还缺了一块，", " with a notch in its tail.", 82, 107],
		["哪儿写得下？", " It wouldn't fit!", 124, 156]
	],
}


static func read(cut: Dictionary, seconds: float) -> String:
	var text := Lang.line(cut.id, cut.text)
	if text.is_empty():
		return text
	var pos := floori(seconds * 30. + .00001) - int(cut.start) - int(cut.lead)
	if cut.id not in LINES:
		return text if int(cut.lead) <= 8 or pos >= -2 else ""
	var result := ""
	for item in LINES[cut.id]:
		if pos >= item[3 if Lang.english_voice() else 2]:
			result += item[1 if Lang.en else 0]
	return result
