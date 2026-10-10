extends RefCounted
## Display factory; no Logic execution, movement or world physics.
const Kit = preload("res://scripts/kit.gd")
var kit = Kit.new()
var textures = {}
var texture_bounds = {}

func texture(path) -> Texture2D:
	if path == null or str(path).is_empty(): return null
	if textures.has(path): return textures[path]
	var source = Image.load_from_file(str(path))
	if source == null or source.is_empty(): return null
	texture_bounds[path] = source.get_used_rect()
	source.generate_mipmaps()
	var result = ImageTexture.create_from_image(source)
	textures[path] = result
	return result

func create(parent: Node3D, object: Dictionary, pos: Vector3, top: bool) -> Node3D:
	var root = Node3D.new()
	parent.add_child(root)
	root.position = pos
	root.set_meta("object_id",object.id)
	var look = object.appearance
	var color = Color(look.get("tint","#a4b8be"))
	match look.render:
		"sprite":
			var sprite = Sprite3D.new()
			sprite.texture = texture(look.get("sprite"))
			if sprite.texture != null:
				# Fit both portrait figures and wide equipment inside the display footprint.
				# This is cosmetic scaling; actual size and position are never inferred.
				var bounds: Rect2i = texture_bounds.get(look.get("sprite"),Rect2i(0,0,sprite.texture.get_width(),sprite.texture.get_height()))
				sprite.pixel_size = minf(2.2/maxf(1,bounds.size.y),2.8/maxf(1,bounds.size.x))
				# Anchor visible alpha content, not the padded image rectangle, to the base.
				sprite.position.y = (bounds.end.y-float(sprite.texture.get_height())*0.5)*sprite.pixel_size+0.04
				sprite.modulate = color
				sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED if top else BaseMaterial3D.BILLBOARD_FIXED_Y
				sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
				sprite.alpha_scissor_threshold = 0.4
				sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
				sprite.shaded = false
				sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			root.add_child(sprite)
			kit.cylinder(root,Vector3(0,0.02,0),0.32,0.02,Color("303D47"),-1,32)
		"bridge":
			var bridge = kit.bridge(root)
			# Neutral base geometry: closure is a badge, never a guessed gate pose.
			for gate in bridge.gates: gate.free()
		"culvert":
			var pipe = kit.cylinder(root,Vector3(0,0.5,0),0.43,2.15,color,-1,24)
			pipe.rotation.z = PI/2
			var end = kit.cylinder(root,Vector3(1.09,0.5,0),0.34,0.04,Color("253a40"),-1,24)
			end.rotation.z = PI/2
			for x in [-0.85,0.85]: kit.box(root,Vector3(x,0.18,0),Vector3(0.4,0.36,1.25),Color("6c7775"))
		"winch":
			kit.box(root,Vector3(0,0.17,0),Vector3(1.15,0.34,0.9),Color("546366"))
			var drum = kit.cylinder(root,Vector3(0,0.58,0),0.33,0.8,color,-1,20)
			drum.rotation.z = PI/2
			for x in [-0.48,0.48]: kit.box(root,Vector3(x,0.48,0),Vector3(0.12,0.62,0.7),Color("88938c"))
		"crate":
			kit.crate(root,Vector3.ZERO,0.85)
			kit.light_box(root,Vector3(0,0.88,0),Vector3(0.4,0.04,0.12),color)
		"marker":
			kit.cylinder(root,Vector3(0,0.05,0),0.41,0.1,Color("2E3A43"),-1,6)
			kit.cylinder(root,Vector3(0,0.43,0),0.26,0.68,color,0.18,6)
			kit.cylinder(root,Vector3(0,0.78,0),0.29,0.055,Color("CFD7DB"),0.29,6)
			kit.light_box(root,Vector3(0,0.44,0.235),Vector3(0.12,0.18,0.018),color)
		"none":
			pass
	var overlay = look.get("overlay")
	if overlay != null:
		var badge = Sprite3D.new()
		badge.texture = texture(overlay.icon)
		badge.pixel_size = 0.009
		badge.position = Vector3(-0.55,2.3,0.05)
		badge.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		badge.shaded = false
		badge.no_depth_test = true
		badge.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		root.add_child(badge)
	var body = StaticBody3D.new()
	body.set_meta("object_id",object.id)
	body.set_meta("cell_id",object.get("cell_id"))
	root.add_child(body)
	var shape = BoxShape3D.new()
	shape.size = Vector3(1.5,2.3,1.5)
	var collider = CollisionShape3D.new()
	collider.shape = shape
	collider.position.y = 1.1
	body.add_child(collider)
	kit.batch_static(root)
	return root
