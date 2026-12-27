extends RefCounted
## 诵读时尽可能在句读处分行。长段也保留全部文字，禁止截去脚注和指认。
const STOP := "。！？；，：、…—”’》）】,.!?);:"
const OPEN := "“‘《（【("
const PUNCT := "；，：、,"
const END := "。！？”’.?!"
const NUMERALS := "一二三四五六七八九十百千零两半几〇0123456789"
const UNITS := "分秒刻点时下个只步次号张里位人遍页枚把块句件元角道支声"


static func width(face: Font, fs: int, text: String) -> float:
	return face.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1., fs).x


static func _prefix(face: Font, fs: int, text: String, limit: float) -> int:
	var start := 1
	var end := text.length()
	while start < end:
		var mid := ceili(.5 * (start + end))
		if width(face, fs, text.left(mid)) > limit:
			end = mid - 1
		else:
			start = mid
	return start


static func _cut(face: Font, fs: int, text: String, limit: float) -> int:
	var total := width(face, fs, text)
	if total <= limit or text.length() < 2:
		return text.length()
	var n := _prefix(face, fs, text, limit)
	var target := total / ceilf(total / limit)
	var best := n
	var penalty := INF
	var i := n
	while i > 0:
		var length := width(face, fs, text.left(i))
		var loss := absf(length - target)
		# Do not push an extra line onto the screen for an optional comma.
		if total - length > (ceilf(total / limit) - 1.) * limit + .1:
			loss += 3. * fs
		var before := text[i - 1]
		var after := text[i]
		if OPEN.contains(before) or STOP.contains(after):
			loss += 9. * fs
		if NUMERALS.contains(before) and (NUMERALS.contains(after) or UNITS.contains(after)):
			loss += 5. * fs
		if END.contains(before):
			loss -= 6.5 * fs
		elif PUNCT.contains(before) or before == " ":
			loss -= 4. * fs
		if loss < penalty:
			penalty = loss
			best = i
		if length < target - 6. * fs:
			break
		i -= 1
	return best


static func wrap(face: Font, fs: int, text: String, limit: float) -> PackedStringArray:
	var lines := PackedStringArray()
	for paragraph in text.replace("\r", "").split("\n", false):
		var rest: String = paragraph.strip_edges()
		while not rest.is_empty():
			var take := _cut(face, fs, rest, limit)
			lines.append(rest.left(take).strip_edges())
			rest = rest.substr(take).strip_edges()
	return lines


static func fit(face: Font, fs: int, text: String, limit: float) -> String:
	if width(face, fs, text) <= limit:
		return text
	return text.left(_prefix(face, fs, text, limit - width(face, fs, "…"))) + "…"
