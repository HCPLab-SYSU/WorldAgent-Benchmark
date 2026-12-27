extends RefCounted
## 电影调度用世界坐标。前两人为对话主轴，配角落在画面两翼。
## marks 与 slots 逐人对应。机位从主轴中点沿 (B - A).cross(Vector3.UP).normalized() * side 推出 distance 米。
const SETS = {
	"hall": {
		"room": "hall", "side": 1.0, "distance": 3.6,
		"slots": [Vector3(-0.9, 0, 0.35), Vector3(0.75, 0, 0.25), Vector3(1.78, 0, -0.43), Vector3(-2.1, 0, -0.26)],
		"marks": [Vector3(-1.9, 0, 1.92), Vector3(1.57, 0, 1.68), Vector3(3.25, 0, -0.3), Vector3(-3.62, 0, -0.08)],
	},
	"hearth": {
		"room": "hall", "side": 1.0, "distance": 3.5,
		"slots": [Vector3(-3.8, 0, -0.96), Vector3(-3.24, 0, -2.33), Vector3(-2.44, 0, -3.06), Vector3(-4.6, 0, -0.25)],
		"marks": [Vector3(-2.91, 0, 0.36), Vector3(-1.79, 0, -1.59), Vector3(-0.75, 0, -3.49), Vector3(-5.95, 0, 0.04)],
	},
	"stair": {
		"room": "hall", "side": 1.0, "distance": 3.7,
		"slots": [Vector3(2.34, 0, 0.64), Vector3(3.91, 0, 0.9), Vector3(5.01, 0, 0.27), Vector3(1.38, 0, -0.36)],
		"marks": [Vector3(1.28, 0, 2.14), Vector3(4.1, 0, 2.57), Vector3(5.86, 0, 1.14), Vector3(-0.02, 0, -1.21)],
	},
	"west": {
		"room": "hall", "side": 1.0, "distance": 3.65,
		"slots": [Vector3(-3.29, 0, 1.23), Vector3(-3.55, 0, -0.27), Vector3(-4.29, 0, -1.15), Vector3(-3.1, 0, 2.26)],
		"marks": [Vector3(-1.77, 0, 1.68), Vector3(-2.36, 0, -1.3), Vector3(-5.29, 0, -0.31), Vector3(-1.84, 0, 3.41)],
	},
	"east": {
		"room": "hall", "side": 1.0, "distance": 3.6,
		"slots": [Vector3(3.1, 0, 1.67), Vector3(3.32, 0, 3.19), Vector3(3.83, 0, 4.24), Vector3(3.92, 0, 0.27)],
		"marks": [Vector3(1.68, 0, 1.14), Vector3(2.16, 0, 4.21), Vector3(2.67, 0, 5.01), Vector3(5.72, 0, 0.05)],
	},
	"piano": {
		"room": "hall", "side": 1.0, "distance": 3.55,
		"slots": [Vector3(-1.85, 0, 3.84), Vector3(-2.26, 0, 2.43), Vector3(-3.08, 0, 1.53), Vector3(-1.56, 0, 4.9)],
		"marks": [Vector3(-0.23, 0, 4.1), Vector3(-0.97, 0, 1.61), Vector3(-4.28, 0, 0.65), Vector3(0.05, 0, 5.12)],
	},
	"arch": {
		"room": "vestibule", "side": -1.0, "distance": 3.65,
		"slots": [Vector3(-0.73, 0, 7.38), Vector3(-0.73, 0, 8.68), Vector3(0.45, 0, 8.97), Vector3(0.44, 0, 7.04)],
		"marks": [Vector3(-2.47, 0, 7.26), Vector3(-2.11, 0, 8.68), Vector3(1.87, 0, 8.76), Vector3(1.93, 0, 7.26)],
	},
	"dinner": {
		"room": "dining", "side": 1.0, "distance": 3.6,
		"slots": [Vector3(11.55, 0, 8.32), Vector3(11.55, 0, 7.07), Vector3(11.28, 0, 5.92), Vector3(10.94, 0, 9.33)],
		"marks": [Vector3(13.34, 0, 8.14), Vector3(12.8, 0, 7.27), Vector3(11.51, 0, 4.35), Vector3(12.19, 0, 9.23)],
	},
	"kitchen": {
		"room": "kitchen", "side": 1.0, "distance": 3.5,
		"slots": [Vector3(15.73, 0, -1.24), Vector3(15.73, 0, 0.05), Vector3(14.54, 0, 0.37), Vector3(14.54, 0, -1.54)],
		"marks": [Vector3(17.26, 0, -1.31), Vector3(17.48, 0, 0.08), Vector3(13.14, 0, 0.35), Vector3(13.13, 0, -1.47)],
	},
	"sick": {
		"room": "doctor", "side": 1.0, "distance": 3.4,
		"slots": [Vector3(14.24, 0, 16.78), Vector3(14.24, 0, 18.17), Vector3(13.65, 0, 19.1), Vector3(13.64, 0, 15.94)],
		"marks": [Vector3(12.8, 0, 16.98), Vector3(12.79, 0, 17.98), Vector3(12.03, 0, 19.13), Vector3(12.02, 0, 15.91)],
	},
	"court": {
		"room": "courtyard", "side": -1.0, "distance": 3.7,
		"slots": [Vector3(-2, 0, -11.77), Vector3(-0.37, 0, -11.77), Vector3(0.69, 0, -11.29), Vector3(-3.12, 0.01, -11.25)],
		"marks": [Vector3(-3.02, 0, -13), Vector3(0.26, 0, -12.92), Vector3(2.1, 0, -11.31), Vector3(-4.28, 0.02, -11.66)],
	},
	"glass": {
		"room": "glass", "side": 1.0, "distance": 2.95,
		"slots": [Vector3(-15.26, 0, 12.58), Vector3(-13.81, 0, 12.58), Vector3(-13.32, 0, 13.62), Vector3(-15.61, 0, 13.58)],
		"marks": [Vector3(-15.05, 0, 11.27), Vector3(-14, 0, 11.28), Vector3(-13.48, 0, 15.17), Vector3(-15.67, 0, 15.09)],
	},
	"gate": {
		"room": "gate", "side": 1.0, "distance": 3.8,
		"slots": [Vector3(-0.82, 0, 15.66), Vector3(0.78, 0, 15.59), Vector3(1.62, 0.01, 16.14), Vector3(-1.62, 0.01, 16.18)],
		"marks": [Vector3(-0.53, 0, 14.11), Vector3(0.53, 0, 13.96), Vector3(1.83, 0, 17.45), Vector3(-1.25, 0, 17.45)],
	},
	"study": {
		"room": "study", "side": 1.0, "distance": 3.4,
		"slots": [Vector3(-14.56, 0, -0.69), Vector3(-14.56, 0, -2.27), Vector3(-14.96, 0, -3.39), Vector3(-14.9, 0, 0.48)],
		"marks": [Vector3(-12.84, 0, 0.1), Vector3(-13.14, 0, -2.83), Vector3(-13.44, 0, -3.75), Vector3(-13.27, 0, 0.93)],
	},
	"merchant": {
		"room": "merchant", "side": 1.0, "distance": 3.6,
		"slots": [Vector3(22.23, 0, 33.01), Vector3(22.23, 0, 31.67), Vector3(21.64, 0, 30.65), Vector3(21.76, 0, 34.02)],
		"marks": [Vector3(23.73, 0, 33.22), Vector3(23.77, 0, 31.9), Vector3(21.14, 0, 29.29), Vector3(20.44, 0, 32.73)],
	},
	"salon": {
		"room": "salon", "side": 1.0, "distance": 3.6,
		"slots": [Vector3(-14.53, 3.88, -1.9), Vector3(-13.02, 3.88, -1.97), Vector3(-12.02, 3.88, -2.84), Vector3(-15.32, 3.88, -1.11)],
		"marks": [Vector3(-14.29, 3.88, -0.43), Vector3(-13.61, 3.88, -3.41), Vector3(-10.58, 3.88, -3.2), Vector3(-16.91, 3.88, -0.62)],
	},
}
