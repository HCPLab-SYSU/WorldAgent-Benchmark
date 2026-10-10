extends RefCounted
## Original code-native scenery kit. No downloaded meshes or hidden scene image.

const R = 1.7
const SURFACE = preload("res://shaders/surface.gdshader")
const WATER = preload("res://shaders/water.gdshader")
var materials = {}
var concrete_texture: Texture2D
var rng = RandomNumberGenerator.new()
var label_font = SystemFont.new()

func _init():
	rng.seed = 3003
	label_font.font_names = PackedStringArray(["PingFang SC","Noto Sans CJK SC","sans-serif"])

static func hex_position(q: int, r: int, radius: float = R, y: float = 0.0) -> Vector3:
	# Flat-top axial coordinates: vertices at 0, 60, ... degrees (not +30).
	return Vector3(1.5 * radius * q, y, sqrt(3.0) * radius * (r + q * 0.5))

static func corners(radius: float, y: float) -> PackedVector3Array:
	var points = PackedVector3Array()
	for i in range(6):
		var a = TAU * i / 6.0
		points.append(Vector3(cos(a) * radius, y, sin(a) * radius))
	return points

func material(color: Color, metal: float = 0.0, rough: float = 0.86) -> ShaderMaterial:
	var key = str(color) + str(metal) + str(rough)
	if materials.has(key):
		return materials[key]
	var mat = ShaderMaterial.new()
	mat.shader = SURFACE
	if concrete_texture != null:
		mat.set_shader_parameter("concrete_pattern", concrete_texture)
	mat.set_shader_parameter("tint", color)
	mat.set_shader_parameter("metallic_amount", metal)
	mat.set_shader_parameter("surface_roughness", rough)
	materials[key] = mat
	return mat

func glow(color: Color, energy: float = 1.4) -> StandardMaterial3D:
	var key = "glow:"+str(color)+str(energy)
	if materials.has(key): return materials[key]
	var mat = StandardMaterial3D.new()
	mat.albedo_color = color
	mat.emission_enabled = true
	mat.emission = color
	mat.emission_energy_multiplier = energy
	materials[key] = mat
	return mat

func water_material(color: Color) -> ShaderMaterial:
	var key = "water:"+str(color)
	if materials.has(key): return materials[key]
	var mat = ShaderMaterial.new()
	mat.shader = WATER
	mat.set_shader_parameter("tint",color)
	materials[key] = mat
	return mat

func batch_static(root: Node3D, exclusions: Array = []):
	# Bake ONLY fixed geometry. Animated gates and units retain their own transforms.
	var pending = [root]
	var groups = {}
	while not pending.is_empty():
		var node = pending.pop_back()
		if node in exclusions: continue
		pending.append_array(node.get_children())
		if not node is MeshInstance3D or node.mesh == null or node.material_override == null: continue
		var key = str(node.material_override.get_instance_id())+node.mesh.get_class()+str(node.cast_shadow)
		if not groups.has(key):
			var st = SurfaceTool.new()
			st.begin(Mesh.PRIMITIVE_TRIANGLES)
			groups[key] = {"surface":st,"material":node.material_override,"shadow":node.cast_shadow}
		groups[key].surface.append_from(node.mesh,0,root.global_transform.affine_inverse()*node.global_transform)
		node.queue_free()
	for key in groups:
		var group = groups[key]
		var batch = mesh_node(root,group.surface.commit(),Vector3.ZERO,group.material)
		batch.cast_shadow = group.shadow
		batch.name = "StaticBatch"

func mesh_node(parent: Node3D, mesh: Mesh, pos: Vector3, mat: Material) -> MeshInstance3D:
	var node = MeshInstance3D.new()
	node.mesh = mesh
	node.material_override = mat
	node.position = pos
	parent.add_child(node)
	return node

func box(parent: Node3D, pos: Vector3, size: Vector3, color: Color, metal: float = 0.0) -> MeshInstance3D:
	var mesh = BoxMesh.new()
	mesh.size = size
	return mesh_node(parent, mesh, pos, material(color, metal))

func light_box(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> MeshInstance3D:
	var node = box(parent, pos, size, color)
	node.material_override = glow(color)
	return node

func cylinder(parent: Node3D, pos: Vector3, radius: float, height: float, color: Color, top: float = -1.0, segments: int = 12) -> MeshInstance3D:
	var mesh = CylinderMesh.new()
	mesh.bottom_radius = radius
	mesh.top_radius = radius if top < 0.0 else top
	mesh.height = height
	mesh.radial_segments = segments
	return mesh_node(parent, mesh, pos, material(color, 0.35))

func beam(parent: Node3D, a: Vector3, b: Vector3, width: float, color: Color) -> MeshInstance3D:
	var node = box(parent, (a+b)*0.5, Vector3(width, a.distance_to(b), width), color, 0.35)
	node.quaternion = Quaternion(Vector3.UP, (b-a).normalized())
	return node

func hex_mesh(radius: float, top: float, bottom: float, cap: bool = true) -> ArrayMesh:
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var upper = corners(radius, top)
	var lower = corners(radius, bottom)
	for i in range(6):
		var j = (i+1)%6
		if cap:
			for v in [Vector3(0,top,0), upper[i], upper[j]]:
				st.add_vertex(v)
		for v in [upper[i], lower[i], lower[j], upper[i], lower[j], upper[j]]:
			st.add_vertex(v)
	st.generate_normals()
	return st.commit()

func outline(parent: Node3D, radius: float, y: float, color: Color, width: float = 0.015) -> Node3D:
	var node = Node3D.new()
	parent.add_child(node)
	var points = corners(radius, y)
	for i in range(6):
		var b = beam(node, points[i], points[(i+1)%6], width, color)
		b.material_override = glow(color, 0.12)
		b.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return node

func label(parent: Node3D, text: String, pos: Vector3, size: int = 42, color: Color = Color("d7e1df")) -> Label3D:
	var node = Label3D.new()
	node.text = text
	node.font_size = size
	node.font = label_font
	node.pixel_size = 0.013
	node.position = pos
	node.modulate = color
	node.outline_size = 3
	node.outline_modulate = Color("172225")
	node.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	node.no_depth_test = false
	parent.add_child(node)
	return node

func rock(parent: Node3D, pos: Vector3, size: float):
	var mesh = SphereMesh.new()
	mesh.radius = size
	mesh.height = size*1.4
	mesh.radial_segments = 5
	mesh.rings = 2
	var node = mesh_node(parent, mesh, pos, material(Color("596366").darkened(float(rng.randi_range(0,4))*0.06)))
	node.scale = Vector3(1, rng.randf_range(0.55,1.1), rng.randf_range(0.7,1.4))
	node.rotation = Vector3(rng.randf()*0.2, rng.randf()*TAU, rng.randf()*0.3)

func crate(parent: Node3D, pos: Vector3, size: float = 0.48):
	box(parent, pos + Vector3(0,size*0.5,0), Vector3(size,size,size*0.8), Color("5f6864"), 0.2)
	for x in [-0.33,0.33]:
		box(parent, pos + Vector3(x*size,size*0.5,0), Vector3(0.035,size+0.015,size*0.84), Color("252e30"), 0.4)
	box(parent, pos + Vector3(0,size*0.6,size*0.405), Vector3(size*0.3,size*0.2,0.008), Color("c5c1a9"))

func lamp(parent: Node3D, pos: Vector3, height: float = 1.8):
	box(parent, pos+Vector3(0,height*0.5,0), Vector3(0.055,height,0.055), Color("414d51"), 0.6)
	box(parent, pos+Vector3(0.15,height,0), Vector3(0.38,0.09,0.18), Color("394244"), 0.6)
	light_box(parent, pos+Vector3(0.15,height-0.05,0), Vector3(0.28,0.025,0.12), Color("b7d9d3"))
	var light = OmniLight3D.new()
	light.position = pos+Vector3(0.15,height-0.15,0)
	light.light_color = Color("bdd6cf")
	light.light_energy = 0.6
	light.omni_range = 2.6
	parent.add_child(light)

func fence(parent: Node3D, a: Vector3, b: Vector3):
	var count = maxi(2, int(a.distance_to(b)/0.4))
	for i in range(count+1):
		var p = a.lerp(b,float(i)/count)
		box(parent, p+Vector3(0,0.35,0), Vector3(0.035,0.7,0.035), Color("737d7a"), 0.7)
	beam(parent,a+Vector3(0,0.68,0),b+Vector3(0,0.68,0),0.035,Color("8a9288"))
	beam(parent,a+Vector3(0,0.24,0),b+Vector3(0,0.24,0),0.025,Color("697671"))

func facility(parent: Node3D, type: String, tactical: bool = false) -> Node3D:
	var root = Node3D.new()
	parent.add_child(root)
	var wall = Color("60727a")
	if type == "warehouse": wall = Color("57665d")
	if type == "clinic": wall = Color("929991")
	var dark = Color("2c383f")
	var edge = Color("a0aaa6")
	box(root,Vector3(0,0.12,0),Vector3(2.8,0.24,2.25),Color("596469"))
	if type == "tower":
		for x in [-0.7,0.7]:
			for z in [-0.7,0.7]:
				beam(root,Vector3(x,0.2,z),Vector3(x*0.7,2.8,z*0.7),0.13,dark)
			beam(root,Vector3(x,0.4,-0.7),Vector3(x*0.7,2.4,0.5),0.07,edge)
		box(root,Vector3(0,2.7,0),Vector3(1.8,0.18,1.8),edge)
		box(root,Vector3(0,3.1,0),Vector3(1.35,0.75,1.35),dark)
		for x in [-1,1]:
			light_box(root,Vector3(x*0.69,3.2,0),Vector3(0.015,0.27,0.9),Color("4d858c"))
		light_box(root,Vector3(0,3.2,0.69),Vector3(0.9,0.27,0.015),Color("73a8ae"))
		box(root,Vector3(0,3.55,0),Vector3(1.7,0.16,1.7),wall)
		cylinder(root,Vector3(0.2,4.1,0.1),0.04,1.0,edge)
		light_box(root,Vector3(0.2,4.62,0.1),Vector3(0.08,0.08,0.08),Color("e77b55"))
		for i in range(10):
			beam(root,Vector3(-0.2,0.4+i*0.22,0.9),Vector3(0.2,0.4+i*0.22,0.9),0.04,edge)
	elif type == "warehouse":
		box(root,Vector3(0,0.87,0),Vector3(2.45,1.5,1.85),wall)
		box(root,Vector3(0,1.7,0),Vector3(2.7,0.18,2.1),dark)
		for i in range(10):
			box(root,Vector3(-1.15+i*0.255,0.86,0.94),Vector3(0.028,1.34,0.035),edge)
		box(root,Vector3(0,0.71,0.98),Vector3(0.98,1.15,0.06),dark)
		for i in range(9):
			box(root,Vector3(0,0.25+i*0.115,1.02),Vector3(0.94,0.018,0.016),Color("5a6568"))
		box(root,Vector3(0,1.43,1.08),Vector3(1.3,0.18,0.32),dark)
		light_box(root,Vector3(0,1.36,1.19),Vector3(0.72,0.025,0.08),Color("d9bc74"))
		var painted_number = label(root,"03",Vector3(-0.85,1.24,1.0),35)
		painted_number.billboard = BaseMaterial3D.BILLBOARD_DISABLED
		painted_number.pixel_size = 0.006
		crate(root,Vector3(1.0,0.24,0.98),0.4)
		crate(root,Vector3(-1.1,0.24,1.1),0.35)
	else:
		var height = 1.3 if type == "clinic" else 2.0
		box(root,Vector3(0,height*0.5+0.24,0),Vector3(2.1,height,1.65),wall)
		box(root,Vector3(0,height+0.29,0),Vector3(2.35,0.16,1.9),dark)
		# Dark cladding, lintel and wall-side service duct distinguish the facilities.
		box(root,Vector3(0,0.36,0.87),Vector3(2.05,0.18,0.09),dark)
		box(root,Vector3(-1.07,height*0.7,0),Vector3(0.1,0.45,1.25),Color("455960"),0.35)
		box(root,Vector3(1.1,height*0.6,-0.45),Vector3(0.11,height*0.9,0.16),Color("a1a797"),0.5)
		for x in [-1.0,1.0]:
			box(root,Vector3(x,height*0.5+0.24,0.85),Vector3(0.15,height,0.14),edge)
		for x in [-0.55,0.55]:
			box(root,Vector3(x,height*0.6+0.24,0.84),Vector3(0.65,0.52,0.07),dark)
			light_box(root,Vector3(x,height*0.6+0.24,0.884),Vector3(0.5,0.38,0.012),Color("81a2a4"))
		box(root,Vector3(0,0.61,0.88),Vector3(0.46,0.74,0.05),dark)
		box(root,Vector3(0,1.06,1.01),Vector3(0.85,0.12,0.55),dark)
		if type == "clinic":
			light_box(root,Vector3(0,height+0.55,0.8),Vector3(0.56,0.16,0.06),Color("93d4bd"))
			light_box(root,Vector3(0,height+0.55,0.805),Vector3(0.16,0.55,0.07),Color("93d4bd"))
		else:
			box(root,Vector3(-0.76,1.54,0.92),Vector3(0.28,1.0,0.03),Color("3c565e"))
			box(root,Vector3(-0.76,1.58,0.94),Vector3(0.22,0.05,0.012),Color("c6b988"))
			box(root,Vector3(-0.4,height+0.58,0),Vector3(0.7,0.44,0.7),edge)
			cylinder(root,Vector3(0.7,height+1.0,-0.4),0.025,1.4,dark)
			for i in range(3):
				beam(root,Vector3(0.3,height+1.3+i*0.13,-0.4),Vector3(1.1,height+1.3+i*0.13,-0.4),0.028,dark)
	# Roof vents, ducting, utility trim and foundation stairs.
	if type != "tower":
		var roof_y = 1.82 if type == "warehouse" else (1.7 if type == "clinic" else 2.42)
		box(root,Vector3(0.55,roof_y,-0.35),Vector3(0.55,0.25,0.5),edge)
		cylinder(root,Vector3(0.55,roof_y+0.14,-0.35),0.18,0.03,dark)
		for i in range(4):
			box(root,Vector3(0.4+i*0.1,roof_y+0.165,-0.35),Vector3(0.02,0.01,0.28),edge)
	for i in range(3):
		box(root,Vector3(0,0.04+i*0.04,1.48-i*0.12),Vector3(0.82,0.08+i*0.08,0.2),Color("7b8584"))
	if tactical:
		facility_cladding(root,type)
	return root

func facility_cladding(root: Node3D, type: String):
	# Architectural finish only: no state-driven doors, personnel or simulated activity.
	var graphite = Color("303D49")
	var steel = Color("71818D")
	var accent = Color("B69A6D")
	var height = 2.0 if type == "hall" else (1.3 if type == "clinic" else 1.5)
	if type == "tower":
		for z in [-0.88,0.88]:
			box(root,Vector3(0,2.93,z),Vector3(1.85,0.18,0.055),graphite,0.7)
			for i in range(4):
				box(root,Vector3(-0.67+i*0.44,2.94,z*1.02),Vector3(0.18,0.055,0.015),accent)
		for x in [-0.89,0.89]:
			beam(root,Vector3(x,0.25,-0.7),Vector3(x,2.58,0.7),0.065,steel)
		return
	for x in [-1.03,1.03]:
		box(root,Vector3(x,0.45+height*0.34,0.97),Vector3(0.2,height*0.82,0.16),graphite,0.6)
		for n in range(3):
			box(root,Vector3(x,0.5+n*0.14,1.061),Vector3(0.16,0.048,0.012),accent)
	box(root,Vector3(0,height+0.3,0.98),Vector3(2.48,0.11,0.22),graphite,0.7)
	for i in range(6):
		box(root,Vector3(-1.0+i*0.4,height+0.41,-0.86),Vector3(0.19,0.08,0.08),steel,0.6)
	for z in [-0.55,0.0,0.55]:
		box(root,Vector3(1.105,height*0.57+0.26,z),Vector3(0.025,height*0.65,0.035),graphite)
	if type == "clinic":
		box(root,Vector3(-0.66,0.96,0.915),Vector3(0.53,0.035,0.02),Color("A5D5D1"))
	elif type == "warehouse":
		for i in range(5):
			box(root,Vector3(-0.43+i*0.22,0.25,1.08),Vector3(0.11,0.03,0.15),accent)

func ark_surface(parent: Node3D, style: String, radius: float, height: float, color: Color):
	# Fixed finishes selected by the explicit Ark terrain asset, never by story text.
	# Markings and mesh detail do not create traversable edges or independent Items.
	var root = Node3D.new()
	parent.add_child(root)
	root.position.y = height+0.008
	root.scale = Vector3.ONE*radius/R
	var dark = color.darkened(0.31)
	var pale = Color("AAB6BB")
	var amber = Color("B19B70")
	match style:
		"harbor_quay", "floating_dock":
			ark_dock(root,style == "floating_dock")
		"road", "street", "checkpoint":
			for z in [-0.68,0.68]:
				box(root,Vector3(0,0.014,z),Vector3(2.42,0.018,0.035),pale.darkened(0.15))
			for i in range(3):
				box(root,Vector3(-0.88+i*0.88,0.018,0),Vector3(0.44,0.018,0.055),amber)
			for z in [-1.04,1.04]:
				box(root,Vector3(0,0.015,z),Vector3(1.52,0.025,0.09),dark)
			if style == "checkpoint":
				for i in range(6):
					var stripe = box(root,Vector3(-0.73+i*0.29,0.024,0.93),Vector3(0.14,0.018,0.29),amber)
					stripe.rotation.y = -0.4
		"alley":
			for z in [-0.88,0.88]:
				box(root,Vector3(0,0.016,z),Vector3(2.0,0.03,0.11),dark)
			for i in range(7):
				box(root,Vector3(-0.36+i*0.12,0.024,0.83),Vector3(0.036,0.02,0.24),pale.darkened(0.32))
		"interior", "corridor", "plaza":
			for i in [-1,0,1]:
				box(root,Vector3(i*0.69,0.007,0),Vector3(0.012,0.012,2.1),dark)
				box(root,Vector3(0,0.007,i*0.69),Vector3(2.1,0.012,0.012),dark)
			if style == "corridor":
				for z in [-0.94,0.94]:
					box(root,Vector3(0,0.015,z),Vector3(1.95,0.018,0.038),Color("82B8BC"))
			elif style == "plaza":
				outline(root,1.16,0.018,pale.darkened(0.25),0.018)
		"industrial":
			for i in range(8):
				box(root,Vector3(-0.84+i*0.24,0.012,0),Vector3(0.032,0.02,1.86),dark)
			for z in [-0.92,0.92]:
				box(root,Vector3(0,0.02,z),Vector3(1.83,0.018,0.05),pale.darkened(0.32))
		"farmland":
			for i in range(6):
				box(root,Vector3(-0.75+i*0.3,0.026,0),Vector3(0.12,0.05,1.93),dark)
		"forest":
			for point in [Vector3(-0.9,0,-0.54),Vector3(0.6,0,-0.81),Vector3(0.88,0,0.66)]:
				cylinder(root,point+Vector3(0,0.31,0),0.035,0.62,Color("514F4B"),-1,6)
				cylinder(root,point+Vector3(0,0.67,0),0.27,0.6,Color("465C56"),0.0,7)
				cylinder(root,point+Vector3(0,0.91,0),0.19,0.42,Color("60776B"),0.0,7)
		"ruins", "slum":
			for i in range(5):
				var angle = i*1.31
				var rubble = box(root,Vector3(cos(angle)*0.82,0.07,sin(angle)*0.74),Vector3(0.22,0.12,0.3),pale.darkened(0.3))
				rubble.rotation.y = angle
			if style == "ruins":
				beam(root,Vector3(-0.9,0.05,0.41),Vector3(-0.68,0.32,0.7),0.025,Color("76655E"))
		"high_ground":
			for i in range(3):
				var edge = box(root,Vector3(-0.52+i*0.51,0.045,0.75+i*0.12),Vector3(0.62,0.08,0.22),color.lightened(0.1))
				edge.rotation.y = -0.28
		"ground":
			for i in range(3):
				box(root,Vector3(-0.82+i*0.71,0.008,-0.3+i*0.27),Vector3(0.31,0.012,0.026),dark)

func ark_dock(root: Node3D, floating: bool):
	# Authored terrain finish only: no boats, cargo, deployed gangways or active lights.
	# The center stays clear for the real holder-located representative object.
	var steel = Color("465864")
	var deck = Color("91A0A4") if floating else Color("78868A")
	var rubber = Color("252D34")
	var trim = Color("C4B17E")
	var center_x = 0.0 if floating else -0.22
	var width = 1.76 if floating else 2.04
	if floating:
		for x in [-0.68,0.68]:
			box(root,Vector3(x,0.07,0),Vector3(0.36,0.28,2.18),steel,0.5)
			for z in [-0.82,0.82]:
				box(root,Vector3(x,0.08,z),Vector3(0.39,0.3,0.09),rubber)
	else:
		# Solid quay wall and driven piles, distinct from floating pontoons.
		box(root,Vector3(-0.76,-0.06,0),Vector3(0.56,0.72,2.12),Color("54626A"))
		for z in [-0.82,0.82]:
			cylinder(root,Vector3(0.58,-0.07,z),0.11,0.74,steel,-1,10)
	box(root,Vector3(center_x,0.26,0),Vector3(width,0.24,2.12),steel,0.4)
	box(root,Vector3(center_x,0.39,0),Vector3(width-0.04,0.02,2.08),deck,0.2)
	# Deck plates, perimeter paint and exposed bolt heads.
	for i in range(8):
		var z = -0.9+i*0.255
		box(root,Vector3(center_x,0.405,z),Vector3(width-0.09,0.012,0.015),steel)
		for x in [center_x-width*0.5+0.12,center_x+width*0.5-0.12]:
			cylinder(root,Vector3(x,0.418,z),0.023,0.018,Color("C0CDD1"),-1,6)
	for z in [-0.97,0.97]:
		box(root,Vector3(center_x,0.42,z),Vector3(width-0.13,0.018,0.045),trim)
	var mooring_x = center_x+width*0.5-0.16
	for z in [-0.72,0.72]:
		box(root,Vector3(mooring_x,0.43,z),Vector3(0.23,0.035,0.28),rubber)
		cylinder(root,Vector3(mooring_x,0.56,z),0.072,0.24,steel,-1,12)
		box(root,Vector3(mooring_x,0.69,z),Vector3(0.24,0.055,0.09),trim,0.5)
	# Rubber fenders on the water-facing edge; fixed hardware, not moored-rope state.
	for z in [-0.77,0.0,0.77]:
		var fender_x = center_x+width*0.5+0.07
		cylinder(root,Vector3(fender_x,0.12,z),0.10,0.42,rubber,-1,12)
		box(root,Vector3(fender_x,0.30,z),Vector3(0.14,0.045,0.045),steel,0.5)
	# Short shore-side rails leave the middle access clear; never the boat's gangway.
	var rail_x = center_x-width*0.5+0.09
	for side in [-1,1]:
		for z in [side*0.56,side*0.98]:
			cylinder(root,Vector3(rail_x,0.66,z),0.025,0.5,steel,-1,8)
		beam(root,Vector3(rail_x,0.92,side*0.56),Vector3(rail_x,0.92,side*0.98),0.045,deck)
		beam(root,Vector3(rail_x,0.71,side*0.56),Vector3(rail_x,0.71,side*0.98),0.025,steel)
	if floating:
		# A neutral medical landing stripe; it does not indicate readiness/acceptance.
		box(root,Vector3(-0.58,0.42,0),Vector3(0.10,0.018,0.75),Color("79A7A9"))
	else:
		for i in range(4):
			var stripe = box(root,Vector3(-0.95,0.42,-0.39+i*0.26),Vector3(0.21,0.018,0.08),trim)
			stripe.rotation.y = -0.55

func bridge(parent: Node3D) -> Dictionary:
	var root = Node3D.new()
	parent.add_child(root)
	root.rotation.y = deg_to_rad(-30)
	var steel = Color("46565f")
	box(root,Vector3(0,0.11,0),Vector3(5.75,0.25,1.58),steel,0.65)
	for i in range(22):
		box(root,Vector3(-2.73+i*0.26,0.25,0),Vector3(0.245,0.035,1.49),Color("747e7d"),0.4)
	for z in [-0.85,0.85]:
		beam(root,Vector3(-2.8,0.35,z),Vector3(2.8,0.35,z),0.16,steel)
		beam(root,Vector3(-2.8,1.12,z),Vector3(2.8,1.12,z),0.09,steel)
		for i in range(7):
			var x = -2.7+i*0.9
			beam(root,Vector3(x,0.35,z),Vector3(x,1.12,z),0.08,steel)
			if i<6:
				beam(root,Vector3(x,0.35,z),Vector3(x+0.9,1.12,z),0.055,Color("76847e"))
		for x in [-1.3,1.3]:
			box(root,Vector3(x,-0.55,z*0.6),Vector3(0.35,1.45,0.4),Color("6f7774"))
	var gates = []
	for x in [-2.65,2.65]:
		box(root,Vector3(x,0.62,0.98),Vector3(0.25,0.72,0.26),Color("b6a674"))
		var pivot = Node3D.new()
		root.add_child(pivot)
		pivot.position = Vector3(x,1.02,0.87)
		box(pivot,Vector3(0,0,-0.86),Vector3(0.08,0.1,1.72),Color("d7c68c"))
		for i in range(6):
			box(pivot,Vector3(0.005,0,-0.15-i*0.27),Vector3(0.086,0.105,0.12),Color("384247"))
		gates.append(pivot)
	return {"root":root,"gates":gates}
