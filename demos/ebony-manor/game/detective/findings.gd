extends RefCounted
## The desk can show only what the detective has already filed.

func build(d,root):
	var f = d.frame
	var u = d.ui
	var c = f.chronicle
	var at_end = d.page == "ending"
	var item = d.page == "material"
	var title = "新材料入卷" if item else ("案件封卷" if at_end else "本章回顾")
	var v = u.page(root,title,"第 %d 章   /   %s      ·      %s" % [f.chapter,c.title,d.format_time(int(f.time))],1120,680)
	var card = u.box(v,"paper",31)
	u.expand(card.get_parent())
	var body = u.scroll(card)
	body.add_theme_constant_override("separation",14)
	if item:
		for clue in d.arg.items:
			u.label(body,"证据   /   "+clue.source,18,u.RUST)
			u.heading(body,clue.title,31,u.INK)
			var text = u.label(body,clue.text,23,u.INK)
			text.add_theme_font_override("font",u.serif)
			text.add_theme_constant_override("line_spacing",10)
		if c.done == c.total:
			u.line(body)
			u.label(body,"本章必查材料已经齐备。你可以继续选查，也可以打开「章末推理」。",19,u.RUST)
		else:
			for target in c.leads:
				if not target.done and not target.optional:
					u.line(body)
					u.label(body,"待查    /    "+d.room_name(target.room)+"    ·    "+target.name,18,u.RUST)
					break
		d.soundscape.ui("evidence")
	elif at_end:
		var result = f.ending
		u.label(body,"结局   /   "+result.id+("     ·     "+result.base_title if result.has("base_title") else ""),18,u.RUST)
		u.heading(body,result.title,34,u.INK)
		var end = u.label(body,result.text,24,u.INK)
		end.add_theme_font_override("font",u.serif)
		end.add_theme_constant_override("line_spacing",8)
		u.line(body)
		u.label(body,"归档 %d 份材料     /     %d 步行动     /     最终地点   %s" % [f.evidence.size(),f.revision,d.room_name(f.room)],19,u.RUST)
		u.label(body,"案卷已自动保存。打开调查足迹，选中过去的一步，即可从那里分出另一条调查线。",18,u.INK)
	else:
		var chapter = c.recap[-1]
		u.label(body,"章末论证    /    已封存",18,u.RUST)
		u.heading(body,chapter.title,33,u.INK)
		u.label(body,chapter.text,23,u.INK)
		u.line(body)
		u.label(body,"必查   %d / %d       选查   %d / %d       累计归档   %d" % [c.done,c.total,c.optionalDone,c.optionalTotal,f.evidence.size()],19,u.RUST)
	var foot = u.row(v)
	u.btn(foot,"翻阅案卷",d.push.bind("journal"),"line","findings:journal")
	u.btn(foot,"调查足迹",d.push.bind("history"),"line","findings:history")
	if c.beats:
		u.btn(foot,"重温对话",d.play_lines.bind(c.beats),"quiet","findings:reread")
	u.spacer(foot)
	if item:
		u.btn(foot,"继续调查",d.go.bind("field"),"gold","material:close")
	elif at_end:
		u.btn(foot,"返回侦探篇",d.go.bind("home"),"gold","ending:home")
	else:
		u.btn(foot,"进入下一章",d.act.bind("advance"),"gold","interval:advance")
