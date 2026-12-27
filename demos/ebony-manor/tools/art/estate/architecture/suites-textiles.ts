import { BufferGeometry, Float32BufferAttribute } from 'three'
import { type Bench, type Vec, type Finish, pi, sin, cos, bronze, gold, brass, wood } from './workshop'

// 用共享顶点缝合布面，接缝两边的法线连续。纹样按整幅布展开，弯折处不重置 UV。
export function fabric(b: Bench, nx: number, ny: number, point: (u: number, v: number) => Vec, material: Finish) {
  const positions: number[] = [], uv: number[] = [], indices: number[] = []
  for (let j = 0; j <= ny; j++) {
    for (let i = 0; i <= nx; i++) {
      positions.push(...point(i / nx, j / ny))
      uv.push(i / nx, j / ny)
      if (i && j) {
        const k = j * (nx + 1) + i
        indices.push(k - nx - 2, k - nx - 1, k, k, k - 1, k - nx - 2)
      }
    }
  }
  const mesh = new BufferGeometry()
  mesh.setAttribute('position', new Float32BufferAttribute(positions, 3))
  mesh.setAttribute('uv', new Float32BufferAttribute(uv, 2))
  mesh.setIndex(indices)
  mesh.computeVertexNormals()
  b.add(mesh, 0, 0, 0, 1, 1, 1, material)
}

// 流苏边毯沿一条截面线铺过软垫，再顺着垫边垂落。两条经向饰带和穗头随布面起伏。
export function fringedThrow(b: Bench, width: number, section: [number, number][], color: number, trim: number) {
  const edge = section.length - 1
  const cloth = (u: number, v: number): Vec => {
    const [h, z] = section[Math.round(v * edge)]
    const fall = Math.max(0, (section[0][0] - h) / (section[0][0] - section[edge][0]))
    const ripple = Math.min(1, 4 * v) * (cos(9 * pi * u + 1.6 * v) + 0.49 * sin(17 * pi * u - v))
    return [
      (u - 0.5) * width + 0.016 * sin(v * 3.7),
      h + 0.006 * ripple + fall * (0.028 * sin(5 * u) - 0.013 * u),
      z + 0.014 * fall * ripple + 0.008 * v * cos(4 * u)
    ]
  }
  const bands = [0, 0.045, 0.068, 0.101, 0.114, 0.886, 0.899, 0.932, 0.955, 1]
  for (let j = 1; j < bands.length; j++) {
    const left = bands[j - 1], span = bands[j] - left
    fabric(b, Math.ceil(span * 32), edge, (u, v) => cloth(left + span * (1 - u), v), j % 2 ? color : trim)
  }
  const count = Math.round(width / 0.023)
  for (let i = 0; i < count; i++) {
    const [x, h, z] = cloth((i + 0.5) / count, 1)
    b.bar([x, h, z], [x + 0.009 * cos(i), h - 0.048 - 0.01 * sin(i), z + 0.009], 0.006, trim, 0.003, 4)
  }
}

// 西翼书房用酒红丝绒，客房各取一色。工作间保留平直短帘头，给彩窗让光。
const schemes: Record<string, [number, number, number, number]> = {
  study: [0x781f32, 0xae7542, 1, 0.35],
  writer: [0x355141, 0xae7542, 2, 0.24],
  merchant: [0x832b37, 0xae7542, 3, 0.32],
  maid: [0x69425c, 0xebe1c6, 5, 0.095],
  doctor: [0x255765, 0xebe1c6, 0, 0],
  butler: [0x355141, 0xebe1c6, 0, 0]
}

export function suiteCurtains(b: Bench, width: number, top: number) {
  const scheme = schemes[b.part.room]
  if (!scheme) return false
  const [velvet, ribbon, loops, drop] = scheme
  const y = top + 0.13, span = width + 0.704
  const ornate = drop > 0.15
  // 木帘盒收住帘头。两侧的回边接回墙面，靠窗仰视可看到底板。
  b.box(0, y + 0.036, 0.29, span, 0.082, 0.403, wood(0xb49174))
  b.box(0, y + 0.022, 0.491, span + 0.038, 0.135, 0.071, wood(0xb58a72))
  b.box(0, y + 0.091, 0.478, span + 0.096, 0.032, 0.152, bronze)
  b.box(0, y - 0.034, 0.53, span + 0.044, 0.016, 0.016, gold)
  for (const sign of [-1, 1]) {
    b.box(sign * (span / 2 - 0.014), y, 0.276, 0.052, 0.104, 0.362, wood())
    const x = width / 2 + 0.084
    // 帘褶在束带处收拢，向下散开，下摆与地板之间留空。
    const curtain = (u: number, v: number): Vec => {
      const h = 0.088 + (y - 0.088) * v
      const rise = Math.max(0, (h - 1.32) / (y - 1.32))
      const fall = Math.max(0, (1.32 - h) / 1.24)
      const ease = Math.sqrt(0.018 + rise + fall * fall) - 0.134
      const theta = u * pi * 10 + 0.63 * sin(u * 9 + sign + v * 2) + 0.61 * v
      // 窗台前沿在墙前 0.358 米，帘布搭过台面后自然垂下，靠墙的褶底不能穿入铜条。
      const depth = 0.325 + (0.031 + 0.038 * ease) * sin(theta) + 0.012 * cos(u * 13 + v * 6)
      const ledge = Math.min(1, Math.max(0, (1.186 - h) / 0.276))
      return [
        sign * (x - 0.19 * rise - 0.034 * fall + (u - 0.5) * (0.302 + ease * 0.439)),
        h + (0.016 * cos(theta) + 0.013 * sin(9 * u)) * fall,
        depth + ledge * (0.402 + 0.035 * sin(theta) - depth)
      ]
    }
    // 左右窗帘镜像时同步翻转参数方向，保证朝向房间的面片法线一致。
    const across = (u: number) => sign < 0 ? 1 - u : u
    fabric(b, 35, 13, (u, v) => curtain(across(u), v), velvet)
    fabric(b, 1, 13, (u, v) => curtain((across(u) - 1) * 0.054, v), ribbon)
    const belt = (u: number, v: number): Vec => [
      sign * (x - 0.185 * cos(pi * u)),
      1.323 - 0.043 * sin(pi * u) + 0.084 * v,
      0.274 + 0.172 * sin(pi * u)
    ]
    fabric(b, 14, 1, (u, v) => belt(across(u), v), ribbon)
    for (const v of [0, 1]) b.cable(Array.from({ length: 9 }, (_, i) => belt(i / 8, v)), 0.008, bronze, 12)
    if (ornate) {
      const tx = sign * (x - 0.118)
      b.cable([belt(0.34, 0.58), [tx, 1.263, 0.443], [tx, 1.129, 0.445]], 0.01, gold, 5)
      b.orb(tx, 1.125, 0.445, 0.031, 0.04, 0.031, brass, 7)
      b.cyl(tx, 1.024, 0.445, 0.054, 0.154, ribbon, 0.018, 10)
    }
  }
  // 同一裁片连续跨过各个扇形，弧形底边顺着织物走向压一圈嵌带。
  const pelmet = (u: number, v: number): Vec => {
    const bow = Math.abs(sin(pi * loops * u))
    const fold = sin(48 * pi * u)
    return [(u - 0.5) * span, y - (0.136 + drop * bow) * (1 - v),
      0.452 + 0.014 * fold + 0.048 * bow * (1 - v) + (ornate ? 0.024 * sin(v * pi * 5) * bow : 0)]
  }
  fabric(b, 72, ornate ? 10 : 1, pelmet, velvet)
  fabric(b, 72, 1, (u, v) => {
    const [x, h, z] = pelmet(u, 0)
    return [x, h - 0.03 * (1 - v), z]
  }, ribbon)
  return true
}
