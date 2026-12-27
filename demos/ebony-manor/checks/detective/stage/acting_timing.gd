extends SceneTree
const Ensemble = preload("res://detective/stage/ensemble.gd")


func _initialize() -> void:
	var rig := Ensemble.new()
	rig.line({"text":"大厅钟响，谁在书房？", "duration":4.24})
	assert(rig._rests.size() == 1)
	var rest := rig._rests[0]
	var at_rest := rig._phrases(rest, 4.)
	assert(at_rest.x > .99 and at_rest.y < at_rest.x and at_rest.z == 0.)
	var delayed := rig._phrases(rest + .13, 4.)
	assert(delayed.y > delayed.x)
	assert(rig._phrases(rest + .42, 4.).z > .99)
	assert(rig._phrases(4., 4.) == Vector3.ZERO)
	assert(rig._phrases(rest, 4.) == at_rest)
	rig.line({"text":"不……我没有。", "duration":5.24})
	assert(rig._rests.size() == 1)
	rig.line({})
	assert(rig._phrases(rest, 4.) == Vector3.ZERO)
	print("ACTING_TIMING_OK")
	quit()
