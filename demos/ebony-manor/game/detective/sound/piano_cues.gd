extends RefCounted
## One sheet for hand motion, the damper model and the audible strike.
## Each row is [contact time in seconds, hold in seconds, MIDI keys, strength].
## Only the instrument in the active shot sends actual contact notifications.
const CUES := {
	"chord": [[.860, .919, [48, 52, 55, 72, 76, 79], .117]],
	"black": [[.660, .188, [66], .176], [1.032, .188, [68], .169], [1.404, .738, [70], .186]],
	"double": [[.619, .232, [72], .146], [1.147, .344, [72], .063]],
}


static func events(kind: String, duration: float = 3.) -> Array:
	if kind == "single":
		# The daughter waits for the eighth bead, so this contact follows line speed.
		var span := duration if duration > 0. and is_finite(duration) else 3.
		return [[span * .53, .541, [72], .104]]
	# The lamp, poised hands and closed score have no hammer contacts.
	return CUES.get(kind, [])
