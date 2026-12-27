import { type Bench, type Vec, type Finish, cos, sin, half, TWO, tex } from './workshop'

// 采用已有的粗糙微孔表面，避免金黄色表皮被自动归类为黄铜。
export const rind = (tone: number): Finish => tex(105, tone)
const crust = rind(0xb95b23), toasted = rind(0x8f411d), crumb = rind(0xffdc9a)

// 椭圆面包在底部压平。割口、切面和每一片的面包芯共用同一轮廓。
const count = 20
function contour(x: number, i: number, r = 1): Vec {
  const a = (i * TWO) / count
  const t = r * (1 + 0.024 * sin(3 * a) + 0.017 * cos(5 * a))
  return [x, Math.max(0, 0.055 + t * 0.081 * cos(a)), 0.091 * t * sin(a)]
}

function surface(b: Bench, left: Vec[], right: Vec[], finish: (i: number) => Finish) {
  for (let i = 0; i < count; i++) {
    const j = (i + 1) % count
    b.face(left[i], left[j], right[j], right[i], finish(i))
  }
}
const loop = (x: number, r = 1) => Array.from({length: count}, (_, i) => contour(x, i, r))

function cut(b: Bench, x: number, side: number, seed: number) {
  const core = loop(x, 0.88)
  for (const p of core) p[1] = Math.max(0.006, p[1])
  const rim = loop(x)
  surface(b, side > 0 ? rim : core, side > 0 ? core : rim, () => crust)
  for (let i = 0; i < count; i += 2) {
    const end = core[(i + 2) % count]
    b.face([x, 0.055, 0], side > 0 ? core[i] : end, core[i+1], side > 0 ? end : core[i], crumb)
  }
  for (let i = 1; i <= 14; i++) {
    const a = i * 2.399 + seed
    const r = 0.016 * Math.sqrt(i)
    const size = 0.0016 + 0.0021 * (1 + cos(a * 3)) / 2
    b.group(x + side * 0.00065, 0.061 + 0.8 * r * sin(a), r * cos(a), side * half, () =>
      b.disk(0, 0, 0, size, rind(i % 3 ? 0xd8a464 : 0xe9ba71), 0, 5))
  }
}
export function bread(b: Bench, sliced = false) {
  let ring = loop(-0.19, 0.001)
  function band(next: Vec[], color: Finish) {
    surface(b, ring, next, i => i < 4 || i >= count - 4 ? color : i < 7 || i >= count - 7 ? crust : toasted)
    ring = next
  }
  band(loop(-0.181, 0.55), toasted)
  band(loop(-0.152, 0.93), crust)
  for (const x of sliced ? [-0.098, 0.003] : [-0.098, 0, 0.098]) {
    for (const [d, h, tone] of [[-0.021, 1, 0xc76a2c], [-0.013, 1.04, 0xe19848], [0, 0.93, 0xfdc474],
      [0.009, 1.021, 0x9f4419], [0.021, 1, 0xcb6321]]) {
      const row = loop(x)
      row.forEach((p,i) => {
        const bulge = Math.max(0, cos(i * TWO / count))
        p[0] += d * (0.42 + 0.58 * bulge) + p[2] * 0.26
        p[1] *= 1 + (h - 1) * bulge
      })
      band(row, rind(tone))
    }
  }
  if (sliced) {
    band(loop(0.075), crust)
    cut(b, 0.075, 1, 0)
  } else {
    band(loop(0.152, 0.93), crust)
    band(loop(0.181, 0.55), crust)
    band(loop(0.19, 0.001), toasted)
  }
}

export function breadSlices(b: Bench) {
  // 切片由立到斜，右端一片露出完整断面。绕下沿倾倒时最低点始终落在案板上。
  for (let i = 0; i < 4; i++) {
    const tilt = [0.15, 0.28, 0.46, 1.16][i]
    b.group(0.036 * i, 0.013 * sin(tilt), 0.009 * sin(2 * i), 0.025 * i, () => {
      surface(b, loop(-0.013), loop(0.013), j => j > 5 && j < 15 ? toasted : crust)
      for (const side of [-1, 1]) cut(b, side * 0.013, side, i + side)
    }, 0, -tilt)
  }
}
