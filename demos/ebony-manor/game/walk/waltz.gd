extends RefCounted
## 只记这一次会客室试演。陈设可按任意次序看，人物分别保留谈话断点。
const REPRISE = {
	"chess": "白马往前两步，再朝旁边一跳。倒也合拍。",
	"clock": "滴答，滴答。试着在两声之间，轻轻补上第三拍。",
	"desk": "绿罩下只亮着这么一小块。刚好够写一行谱。",
	"case": "搭扣要是也跟着唱起来，我这只箱子就有伴了。",
	"fire": "等了两拍，炉火偏不响。再等一拍呢？"
}
# 首轮收束句 → 建议去处、尚未去过时的接话、看过之后的接话。
const CALLBACKS = {
	"second": ["chess", "先去棋桌边走几步吧。我想听听您怎么转弯。", "您在棋桌边一停，那匹马倒像接着跳了下去。"],
	"author": ["desk", "署名就写在谱角上。借那盏绿灯，您看得清吗？", "灯底下看得清吧？我把您的名字写得比休止符还小。"],
	"case_answer": ["case", "那边还有一只箱子。两只一起，低音就够了吧？", "那只箱子归左手。您的这只，走到哪儿就弹到哪儿。"],
	"ritual": ["fire", "柠檬只管好看。要暖手，还得请您往壁炉边去。", "您在炉边烤暖了手，这片小太阳就只管好看了。"],
	"later": ["desk", "您看那盏绿灯，照在桌上像不像半片柠檬？", "灯光那半片留给您。杯子里这半片，我替下一位收着。"],
	"game": ["chess", "您也可以去瞧一眼。看多久都行，只许想一步。", "看中哪一步了？先别说。说出来我就忍不住要走了。"]
}
const CODA = {
	"ember": ["听，木柴又抢了一拍。回头得给它单写一行谱。", "让炉火收尾可好？我总算不用拿茶匙敲杯子了。"],
	"pause": ["嘘。这一拍空着，给您歇歇手。", "多谢您替我讨来这一拍。要是能再慢一点就好了。"]
}

var seen := {}
var endings := {}
var paused := {}
var coda := ""


func remember(id: String, line: String, finished: bool):
	paused.erase(id)
	if not finished:
		paused[id] = line
		return
	if line in CODA:
		coda = line
	elif line in CALLBACKS:
		endings[id] = line
	elif id in REPRISE:
		seen[id] = true


func opening(id: String) -> String:
	if id in paused:
		return paused[id]
	if id not in endings:
		return id
	return "reprise"


func ready() -> bool:
	return not coda and endings.size() == 2 and seen.size() == REPRISE.size()


func greeting(id: String) -> String:
	if coda:
		return CODA[coda][0 if id == "pianist" else 1]
	var cue = CALLBACKS[endings[id]]
	return cue[2 if cue[0] in seen else 1]


func suggestion() -> String:
	if coda:
		return ""
	if not paused.is_empty():
		return paused.keys().back()
	for line in endings.values():
		var cue = CALLBACKS[line][0]
		if cue not in seen:
			return cue
	for id in ["pianist", "butler"]:
		if id not in endings:
			return id
	for id in ["chess", "desk", "case", "clock", "fire"]:
		if id not in seen:
			return id
	return "pianist"
