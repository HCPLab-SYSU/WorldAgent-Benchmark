extends RefCounted
## A separate three-person rehearsal. Nothing in this object holds a world timeline.
const Lang = preload("res://locale/language.gd")
const Pilot = preload("res://walk/pilot.gd")
const Level = preload("res://manor/estate.gd")
const Waltz = preload("res://walk/waltz.gd")
const PLACES = {
	"pianist": [Vector2(1.461, -.213), 1.866, "钢琴师", Vector2(.437, .469)],
	"butler": [Vector2(-1.011, -1.24), 1.914, "管家", Vector2(-.169, -.169)],
	"chess": [Vector2(-1.772, -.538), .743, "棋局", Vector2(-1.38, .896)],
	"clock": [Vector2(4.838, -2.421), 1.92, "落地钟", Vector2(4.018, -1.62)],
	"desk": [Vector2(3.32, .844), 1.133, "绿罩台灯", Vector2(2.037, 1.723)],
	"case": [Vector2(3.487, -2.723), .75, "行李箱", Vector2(3.43, -1.54)],
	"fire": [Vector2(.016, -3.38), 1.02, "壁炉", Vector2(.641, -2.297)]
}
const DETAILS = {
	"chess": [.508, 31., 37., 31., 1.69, "木棋子被磨得发亮。要是白马先走，这一步该往哪儿跳？"],
	"clock": [2.006, -36., 5., 21.4, 2.374, "风一停，滴答声就清晰起来。一、二。一、二。"],
	"desk": [.956, 23., 22., 36., 2.54, "绿玻璃把光收在桌上。沿着桌边，弯出一道柠檬黄。"],
	"case": [.26, 9., 13., 24., 1.931, "铜搭扣轻轻一响。这声音，倒比我手里这只低了好几度。"],
	"fire": [.776, -14., 8., 35., 2.86, "木柴噼啪一响。真想知道，下一声会落在哪一拍。"]
}
# Speaker, expression, line, optional responses. An empty destination closes the exchange.
const LINES = {
	"pianist": ["pianist", "warm", "您走路的拍子真特别。三步，停一下，再走三步。", [["您一直在数？", "count"], ["是这只箱子太沉了。", "heavy"]]],
	"count": ["detective", "curious", "您一直在数我的脚步？", "rhythm"],
	"rhythm":
	["pianist", "curious", "我在找一支圆舞曲的开头。您刚才替我写了第一小节。", [["那么，第二小节呢？", "second"], ["请把我的名字写小些。", "author"]]],
	"second": ["pianist", "warm", "等您绕过那张棋桌，我就知道了。", ""],
	"author": ["pianist", "warm", "我会在谱角上写，献给一位不肯跳舞的先生。", ""],
	"heavy": ["detective", "normal", "全怪这只箱子。每走三步，我就想把它放下。", "case_answer"],
	"case_answer": ["pianist", "warm", "千万别放。那是我今晚唯一的低音部。", ""],
	"butler": ["butler", "normal", "红茶，还是咖啡？请快些拿主意，先生。托盘可比它看上去沉。", [["红茶，不加糖。", "tea"], ["先歇一会儿吧。", "rest"]]],
	"tea": ["detective", "warm", "红茶，不加糖。要是有柠檬就更好了。", "lemon"],
	"lemon": ["butler", "curious", "这倒巧了。每到下雪的时候，总有人来问我讨柠檬。", [["这是什么讲究？", "ritual"], ["那就留给下一位。", "later"]]],
	"ritual": ["butler", "warm", "夫人曾说过，杯子里浮着一小片太阳，冬天就好过些。", ""],
	"later": ["butler", "warm", "我替您留半片。谁也不必空手而归。", ""],
	"rest": ["detective", "curious", "您可以把它搁在桌上。那盘棋还没下完？", "game"],
	"game": ["butler", "warm", "我和小姐约定，每次路过只能动一子。从去年圣诞节下到现在了。", ""],
	"finale": ["pianist", "curious", "箱子管低音，老钟管拍子。曲子还差最后一拍，您说呢？", [["交给炉火吧。", "ember"], ["留给端茶的人歇一歇。", "pause"]]],
	"ember": ["pianist", "warm", "好。双手离开琴键，等木柴自己噼啪一声。", ""],
	"pause": ["pianist", "warm", "那就空一拍。请他放下托盘，您也放下箱子。", ""]
}
var pilot = Pilot.new()
var waltz = Waltz.new()
var clock := 0.
var duration := 0.
var target := ""
var current := ""
var approach := ""
var advance_time := 0.
var person := ""
var expression := ""
var words := ""
var choices: Array = []
var next := ""
var _settle := -1.
var _before: Array = []
var toast := false


func reset():
	pilot.reset()
	waltz = Waltz.new()
	_before = []
	toast = false
	duration = 0.
	next = ""
	clock = 0.
	current = ""
	target = ""
	approach = ""
	_settle = -1.
	person = ""
	expression = "normal"
	words = ""
	choices = []
	advance_time = 0.


func nearest() -> String:
	var result := ""
	var best := 1.97
	for id in PLACES:
		var d = pilot.point.distance_to(PLACES[id][0])
		if d < best:
			best = d
			result = id
	return result


func cancel():
	approach = ""
	_settle = -1.


func go(v: Vector2):
	if current:
		return
	cancel()
	if v.is_finite():
		pilot.navigate(v)


func visit(id: String):
	if current or id not in PLACES:
		return
	go(PLACES[id][3])
	approach = id


func _show(entry: String):
	current = entry
	advance_time = 0.
	toast = true
	choices = []
	next = ""
	if entry in DETAILS:
		words = Waltz.REPRISE[entry] if entry in waltz.seen else DETAILS[entry][5]
		person = "detective"
		expression = "curious"
	elif entry == "reprise":
		person = target
		expression = "warm"
		words = waltz.greeting(target)
		if target == "pianist" and waltz.ready():
			next = "finale"
	else:
		var line = LINES[entry]
		person = line[0]
		expression = line[1]
		words = line[2]
		if line[3] is String:
			next = line[3]
		else:
			choices = line[3]
	# 台词由玩家翻页。只调整说话和手势的时长，保留用于续谈的原文。
	if Lang.en:
		duration = maxf(2.4, .5 + .34 * Lang.text(words).split(" ", false).size())
	else:
		duration = .354 + .137 * words.length()


func pick(index: int, rig):
	if not current:
		return
	if index == -2:
		close(rig)
		return
	if index < -1 or (index == -1 and not choices.is_empty()):
		return
	if index >= choices.size():
		return
	var dest: String = next if index < 0 else choices[index][1]
	if dest == "":
		close(rig)
	else:
		_show(dest)


func close(rig):
	cancel()
	if current:
		waltz.remember(target, current, next.is_empty() and choices.is_empty())
	current = ""
	person = ""
	target = ""
	words = ""
	choices = []
	next = ""
	toast = false
	if not _before.is_empty():
		rig.anchor = _before[0]
		rig.yaw = _before[1]
		rig.tilt = _before[2]
		rig.span = _before[3]
		rig.radius = 0.
		_before = []


func _conversation(rig):
	var move = smoothstep(0., 4.6, advance_time)
	if target in DETAILS:
		var pos: Vector2 = PLACES[target][0]
		var d = DETAILS[target]
		rig.look(
			Level.WALK_PLANE + Vector3(pos.x, d[0], pos.y), d[1] + move * 2., d[2], d[3], d[4] - .091 * move
		)
	else:
		var lead = person == "detective"
		var p = pilot.point if lead else PLACES[person][0]
		# 反打要同时收进手势和眼神。钢琴师握着手袋，近景保留原有焦距。
		var h := 1.405 if lead else (1.411 if person == "pianist" else 1.421)
		var fov := 25.8 if person == "pianist" else 27.2
		var angle = rad_to_deg(pilot.yaw) if lead else (21. if person == "butler" else -53.)
		var side = 1. if target == "pianist" else -1.
		var angle_offset = side * (48. if lead else -41.)
		var yaw = angle + angle_offset + 2.6 * move
		var cross = Vector3(cos(deg_to_rad(yaw)), 0, -sin(deg_to_rad(yaw)))
		var center = Level.WALK_PLANE + Vector3(p.x, h, p.y) - cross * .162 * signf(angle_offset)
		rig.look(center, yaw, 6.4, fov, 2.275 - .11 * move)


func advance(dt: float, axes: Vector2, fast: bool, rig, cast) -> float:
	clock += dt
	advance_time += dt
	if not axes.is_zero_approx() and not current:
		cancel()
	var distance = pilot.update(dt, axes if not current else Vector2.ZERO, rig.yaw, fast)
	if approach and pilot.route.is_empty():
		# 路径被撤销或无路可走也可能变空。只有站在该对象的交谈点并完成
		# 转身，才交出镜头与手势控制，以免隔着家具进入对白。
		if pilot.point.distance_to(PLACES[approach][3]) > .003:
			cancel()
		elif _settle < 0.:
			pilot.face(PLACES[approach][0])
			_settle = .356
		else:
			_settle = maxf(0., _settle - dt)
			if _settle == 0. and pilot.aligned():
				_before = [rig.anchor, rig.yaw, rig.tilt, rig.span]
				target = approach
				_show(waltz.opening(target))
				cancel()
	if current:
		_conversation(rig)
	else:
		rig.stroll(pilot.point, dt)
	var active = person if current and not target in DETAILS else ""
	cast.nodes.detective.visible = not current in DETAILS
	cast.nodes.butler.visible = current not in ["chess", "fire"]
	cast.walk(
		pilot.point,
		pilot.floor.floor_height(pilot.point),
		pilot.yaw,
		distance,
		dt,
		clock,
		active,
		expression,
		target,
		_speech_gain(),
		advance_time,
		current,
		duration
	)
	return distance


func _speech_gain() -> float:
	if words.is_empty() or advance_time >= duration:
		return 0.
	var envelope = (
		smoothstep(.04, .193, advance_time) * (1. - smoothstep(duration - .274, duration, advance_time))
	)
	var spoken := Lang.text(words)
	var step := (duration - .354) / spoken.length() if Lang.en else .137
	var idx = clampi(floori((advance_time - .128) / step), 0, spoken.length() - 1)
	var emphasis = .922
	for i in range(maxi(0, idx - 1), mini(idx + 2, spoken.length())):
		if spoken[i] in "、，。？！…,.?!":
			emphasis *= .12 + .88 * smoothstep(0., .188, absf(advance_time - (.196 + step * i)))
	return envelope * emphasis
