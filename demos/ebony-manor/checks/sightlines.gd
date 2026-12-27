extends SceneTree
## Sample occlusion against the same pose rendered alone. This test alters
## materials only in this temporary process. It does not write to the game.
var app
var output := OS.get_environment("EBONY_WORK")
var selected = []
var pass_material = ShaderMaterial.new()
var cases = []
var findings = []
var failures = []
var current := ""
const CROSSINGS := [
	16.05, 20.12, 29.16, 35.43, 44.67, 64.17, 68.11, 79.09, 106.31, 110.31, 119.62, 133.63, 150.1
]


func _initialize():
	pass_material.shader = Shader.new()
	pass_material.shader.code = "shader_type spatial;render_mode unshaded, fog_disabled;void fragment(){ALBEDO=vec3(1.,0.,1.);}"
	call_deferred("run")


func mark(id):
	if current == id:
		return
	for pair in selected:
		pair[0].layers = pair[2]
		pair[0].material_override = pair[1]
	selected = []
	for skin in app.cast.nodes[id].find_children("*", "MeshInstance3D", true, false):
		if skin == app.cast.silhouettes[id]:
			continue
		selected.append([skin, skin.material_override, skin.layers])
		skin.material_override = pass_material
		skin.layers = 2
	current = id


func visible_pixels(im: Image):
	var count = 0
	var small = im.duplicate() as Image
	small.resize(192, 108, Image.INTERPOLATE_NEAREST)
	for y in range(17, 96):
		for x in range(45, 147):
			var color = small.get_pixel(x, y)
			if color.r > color.g + .211 and color.b > color.g + .211:
				count += 1
	return count


func check(who: String, at: float, film: bool, portrait := false):
	mark(who)
	app.seek(at)
	app.reel.cinema(film)
	if not film:
		app.rig.follow(who, app.state, portrait)
	else:
		app.rig.preset("hall")
		app.rig.mode = "film"
	app.rig.lens.cull_mask = 3
	await RenderingServer.frame_post_draw
	var im = root.get_texture().get_image()
	var visible = visible_pixels(im)
	app.rig.lens.cull_mask = 2
	await RenderingServer.frame_post_draw
	var possible = visible_pixels(root.get_texture().get_image())
	var frac = visible / float(maxi(1, possible))
	var result = [who, at, app.rig.room, film, visible, possible, snappedf(frac, .001), portrait]
	findings.append(result)
	if possible < 35 or frac < .65:
		failures.append(result)
		if failures.size() <= 16:
			print("Sight ", result)
			im.save_png(output + "/cover-%02d.png" % failures.size())


func run():
	if not await preload("cinema/window.gd").prepare(self):
		quit(2)
		return
	app = load("res://main/game.tscn").instantiate()
	root.add_child(app)
	app.set_process_input(false)
	while app.screen == "loading":
		await process_frame
	app.act("observe")
	app.show_hud = false
	app.flash = 0
	app.stage.lights.environment.glow_enabled = false
	app.stage.lights.environment.ssil_enabled = false
	app.stage.lights.environment.ssao_enabled = false
	root.msaa_3d = Viewport.MSAA_DISABLED
	root.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED
	await RenderingServer.frame_post_draw
	var input = output.path_join("audit.json")
	if FileAccess.file_exists(input):
		for item in JSON.parse_string(FileAccess.get_file_as_string(input)).doors:
			cases.append([item.who, item.t, false])
	for who in app.recording.order:
		cases.append([who, 0., false])
		var unique = {}
		for row in app.recording.tracks[who]:
			var route = row[2] + "/" + row[3]
			if unique.has(route):
				continue
			unique[route] = true
			for v in [.23, .5, .77]:
				cases.append([who, lerpf(row[0], row[1], v), false])
	for reel in app.reel.director.REELS:
		if not reel[3].begins_with("@") and reel[3] != "escape":
			continue
		var who = "writer" if reel[3] == "escape" else reel[3].substr(1)
		# 保留全部原始采样，额外检查两人交错时短暂遮住身体的瞬间。
		var crowded: bool = reel[0] in CROSSINGS
		var rates := [16, 64] if crowded or OS.get_environment("EBONY_DENSE") == "1" else [16]
		for rate in rates:
			for step in rate:
				cases.append([who, lerpf(reel[0], reel[1], (step + .5) / rate) * 3600., true])
	for i in 5:
		await RenderingServer.frame_post_draw
	for s in cases:
		await check(s[0], s[1], s[2])
		if not s[2] and app.state.poses[s[0]].status not in ["dead", "out"]:
			await check(s[0], s[1], false, true)
	var file = FileAccess.open(output + "/sightlines.json", FileAccess.WRITE)
	file.store_string(JSON.stringify({"checks": findings, "review": failures}))
	file.close()
	print("Sightlines checked ", findings.size(), " review ", failures.size())
	app.finish()
