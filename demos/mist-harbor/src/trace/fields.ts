import { en } from '../locale.ts'
/** Small decoders shared by the two supported on-disk formats. */
export type Fields = Record<string, unknown>

export function verify(test: unknown, message: string): asserts test {
  if (!test) throw new Error((en ? `Cannot load Mist Harbor replay. ${message}.` : `雾港回放无法载入。${message}。`))
}

export function fields(input: unknown, name: string): Fields {
  verify(input !== null && typeof input === 'object' && !Array.isArray(input), (en ? `Missing or invalid ${name}` : `缺少有效的${name}`))
  return input as Fields
}

export function array(input: unknown, name: string): unknown[] {
  verify(Array.isArray(input), (en ? `Expected a list for ${name}` : `${name}应为列表`))
  return input
}

export function label(input: unknown, name: string): string {
  verify(typeof input === 'string' && input.trim().length, (en ? `Missing ${name}` : `缺少${name}`))
  return input
}

export function identifier(input: unknown, name: string): string {
  const id = label(input, name)
  verify(!Object.hasOwn(Object.prototype, id) && id !== 'prototype', (en ? `Invalid ${name}` : `${name}无效`))
  return id
}

export function amount(input: unknown, name: string): number {
  verify(typeof input === 'number' && Number.isFinite(input) && input >= 0, (en ? `Expected a finite nonnegative number for ${name}` : `${name}必须是非负有限数`))
  return input
}

/** JSON objects can have different key orders in exports from different tools. */
export function matches(left: unknown, right: unknown): boolean {
  if (left === right) return true
  if (left == null || right == null || typeof left !== 'object' || typeof right !== 'object') return false
  if (Array.isArray(left) !== Array.isArray(right) || Object.keys(left).length !== Object.keys(right).length) return false
  for (const [name, value] of Object.entries(left)) {
    if (!Object.hasOwn(right, name) || !matches(value, Reflect.get(right, name))) return false
  }
  return true
}

export function immutable<T>(data: T): T {
  if (typeof data === 'object' && data && !Object.isFrozen(data)) {
    Object.freeze(data)
    Object.values(data).forEach(immutable)
  }
  return data
}
