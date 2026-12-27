extends SceneTree
## Drive actual controls against public frames only. Fixtures live outside the repo.
const Kit = preload("res://detective/kit.gd")
const Notebook = preload("res://detective/notebook/notebook.gd")
var ui = Kit.new()
var journal = Notebook.new()
var page = ""
var frame = {}
var arg = {}
var saves = []
var review = false
var busy = false
var server = {}
var specimen = {}
var output = OS.get_environment("EBONY_WORK")
var cases: int = 0
var failure = false
var screen: Control
var images: Dictionary = {}
var accept_fixture_removal := false


func _initialize():
	call_deferred("run")


func room_name(room):
	return specimen.rooms[room]


func person_name(role):
	return specimen.names[role]


func portrait(role):
	if role not in images:
		var img = Image.load_from_file("res://portraits/"+role+".png")
		if not img:
			push_error("Missing "+role)
			return null
		images[role] = ImageTexture.create_from_image(img)
	return images[role]


func format_time(t):
	return "%02d:%02d" % [18 + floori(t/60.), int(t)%60]


func id():
	return "fixture"


func toast(_text):
	pass


func push(route, args={}):
	server = {"push": route, "arg": args}


func pick_action(action):
	server = {"action": action}


func request(command, data, callback):
	server = {"cmd": command, "data": data}
	if accept_fixture_removal and command == "notes":
		callback.call(data)


func adopt(data):
	server = data


func back():
	server = {"back": true}


func redraw():
	var started = Time.get_ticks_usec()
	if is_instance_valid(screen):
		root.remove_child(screen)
		screen.queue_free()
	screen = Control.new()
	root.add_child(screen)
	ui.full(screen)
	journal.build(self, screen)
	if int(frame.get("revision", 0)) > 200:
		print("notebook build_us ", page, " ", arg.get("mode", ""), " ", Time.get_ticks_usec() - started)


func check(valid, text):
	cases += 1
	if not valid:
		failure = true
		push_error("%s %s (%s)" % [page, text, str(arg)])


func find_tag(tag, node=screen):
	if node.get_meta("qa", "") == tag:
		return node
	for child in node.get_children():
		var found = find_tag(tag, child)
		if found:
			return found
	return null


func click(tag):
	var target = find_tag(tag)
	check(target is Button, "missing "+tag)
	if target is Button:
		check(not target.disabled, "not active "+tag)
		target.pressed.emit()


func wait_layout():
	for i in 4:
		await process_frame


func shot(label):
	await wait_layout()
	var bounds = screen.get_child(1).get_global_rect()
	var actual = screen.get_child(1).get_child(0).get_global_rect()
	check(bounds.grow(1).encloses(actual), label+" viewport overflow "+str(actual))
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var img = root.get_texture().get_image()
		img.save_png(output+"/"+label+".png")


func open(tag, route, args={}):
	server = {}
	frame = specimen[tag]
	arg = args
	page = route
	review = frame.get("reviewing", false)
	redraw()
	await wait_layout()


func _paging():
	# Local-only copies of the public pair. The first and last notes are
	# deliberately identical to exercise index-based return navigation.
	page = "notes"
	frame = specimen.noted.duplicate(true)
	frame.notes = []
	for i in 17:
		var note = specimen.noted.notes[0].duplicate(true)
		if i not in [0, 16]:
			note.text = "样本%02d" % i
		frame.notes.append(note)
	review = false
	server = {}
	arg = {}
	redraw()
	await wait_layout()
	check(find_tag("notes:first").disabled and not find_tag("notes:remove:8"), "only first page built")
	var field = find_tag("notes:text")
	field.text = "未提交草稿"
	field.text_changed.emit()
	click("notes:next")
	check(find_tag("notes:pair:8") and not find_tag("notes:pair:0"), "next notes page")
	click("notes:prev")
	check(find_tag("notes:pair:0") and field.text == "未提交草稿", "previous page keeps editor")
	var event = InputEventKey.new()
	event.keycode = KEY_PAGEDOWN
	check(journal.key(self, event) and arg.note_page == 1, "keyboard page down")
	event.keycode = KEY_PAGEUP
	check(journal.key(self, event) and arg.note_page == 0, "keyboard page up")
	find_tag("notes:filter").text_changed.emit("样本15")
	check(find_tag("notes:pair:15") and find_tag("notes:next").disabled, "search includes off-page notes")
	find_tag("notes:filter").text_changed.emit("")
	click("notes:last")
	check(find_tag("notes:pair:16") and find_tag("notes:next").disabled, "reach last note")
	click("notes:pair:16")
	redraw()
	await wait_layout()
	check(arg.note_page == 2 and find_tag("notes:text").text == "未提交草稿", "restore last identical citation and draft")
	click("notes:remove:16")
	click("notes:prev")
	check(not find_tag("notes:confirm"), "paging cancels removal")
	click("notes:last")
	click("notes:remove:16")
	accept_fixture_removal = true
	click("notes:confirm")
	accept_fixture_removal = false
	check(frame.notes.size() == 16 and frame.notes.back().text == "样本15", "only last note removed")
	check(arg.note_page == 1 and find_tag("notes:pair:15") and find_tag("notes:text").text == "未提交草稿", "clamp empty last page and retain draft")


func run():
	root.content_scale_size = Vector2i(1600, 900)
	root.size = root.content_scale_size
	if not output.is_absolute_path() or not FileAccess.file_exists(output.path_join("frames.json")):
		printerr("Missing public frames.json. Generate it with checks/detective/notebook/fixtures.py in EBONY_WORK.")
		quit(2)
		return
	specimen = JSON.parse_string(FileAccess.get_file_as_string(output+"/frames.json"))
	if not specimen is Dictionary or not specimen.has("saves"):
		printerr("Invalid notebook fixture")
		quit(2)
		return
	saves = specimen.saves
	await open("clock", "history", {"mode":"steps"})
	check(find_tag("rule:decision").text.contains("已执行复查"), "matched guard")
	await shot("clock")
	click("review:0")
	check(server.cmd == "review" and server.data.revision == 0, "origin review")
	await open("skipped", "history")
	check(find_tag("rule:decision").text.contains("跳过复查"), "rejected guard")
	await shot("skipped")
	await open("line", "history")
	await shot("echo")
	await open("files", "history")
	await shot("branches")
	click("history:rules")
	check(journal.active.rows.size()==2, "two public rule receipts")
	find_tag("history:rule_source").item_selected.emit(2)
	check(journal.active.rows.size()==2, "only receipts with conditions")
	await shot("rules")
	find_tag("history:rule_source").item_selected.emit(3)
	check(journal.active.rows.is_empty(), "no fallback in this fixture")
	click("history:steps")
	click("step:1")
	click("fork:1")
	await shot("fork")
	click("fork:confirm")
	check(server.cmd == "fork" and server.data.revision == 1, "fork confirmation")
	await open("fork", "history")
	check(journal.active.data.by_rev[1].side.size() == 1, "parent visible")
	click("step:1")
	click("step_load:" + specimen.files.run_id)
	check(server.is_empty() and find_tag("branch:cancel") != null, "switch requires confirmation")
	click("branch:cancel")
	check(arg.revision == 1 and server.is_empty(), "cancel leaves original selection")
	click("step_load:" + specimen.files.run_id)
	click("branch:confirm")
	check(server.cmd == "load" and server.data.run_id == specimen.files.run_id, "load parent by id")
	await open("review", "history", {"mode":"steps"})
	check(journal.active.data.by_rev[1].side == [], "review hides branch")
	check(not find_tag("step:2") and find_tag("review:exit"), "no future step")
	await open("review", "history", {"confirm_branch":{"run":specimen.fork.run_id,"rev":1}})
	check(not find_tag("branch:confirm") and server.is_empty(), "stale switch cannot escape review")
	await open("files", "journal")
	check(find_tag("evidence:c1:line") != null, "second clue")
	click("evidence:c1:clock")
	check(find_tag("journal:excerpt").text == frame.evidence[0].text, "selected excerpt")
	click("evidence:visit")
	check(server.push == "history" and server.arg.revision == 1, "locate guard on original investigation")
	await shot("clue")
	find_tag("journal:search").text_changed.emit("纸带")
	check(find_tag("journal:excerpt").text == frame.evidence[1].text, "filter")
	check(not find_tag("evidence:c1:clock").visible, "hide unmatched evidence")
	find_tag("journal:search").text_changed.emit("")
	check(find_tag("evidence:c1:clock").visible, "clear material search")
	click("evidence:c1:clock")
	click("journal:pin")
	find_tag("journal:search").text_changed.emit("纸带")
	check(find_tag("journal:reference").text == frame.evidence[0].text, "pin survives filter")
	click("evidence:link")
	check(server.push == "notes" and server.arg.draft == {"from":"c1:clock", "to":"c1:line"}, "keep pair in order")
	var pinned = server.arg
	await open("files", "notes", pinned)
	check(arg.draft.from == "c1:clock" and arg.draft.to == "c1:line", "prefilled editor")
	find_tag("notes:search:to").text_changed.emit("纸带")
	find_tag("notes:text").text = "暂时保留"
	find_tag("notes:text").text_changed.emit()
	click("notes:evidence")
	check(server.arg.id == "c1:line" and server.arg.pinned_material == "c1:clock", "compare draft")
	redraw()
	check(find_tag("notes:search:to").text == "纸带" and find_tag("notes:text").text == "暂时保留", "draft survives return")
	await open("files", "journal")
	click("journal:profiles")
	click("profile:pianist")
	await shot("profiles")
	await open("files", "notes", {"id":"c1:clock"})
	find_tag("notes:to").item_selected.emit(1)
	check(find_tag("notes:save").disabled, "cannot link an item with itself")
	find_tag("notes:to").item_selected.emit(0)
	find_tag("notes:text").text = "信".repeat(321)
	find_tag("notes:text").text_changed.emit()
	check(find_tag("notes:save").disabled, "reject overlong note before writing")
	find_tag("notes:text").text = "信".repeat(320)
	find_tag("notes:text").text_changed.emit()
	check(not find_tag("notes:save").disabled, "maximum-length text accepted")
	find_tag("notes:text").text = specimen.noted.notes[0].text
	find_tag("notes:text").text_changed.emit()
	await shot("notes")
	click("notes:save")
	var payload = JSON.parse_string(JSON.stringify(server.data.notes))
	check(server.cmd == "notes" and payload == specimen.noted.notes, "note packet")
	await open("noted", "notes")
	await shot("noted")
	find_tag("notes:filter").text_changed.emit("不存在的假设")
	check(not find_tag("notes:pair:0").is_visible_in_tree(), "hide unmatched note")
	find_tag("notes:filter").text_changed.emit("相互支持　纸带")
	check(find_tag("notes:pair:0").is_visible_in_tree(), "match relation and cited excerpt")
	click("notes:step:0")
	check(server.push == "history" and server.arg.revision == frame.notes[0].at, "note links to checkpoint")
	await open("noted", "history", server.arg)
	click("step_note:0")
	check(server.push == "notes" and server.arg.anchor == frame.notes[0], "checkpoint links to personal annotation")
	await open("noted", "notes", server.arg)
	click("notes:archive:0:c1:clock")
	var clock_node = frame.nodes.filter(func(mark): return mark.id == "c1:clock").front()
	check(server.push == "history" and server.arg.revision == clock_node.revision, "clock archive links to disclosure step")
	click("notes:pair:0")
	var pair_args = server.arg
	check(server.push == "journal" and pair_args.pinned_material == "c1:clock" and pair_args.id == "c1:line", "reopen cited pair")
	await open("noted", "journal", pair_args)
	click("journal:note:0")
	check(server.push == "notes" and server.arg.anchor == frame.notes[0], "return to cited note")
	await open("noted", "notes", server.arg)
	click("notes:remove:0")
	click("notes:cancel")
	check(server.is_empty(), "cancel note removal without writing")
	click("notes:remove:0")
	click("notes:confirm")
	check(server.data.notes.is_empty(), "remove note")
	await _paging()
	await open("review", "notes")
	check(not find_tag("notes:save"), "no notes on past")
	await open("review", "leads")
	check(find_tag("lead:clock").disabled, "past leads read-only")
	await open("opening", "leads")
	await shot("leads")
	click("lead:clock")
	check(server.action == "visit:clock", "investigate here")
	click("lead:desk")
	check(server.push == "map" and server.arg.room == "S", "show route")
	await open("files", "leads")
	click("lead:clock")
	check(server.push == "journal" and server.arg.id == "c1:clock", "reopen material")
	await open("letter", "journal")
	await shot("letter")
	await open("quick", "journal")
	click("journal:accuse")
	check(server.action == "accuse", "short accusation")
	click("journal:profiles")
	check(not find_tag("profile:pianist") and find_tag("profile:doctor"), "quick profile limit")
	await open("quick", "history")
	await shot("quick")
	await open("full", "journal", {"scope":0})
	check(journal.active.cards.size() == 105, "full evidence list")
	var shown_cards = journal.active.cards.values().filter(func(item): return item.button.paint)
	check(shown_cards.size() > 0 and shown_cards.size() < 30, "draw visible shelf and margins")
	var quote_id = find_tag("journal:excerpt").get_instance_id()
	find_tag("journal:search").text_changed.emit(frame.evidence.back().title)
	check(find_tag("journal:excerpt").get_instance_id() == quote_id, "reuse selected excerpt on filtering")
	find_tag("journal:search").text_changed.emit("")
	await shot("shelf")
	find_tag("journal:scope").item_selected.emit(1)
	check(journal.active.cards.values().all(func(x): return int(x.record.chapter)==1), "only selected chapter")
	click("journal:summary")
	await shot("summary")
	await open("full", "history")
	await shot("overview")
	click("history:path")
	await shot("path")
	click("history:steps")
	check(journal.active.rows.size() == int(frame.revision)+1, "full history")
	await shot("steps")
	var first_button = find_tag("step:0")
	var last_button = find_tag("step:" + str(int(frame.revision)))
	var history_index = journal.active.data
	check(last_button.paint and not first_button.paint, "paint selected tail after opening")
	var key_event = InputEventKey.new()
	key_event.keycode = KEY_HOME
	check(journal.key(self, key_event), "keyboard jump to first record")
	await wait_layout()
	check(first_button.paint and first_button.has_focus() and not last_button.paint, "redraw first record on focus scroll")
	key_event.keycode = KEY_END
	check(journal.key(self, key_event), "keyboard jump to latest record")
	await wait_layout()
	check(last_button.paint and last_button.has_focus() and not first_button.paint, "reveal latest record")
	var started = Time.get_ticks_usec()
	for i in 3:
		click("history:causal")
		check(not find_tag("step:0"), "no stale step tag on causal tab")
		click("history:steps")
	print("notebook 3 round trips dispatch_us ", Time.get_ticks_usec() - started)
	check(journal.active.data == history_index and find_tag("step:0") == first_button, "reuse public index and focusable rows")
	await wait_layout()
	check(last_button.paint, "reused control at selection visible")
	find_tag("history:search").text_changed.emit("走在前面的钟")
	check(journal.active.rows.size() == 1 and journal.active.rows[0].chapter == 1, "filter visible records")
	find_tag("history:search").text_changed.emit("")
	check(journal.active.rows.size() == int(frame.revision)+1, "clear history filter")
	click("history:causal")
	check(journal.active.rows.size() == frame.links.size(), "full causal graph")
	click("cause:c1:line")
	await shot("causal")
	var button = find_tag("cause:c1:line")
	var panel = button.get_parent()
	while not panel is ScrollContainer:
		panel = panel.get_parent()
	check(panel.get_global_rect().grow(1).encloses(button.get_global_rect()), "selected causal entry visible")
	click("step_ref:c1:clock")
	check(journal.active.ribbon.selected == "c1:clock", "evidence link selected")
	click("history:return_link")
	check(journal.active.ribbon.selected == "c1:line", "return to origin")
	find_tag("history:search").text_changed.emit("#%d" % int(arg.revision))
	var prior_query = arg.query
	click("step_ref:c1:clock")
	click("history:return_link")
	check(arg.query == prior_query and journal.active.ribbon.selected == "c1:line", "restore filter after citation")
	await open("closed", "history")
	await shot("closed")
	check(not find_tag("fork:"+str(int(frame.revision))), "end cannot be branched")
	check(journal.active.data.by_rev[int(frame.revision)].parents.size() == 5, "five final proof links")
	await open("closed", "notes")
	check(not find_tag("notes:save"), "closed case cannot accept notes")
	if not failure:
		print("PASS notebook scenes ", cases)
	else:
		print("FAIL notebook scenes ", cases)
	quit(int(failure))
