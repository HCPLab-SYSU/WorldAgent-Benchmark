extends RefCounted
## Join a visible long-case file to its original visit, not the later solve
## action. A quick-case timestamp alone does not identify a source room.

const Folio = preload("res://detective/notebook/folio.gd")


static func index(f: Dictionary) -> Dictionary:
	var sources = {}
	if not f.get("campaign", false):
		return sources
	for file in Folio.visible_evidence(f):
		sources[file.id] = {"file": file, "visit": {}}
	for row in f.get("history", []):
		if int(row.revision) > int(f.revision) or int(row.time) > int(f.time):
			continue
		var action: String = row.get("action", "")
		if not action.begins_with("visit:"):
			continue
		var key = "c%d:%s" % [int(row.chapter), action.trim_prefix("visit:")]
		if not sources.has(key) or not sources[key].visit.is_empty():
			continue
		if int(row.time) <= int(sources[key].file.time):
			sources[key].visit = row
	return sources
