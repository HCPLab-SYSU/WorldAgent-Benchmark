extends RefCounted
## 摄影台单位为分米。共用一把 约六厘米长的小钥匙，匙杆直径 3.4 毫米。
const SLOT := .021
const SHANK := .017
const HILT := Vector3(-.202, 0., 0.)


static func make(w, parent: Node3D) -> Node3D:
	var key: Node3D = w.group(parent, "CabinetKey")
	# 空心匙管、压边和车花在同一根轴上。端口留内壁，斜侧光可以照进管口。
	var shaft: Node3D = w.group(key, "Barrel")
	shaft.rotation.z = -PI * .5
	w.turn(shaft, "brass", [
		Vector2(.013,-.149), Vector2(.024,-.131), Vector2(.024,-.123),
		Vector2(.018,-.116), Vector2(.017,-.108), Vector2(.024,-.094),
		Vector2(.024,-.083), Vector2(.019,-.078), Vector2(SHANK,-.066),
		Vector2(SHANK,.104), Vector2(.023,.111), Vector2(.023,.121),
		Vector2(SHANK,.127), Vector2(SHANK,.27), Vector2(.015,.275),
		Vector2(.011,.275), Vector2(.009,.272), Vector2(.009,.188)
	])
	w.disk(shaft,"ebony",Vector3.UP*.188,.009,.002)
	for x in [-.129,-.085,.117]:
		w.ring(shaft,"gold",Vector3.UP*x,.023,.0028)
	for x in [-.109,-.102,.094,.1]:
		w.ring(shaft,"patina",Vector3.UP*x,.0175,.0013)
	# 圆环外三处镂空小耳，背面也保留压花，插进内衬锁后从侧面仍能认出。
	w.ring(key,"brass",HILT,.061,.014)
	w.ring(key,"patina",HILT,.047,.0031)
	for height in [-.011,.011]:
		w.ring(key,"gold",HILT + Vector3.UP * height,.063,.0039)
	for i in [-1, 0, 1]:
		var out := Vector3.LEFT.rotated(Vector3.UP, i * 1.24)
		var focus := HILT + out * .084
		w.ring(key,"brass",focus,.025,.0081)
		w.ball(key,"gold",HILT + out * .066,Vector3(.024,.032,.024))
		w.ball(key,"brass",HILT + out * .112,Vector3(.013,.013,.013))
	# 两道深浅不同的齿，下缘的细斜角和锁片的狭槽对应。
	w.cut(key, "brass", [
		Vector2(.174,.012), Vector2(.252,.012), Vector2(.252,.079),
		Vector2(.246,.084), Vector2(.236,.084), Vector2(.236,.059),
		Vector2(.223,.059), Vector2(.223,.074), Vector2(.207,.074),
		Vector2(.207,.045), Vector2(.194,.045), Vector2(.194,.084),
		Vector2(.178,.084), Vector2(.174,.08)
	], -.007, .014)
	w.line(key, "gold", Vector3(.177,.007,.03), Vector3(.249,.007,.03), .0017)
	return key


static func fitting(w, parent: Node3D) -> Node3D:
	# 锁座骑在原皮革缝线中央。停在钥匙刚好插入的时刻，不提前掀开衬里。
	var lock: Node3D = w.group(parent, "LiningLock", Vector3(0.,.418,-.648))
	for edge in [-1., 1.]:
		w.disk(lock,"brass", Vector3(.134*edge,.012,0.), .07, .024)
		w.disk(lock,"patina", Vector3(.14*edge,.026,0.), .019, .006)
		w.ball(lock,"gold", Vector3(.14*edge,.03,0.), Vector3(.029,.009,.029))
		w.line(lock,"ink", Vector3(.14*edge-.011,.034,.006), Vector3(.14*edge+.011,.034,-.006),.0022)
	w.block(lock,"brass",Vector3(0,.012,0),Vector3(.264,.024,.139))
	w.disk(lock,"patina",Vector3(0,.019,0),.114,.033,.109)
	w.disk(lock,"brass",Vector3(0,.036,0),.101,.009)
	w.ring(lock,"gold",Vector3(0,.04,0),.099,.003)
	w.ring(lock,"patina",Vector3(0,.041,0),.093,.0016)
	var insert: Node3D = w.group(lock,"Cylinder",Vector3.UP*.041)
	insert.rotation.y = 1.12
	w.disk(insert,"ink",Vector3.ZERO,SLOT,.003)
	w.block(insert,"ink",Vector3(0,.0005,.052),Vector3(.019,.003,.074))
	var key := make(w, insert)
	key.rotation.z = -PI * .5
	key.position.y = .14
	return lock
