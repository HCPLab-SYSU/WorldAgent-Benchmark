extends RefCounted
## Hints use only information already in the detective's projection.
const CHAPTERS = ["", "第一章　墨迹", "第二章　一人两处", "第三章　九点钟声", "第四章　最后的陈述"]
const SOURCES = {"offline": "本地事件规则", "online": "联网事件规则",
	"fallback": "离线回退", "local": "本地执行"}
const ROOMS = {
	"H": "大厅里可以向众人陈述案情。通往各处的门也都开在这里。",
	"S": "主人遇害的房间。桌上那块墨垫似乎压住了一角纸。",
	"B": "管家每晚八点半交班。想单独找他谈话，得留出往返时间。",
	"M": "商人约你九点见面。门槛边有一只可以挂灯的黄铜钩。",
	"R": "这里有发电机和备用燃料。九点，炉工会把废纸送进炉子。",
	"G": "雪压住了车道。门闩在靠庄园的这一侧。",
	"K": "壁炉里还有余温。传菜窗边能找到送餐的记录。",
	"D": "钢琴旁也能听到从庄园别处传来的声音。",
	"Y": "院子还没人扫过。雪地上可能留着来客的脚印。",
	"W": "备用油和领用记录都保存在柴房里。",
	"C": "铃线横穿整面墙。每一根都通向不同的房间。",
	"I": "这里存放着处方簿，可以和证人的说法相互印证。",
	"A": "洗过的衣服还晾在架上。走近些，看看针脚。",
	"T": "手稿堆在书桌上。看看作家最近在写些什么。"
}
const PEOPLE = ["butler", "doctor", "merchant", "writer", "cook", "pianist",
	"gardener", "hunter", "old_lady", "nurse", "maid"]


static func has(frame: Dictionary, id: String) -> bool:
	for entry in frame.get("evidence", []):
		if entry.id == id:
			return true
	return false


static func wish(frame: Dictionary) -> String:
	var t := int(frame.get("time", 0))
	if frame.get("ending"):
		return "结案后可以从足迹中另开分支。"
	if frame.get("busy", {}).get("doctor") == "verify":
		return "医生正在核验签章，离开大厅会中断核验。"
	if frame.get("storm_clear", false):
		return "暴雪已停，尽快回大厅陈述案情。"
	if t >= 180:
		if frame.get("can_transfer", false):
			return "见证已完成，回大厅陈述时可封存移交。"
		if frame.get("room") == "H":
			for a in frame.get("actions", []):
				if a.id == "collect":
					return "管家带回了原账，可以当面接收。"
		return "核对证词，回大厅正式指认。"
	if t >= 150:
		return "管家已交班。九点，商人在房间里等你。"
	if not frame.get("lights", true) and not has(frame, "E1"):
		return "书房的灯灭了，可以到机房检查供电。"
	match frame.get("assignment", ""):
		"guard":
			return "已托管家保护商人，留意机房焚纸的时刻。"
		"ledger":
			return "已托管家取账，别忘了和商人的约定。"
	if not has(frame, "E1") and not has(frame, "PT"):
		return "调查书房现场，或向医生了解案情。"
	if not has(frame, "E2") and not has(frame, "PA"):
		return "核对账页上的批注和管家的说法。"
	if not (has(frame, "E3") or has(frame, "E4") or has(frame, "TN") or has(frame, "TP")):
		return "还有谁能说明主人发病的时间？"
	return "复核材料，安排九点的行动。"


static func warnings(d, end: int, target: String = "", code: String = "") -> PackedStringArray:
	var f: Dictionary = d.frame
	var now := int(f.time)
	var stop := now + int(f.fuel)
	var messages := PackedStringArray()
	if f.busy.get("doctor") == "verify" and code.begins_with("move:"):
		messages.append("医生正在核验签章。此刻离开大厅会中断核验。")
	if f.lights and int(f.fuel) > 0 and stop <= end:
		messages.append("%s  预计主灯燃料耗尽。" % d.format_time(stop))
	if now < 150 and end >= 150:
		messages.append("20:30  管家交班，谈话和委托可能被打断。")
	if now < 180 and end >= 180:
		messages.append("21:00  商人约见，机房焚纸。")
		if target == "M" and f.room != "M":
			messages.append("抵达商人房时已到约定时刻，可能来不及赴约。")
		if f.room == "M" and target in ["M", ""] and (not f.lights or stop <= 180) and f.lamp != "M":
			messages.append("门口昏暗，独自守候可能会有生命危险。")
	elif now < 180 and (target == "M" or f.room == "M") and code != "hang_lamp" and f.lamp != "M":
		messages.append("若九点门口没有照明，独自守候会有危险。")
	if end >= 360:
		messages.append("24:00  调查终止，尚未完成的行动会中断。")
	return messages


static func show_alerts(u, parent: Control, rows: PackedStringArray) -> Label:
	var label = u.label(parent, "\n".join(rows), 18, u.RED)
	label.add_theme_constant_override("line_spacing", 5)
	label.visible = not rows.is_empty()
	return label


static func portrait(d, parent: Control, who: String, box: Vector2) -> TextureRect:
	var view: TextureRect = d.ui.texture(parent, d.portrait(who), box)
	view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return view


static func center(label: Label) -> Label:
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return label


static func status(d) -> String:
	var f: Dictionary = d.frame
	var items := PackedStringArray()
	if f.lights:
		items.append("主灯余量 %d 分钟" % int(f.fuel))
	else:
		items.append("主灯已熄")
	var lantern := {"held": "检修灯随身", "hall": "检修灯在大厅",
		"M": "检修灯已挂在商人房", "G": "检修灯已挂在大门"}
	if lantern.has(f.lamp):
		items.append(lantern[f.lamp])
	if int(f.time) < 180 and f.assignment == "guard":
		items.append("已托管家守门")
	elif int(f.time) < 180 and f.assignment == "ledger":
		items.append("已托管家取账")
	elif f.sealed:
		items.append("大门已闩")
	elif f.storm_clear:
		items.append("风雪已停")
	return "    ·    ".join(items)
