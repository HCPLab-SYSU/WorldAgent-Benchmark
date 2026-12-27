extends RefCounted
const Lang = preload("res://locale/language.gd")
## 仅索引公开记录。相同时刻共用跳转入口，各条纪事仍依次保留自己的地点。
const EVENTS = {
	"gen_burn": ["发电机消耗了一份燃料", "generator"],
	"lights_off": ["庄园停电", "hall"],
	"merchant_retire": ["商人决定回房", "dining"],
	"merchant_retire_go": ["商人抵达卧房", "merchant"],
	"merchant_retired": ["商人在卧房安顿下来", "merchant"],
	"hunt_on": ["追逐开始", "hall"],
	"writer_attack": ["作家袭击侦探", "hall"],
	"writer_hunt": ["作家抵达商人房", "merchant"],
	"merchant_death_unseen": ["商人身亡", "merchant"],
	"writer_covering": ["作家返回大厅", "hall"],
	"writer_covering_arrived": ["作家停在大厅", "hall"],
	"storm_off": ["风雪停歇", "estates"],
	"writer_flee_on_storm": ["作家准备出逃", "hall"],
	"writer_flee": ["作家抵达大门", "gate"],
	"killer_escaped": ["凶手逃脱", "gate"],
	"outcome_killer_escaped": ["本次记录结束", "gate"]
}
## 只列纪事中明示的人物，不因同处一室而把旁人列入。
const PEOPLE = {
	"merchant_retire": ["merchant"],
	"merchant_retire_go": ["merchant"],
	"merchant_retired": ["merchant"],
	"writer_attack": ["writer", "detective"],
	"writer_hunt": ["writer"],
	"merchant_death_unseen": ["merchant"],
	"writer_covering": ["writer"],
	"writer_covering_arrived": ["writer"],
	"writer_flee_on_storm": ["writer"],
	"writer_flee": ["writer"]
}
var pages: Array = []
var serial: PackedFloat64Array = []
var duration: float


func _init(recording):
	duration = recording.duration
	var opening := "书房里，庄园主人已经身亡"
	pages.append({
		"time": 0., "note": opening, "room": "study", "rows": [], "label": "序幕",
		"facts": [{"note": opening, "room": "study"}], "roles": ["host"]
	})
	for event in recording.events:
		var d = EVENTS[event.id]
		if pages[-1].time != event.time:
			pages.append({
				"time": event.time, "note": "", "room": d[1], "rows": [], "label": "",
				"facts": [], "roles": []
			})
		var page = pages[-1]
		page.facts.append({"note": d[0], "room": d[1]})
		for role in PEOPLE.get(event.id, []):
			if role not in page.roles:
				page.roles.append(role)
		page.rows.append(d[0])
		page.room = d[1]
		page.note = "  ·  ".join(page.rows)
		page.label = d[0]
	for page in pages:
		serial.append(page.time)


## 前后各留二十分钟。两则相近时截到间隔中点，避免跨过另一则纪事。
func around(index: int) -> Vector2:
	var t := serial[index]
	var earlier := serial[maxi(0, index - 1)]
	var later := serial[mini(index + 1, serial.size() - 1)]
	return Vector2(maxf(t - 1200., (earlier + t) * .5), minf(t + 1200., (later + t) * .5))


static func stamp(t: float) -> String:
	var mins := floori(t / 60.)
	return "%02d:%02d" % [floori(mins / 60.), mins % 60]


static func short_time(t: float) -> String:
	return Lang.text("%d 小时") % floori(t / 3600.) if int(t) % 3600 == 0 else stamp(t)


func current(time: float) -> int:
	return maxi(0, serial.bsearch(time, false) - 1)


func neighbor(time: float, signum: int) -> int:
	if signum > 0:
		return mini(pages.size() - 1, serial.bsearch(time + .001, false))
	return maxi(0, serial.bsearch(time - .001) - 1)
