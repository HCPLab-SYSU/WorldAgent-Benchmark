extends RefCounted
## 帧率仅约束输出，不参与案件时钟或影片帧号计算。
const CAPS := [30, 60, 90, 120, 144, 0]
const SCALES := [65, 75, 85, 90, 100, 110, 116, 125]
const SHADOWS := [1024, 2048, 4096]
const VOLUMES := [Vector2i(64, 48), Vector2i(96, 64), Vector2i(128, 96)]
const PRESETS := [
	# 缩放百分比、抗锯齿、阴影、体积雾、环境遮蔽、间接光。保留原来三个档位的存档编号。
	[75, 1, 0, 0, false, false],
	[100, 2, 2, 1, true, true],
	[116, 3, 2, 2, true, true],
	[90, 2, 1, 0, true, false]
]
var scale := 100
var aa := 2
var shadows := 2
var fog := 1
var ao := true
var indirect := true
var cap := 60
var meter := false
var economy := true
var compact_textures := false
var film_frame := false
var _installed := []
var _last_activity := 0
var _engine_cap := -1
var _live := false


func preset(which: int):
	var profile: Array = PRESETS[which]
	scale = profile[0]
	aa = profile[1]
	shadows = profile[2]
	fog = profile[3]
	ao = profile[4]
	indirect = profile[5]


func customized(which: int) -> bool:
	return [scale, aa, shadows, fog, ao, indirect] != PRESETS[which]


func initialize():
	_live = DisplayServer.get_name() != "headless" and RenderingServer.is_render_loop_enabled() \
		and Engine.get_write_movie_path().is_empty()
	if _live:
		_engine_cap = Engine.max_fps
	activity()


func apply(game):
	var viewport: Viewport = game.get_viewport()
	var environment: Environment = game.stage.lights.environment
	viewport.scaling_3d_scale = scale / 100.
	viewport.msaa_3d = [Viewport.MSAA_DISABLED, Viewport.MSAA_DISABLED, Viewport.MSAA_2X, Viewport.MSAA_4X][aa]
	viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA if aa in [1, 2] else Viewport.SCREEN_SPACE_AA_DISABLED
	viewport.positional_shadow_atlas_size = SHADOWS[shadows]
	environment.ssao_enabled = ao
	environment.ssil_enabled = indirect
	game._last_watch.clear()
	# 这些调用会重建整张贴图。切换字幕或只改缩放比例时不重复分配。
	if DisplayServer.get_name() == "headless":
		return
	if _installed.is_empty() or _installed[0] != shadows:
		RenderingServer.directional_shadow_atlas_set_size(SHADOWS[shadows], false)
		var soft := [RenderingServer.SHADOW_QUALITY_SOFT_VERY_LOW, RenderingServer.SHADOW_QUALITY_SOFT_LOW,
			RenderingServer.SHADOW_QUALITY_SOFT_MEDIUM][shadows] as RenderingServer.ShadowQuality
		RenderingServer.directional_soft_shadow_filter_set_quality(soft)
		RenderingServer.positional_soft_shadow_filter_set_quality(soft)
	if _installed.is_empty() or _installed[1] != fog:
		var size: Vector2i = VOLUMES[fog]
		RenderingServer.environment_set_volumetric_fog_volume_size(size.x, size.y)
	_installed = [shadows, fog]


func activity():
	_last_activity = Time.get_ticks_msec()


func target(game, idle: bool) -> int:
	var fps := cap if cap > 0 else clampi(roundi(game.display.refresh_rate()), 30, 240)
	if game.unfocused:
		fps = mini(fps, 10 if game.prefs.pause_away else 30)
	if game.screen == "story" and not game.sheet:
		var recap: bool = game.feature.atlas.active and game.feature.atlas.automatic
		fps = mini(fps, 30 if game.feature.playing or recap else 15)
	if game.screen in ["menu", "chapters", "gallery"] or game.sheet or game.links_open or (game.screen == "detective" and not game.detective.in_case()):
		fps = mini(fps, 30)
	if economy and idle:
		var reading: bool = game.screen == "detective" and not game.detective.busy \
			and game.detective.page in ["journal", "notes", "history", "map", "leads", "saves", "pause", "config"]
		var browsing: bool = game.screen == "chapters" or (game.screen == "gallery" and not game.feature.atlas.automatic)
		if reading or browsing or game.sheet or game.links_open or (game.screen == "watch" and not game.reel.running):
			fps = mini(fps, 15)
	return mini(fps, _engine_cap) if _engine_cap > 0 else fps


func framing(game):
	var win: Window = game.get_window()
	var keep: bool = film_frame and game.screen == "story"
	var aspect := Window.CONTENT_SCALE_ASPECT_KEEP if keep else Window.CONTENT_SCALE_ASPECT_EXPAND
	if win.content_scale_aspect != aspect:
		win.content_scale_aspect = aspect


func pace(game):
	if not _live:
		return
	var limit := target(game, Time.get_ticks_msec() - _last_activity > 1800)
	if Engine.max_fps != limit:
		Engine.max_fps = limit


func restore():
	if _live and _engine_cap >= 0:
		Engine.max_fps = _engine_cap
		_engine_cap = -1
