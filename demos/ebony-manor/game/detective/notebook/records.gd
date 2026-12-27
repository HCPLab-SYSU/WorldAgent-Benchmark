extends RefCounted
## Only the current, already projected prefix is indexed. Never read another
## branch's room, title, clock or ending, even when a save summary contains them.

const Folio = preload("res://detective/notebook/folio.gd")
var steps: Array = []
var causes: Array = []
var by_rev: Dictionary = {}
var by_clue: Dictionary = {}
var by_material: Dictionary = {}
var files: Dictionary = {}


func index(f: Dictionary, saves: Array, reviewing: bool):
	var last = int(f.revision)
	var campaign = f.get("campaign", false)
	for e in Folio.visible_evidence(f):
		files[e.id] = e
	var points := {}
	for mark in f.get("nodes", []):
		var rev = int(mark.revision)
		if rev <= last and int(mark.time) <= int(f.time):
			if not points.has(rev):
				points[rev] = []
			points[rev].append(mark)
	var family = {} if reviewing else _branches(f, saves, last)
	var rows = f.get("history", []).filter(func(x): return int(x.revision) <= last)
	if rows.is_empty() or int(rows[0].revision) > 0:
		rows.push_front({"revision": 0, "time": 0, "chapter": 1, "room": "H",
			"label": "风雪抵庄" if campaign else "打开信封"})
	var quick_part = 1
	for entry in rows:
		var rev = int(entry.revision)
		var time = int(entry.time)
		var marks = points.get(rev, [])
		var row = {
			"rev": rev, "key": str(rev), "time": time, "room": entry.room,
			"entry": entry, "title": entry.label, "chapter": int(entry.get("chapter", quick_part)),
			"marks": marks, "side": family.get(rev, []), "echo": entry.get("echo", []),
			"files": [], "parents": [], "children": [], "kind": "", "before": -1,
			"procedures": entry.get("procedures", []), "closing": false, "major": false,
			"important": false, "choice": false, "text": entry.get("text", "")
		}
		if not campaign:
			var prior_time = int(steps.back().time) if not steps.is_empty() else time
			if time >= 150:
				row.chapter = 4 if prior_time >= 180 else 3
			if time >= 180:
				quick_part = 4
			elif time >= 150:
				quick_part = 3
			elif marks.any(func(m): return m.id == "N01"):
				quick_part = 2
			if rev == last and f.get("last", {}).get("steps", []):
				row.quick_steps = f.last.steps
		var tag = "c%d:" % row.chapter
		var ids = marks.map(func(m): return m.id)
		var turn = (tag+"turn") in ids or (tag+"nine") in ids
		var board = (tag+"conclusion") in ids
		var hearing = entry.get("action", "") in ["summation","accuse"]
		var opening = rev == 0 or (tag+"opening") in ids
		if (turn or board or hearing) and not steps.is_empty():
			row.before = steps.back().rev
		if board:
			for piece in f.get("chronicle", {}).get("recap", []):
				if int(piece.chapter) == row.chapter:
					row.text = piece.text
		for mark in marks:
			if mark.id in files:
				row.files.append(files[mark.id])
				by_material[mark.id] = rev
		if not campaign:
			for id in files:
				if id not in by_material and int(files[id].time) <= time:
					row.files.append(files[id])
					by_material[id] = rev
		row.choice = turn or (not campaign and entry.get("decision", false))
		row.major = opening or row.choice or board or hearing or rev == last or not row.echo.is_empty() or not row.side.is_empty()
		row.important = row.major or not marks.is_empty() or not row.files.is_empty() or not row.procedures.is_empty()
		if rev == last and f.get("ending"):
			row.title = f.ending.title
			row.text = f.ending.text
			row.closing = true
			row.kind = "结案"
		elif opening:
			row.kind = "抵庄" if rev == 0 else "章首"
		elif (tag+"nine") in ids:
			row.kind = "九点安排"
		elif turn or board or hearing:
			row.kind = "决定" if turn else ("推断" if board else "陈述")
		elif row.echo:
			row.kind = "回响"
		elif row.files:
			row.kind = "材料"
		elif row.procedures.any(func(p): return p.has("review")):
			row.kind = "复查条件"
			row.major = true
		elif not campaign and marks:
			row.kind = "见闻"
			row.major = true
		elif row.side:
			row.kind = "分支"
		else:
			row.kind = "此刻" if rev == last else "记录"
		by_rev[rev] = row
		steps.append(row)
	_index_causes(f)
	for row in steps:
		var refs = {}
		for file in row.files:
			for link in by_clue.get(file.id, {}).get("parents", []):
				refs[link.key] = "查访依据"
		for id in row.entry.get("proof", []):
			refs[id] = "出示材料"
		if "c5:nine" in row.entry.get("nodes", []) and by_clue.has("bell"):
			for link in by_clue.bell.parents:
				refs[link.key] = "查访依据"
		for id in refs:
			var before = by_material.get(id, -1)
			if before >= 0 and before < row.rev:
				_edge(by_rev[before], row, refs[id], files[id].title)


func _index_causes(f: Dictionary):
	for link in f.get("links", []):
		var learned = int(link.get("learned", link.time))
		if learned > int(f.time) or int(link.time) > int(f.time):
			continue
		var rev = by_material.get(link.id, -1)
		if rev < 0:
			# Once learned, a short-case event may describe an earlier time.
			# The archive opens at disclosure, not the unseen event itself.
			for step in steps:
				if step.time >= learned:
					rev = step.rev
					break
		if not by_rev.has(rev):
			continue
		var row = {
			"key": link.id, "time": int(link.time), "learned": learned, "rev": rev,
			"title": link.label, "kind": "材料" if files.has(link.id) else "见闻",
			"files": [files[link.id]] if files.has(link.id) else [],
			"parents": [], "children": [], "chapter": by_rev[rev].chapter,
			"side": [], "choice": false, "major": false, "link": link,
		}
		by_clue[link.id] = row
		causes.append(row)
	for row in causes:
		for id in row.link.get("cause", []):
			if id in by_clue and by_clue[id].learned <= row.learned:
				_edge(by_clue[id], row, "查访依据", by_clue[id].title)
	causes.sort_custom(func(a,b): return a.time < b.time)


func _edge(before, after, label, title):
	after.parents.append({"key": before.key, "rev": before.rev, "type": label, "title": title})
	before.children.append({"key": after.key, "rev": after.rev, "type": label, "title": after.title})


func _branches(f: Dictionary, saves: Array, last: int) -> Dictionary:
	var known := {}
	for other in saves:
		if other.get("run_id") == f.run_id:
			continue
		if ["campaign", "full", "community"].any(func(k): return other.get(k, false) != f.get(k, false)):
			continue
		var parent = other.run_id == f.get("parent_id")
		if not parent and other.get("parent_id") != f.run_id:
			continue
		var fork = f.get("fork_revision") if parent else other.get("fork_revision")
		if fork == null or int(fork) < 0 or int(fork) > last:
			continue
		if not known.has(int(fork)):
			known[int(fork)] = []
		known[int(fork)].append({"run": other.run_id, "parent": parent})
	return known
