extends TextureRect
## On the flat desk pages the director already holds the room still. Render
## that room once to a small viewport, without capturing the HUD, pointer,
## text fields or any other layer. Return the live view before every action.
const PAGES = ["journal", "history", "map", "notes", "leads", "saves", "pause", "config"]
var _plate: SubViewport
var _eye: Camera3D
var _view: Viewport
var _stamp := ""
var _extent := Vector2i.ZERO


func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	z_index = -1
	hide()


func _setup(world: World3D):
	_plate = SubViewport.new()
	_plate.world_3d = world
	_plate.render_target_update_mode = SubViewport.UPDATE_DISABLED
	_plate.gui_disable_input = true
	_plate.positional_shadow_atlas_size = 1024
	add_child(_plate)
	_eye = Camera3D.new()
	_plate.add_child(_eye)
	_eye.current = true
	texture = _plate.get_texture()


func sync(session):
	if not session.in_case() or session.page not in PAGES or session._under_settings \
			or session._approaching or not session.game.video.economy or DisplayServer.get_name() == "headless":
		restore()
		return
	var camera: Camera3D = session.director.camera
	var screen := camera.get_viewport()
	if not camera.current or (screen.disable_3d and not _view):
		restore()
		return
	# Keys never survive a review, new branch, re-entry to live action or resize.
	var stamp := "%s/%d/%d" % [session.frame.run_id, int(session.frame.revision), int(session.review)]
	var extent := Vector2i(screen.get_visible_rect().size)
	if extent.x <= 0 or extent.y <= 0:
		restore()
		return
	if not _plate:
		_setup(camera.get_world_3d())
	if _stamp != stamp or _extent != extent or _eye.global_transform != camera.global_transform:
		_stamp = stamp
		_extent = extent
		var ratio := minf(1., minf(960. / extent.x, 540. / extent.y))
		_plate.size = Vector2i(Vector2(extent) * ratio).max(Vector2i.ONE)
		_eye.keep_aspect = camera.keep_aspect
		_eye.near = camera.near
		_eye.far = camera.far
		_eye.size = camera.size
		_eye.fov = camera.fov
		_eye.projection = camera.projection
		_eye.h_offset = camera.h_offset
		_eye.v_offset = camera.v_offset
		_eye.cull_mask = camera.cull_mask
		_eye.environment = camera.environment
		_eye.attributes = camera.attributes
		_eye.global_transform = camera.global_transform
		_plate.render_target_update_mode = SubViewport.UPDATE_ONCE
	_view = screen
	_view.disable_3d = true
	show()


func restore():
	if not _view:
		return
	if is_instance_valid(_view):
		_view.disable_3d = false
	_view = null
	_stamp = ""
	hide()


func release():
	restore()
	texture = null
	if _plate:
		_plate.queue_free()
		_plate = null
		_eye = null


func _exit_tree():
	restore()
