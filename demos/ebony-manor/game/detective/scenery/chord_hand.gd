extends "res://cinema/episodes/keys/pianist.gd"
## The film hand spans A4, C#5 and E5. For this score, flex the middle finger
## toward the white key centre before the shared skinned mesh is smoothed.
func _open(p: Vector3, i: int) -> Vector3:
	var rest := super._open(p, i)
	if _digits[i] == 2:
		rest += Vector3(-.0133, -.032, .047) * _weights[i]
	return rest
