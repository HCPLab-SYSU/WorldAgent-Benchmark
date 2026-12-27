import {
  Box3, Frustum, Matrix4, PerspectiveCamera, Plane, SRGBColorSpace,
  Vector2, Vector3, Vector4, WebGLRenderTarget,
  type Object3D, type Scene, type WebGLRenderer,
} from 'three'
import { innerLevel } from '../atlas.ts'
import { sill, westSill } from './current.ts'

const flip = new Matrix4().makeScale(1,-1,1)
const chamber = new Box3(new Vector3(westSill,-.1,-8),new Vector3(sill,2.15,8))
const harbor = new Box3(new Vector3(-426,innerLevel-.12,-109),new Vector3(23,innerLevel+.12,76))
const up = new Vector3(0,1,0)
const direction=new Vector3()

/** A view across a horizontal plane. The handedness of the world reflection
 * is cancelled by a second flip in eye space. Projective texture coordinates
 * take care of the resulting upside-down picture. */
class Reflection {
  readonly map = new WebGLRenderTarget(2,2,{colorSpace:SRGBColorSpace,generateMipmaps:false})
  readonly vp = new Matrix4()
  private readonly eye = new PerspectiveCamera()
  private readonly plane = new Plane()
  private readonly clip = new Vector4()
  private readonly corner = new Vector4()
  private readonly inverse = new Matrix4()

  constructor(name: string) {
    this.map.texture.name = name
    this.eye.name = name
    this.eye.matrixAutoUpdate = false
  }

  capture(renderer: WebGLRenderer, scene: Scene, original: PerspectiveCamera,
          y: number, size: Vector2, quality: number) {
    const eye = this.eye
    eye.layers.mask = original.layers.mask
    eye.near = original.near
    eye.far = original.far
    eye.matrix.copy(flip).setPosition(0,2*y,0).multiply(original.matrixWorld).multiply(flip)
    eye.matrix.decompose(eye.position,eye.quaternion,eye.scale)
    if (eye.position.y >= y-.017) return false
    eye.updateMatrixWorld(true)

    // Overscan a small border so the broken reflection can drift past the
    // screen edge. Only the depth row changes when clipping to the water.
    const P = eye.projectionMatrix.copy(original.projectionMatrix)
    const e = P.elements
    e[0] /= 1.12
    e[5] /= 1.12
    this.plane.set(up,-y+.012).applyMatrix4(eye.matrixWorldInverse)
    const n = this.plane.normal
    this.clip.set(n.x,n.y,n.z,this.plane.constant)
    this.inverse.copy(P).invert()
    this.corner.set(Math.sign(n.x),Math.sign(n.y),1,1).applyMatrix4(this.inverse)
    const diagonal = this.clip.dot(this.corner)
    if (diagonal < .001) return false
    this.clip.multiplyScalar(2/diagonal)
    e[2] = this.clip.x
    e[6] = this.clip.y
    e[10] = this.clip.z + 1
    e[14] = this.clip.w
    eye.projectionMatrixInverse.copy(P).invert()
    this.vp.multiplyMatrices(P,eye.matrixWorldInverse)

    this.map.setSize(Math.max(2,Math.round(size.x*quality)),Math.max(2,Math.round(size.y*quality)))
    renderer.setRenderTarget(this.map)
    renderer.render(scene,eye)
    return true
  }
}

/** The chamber shares the reflection of whichever pool it meets. Capture
 * another plane only when a distinct chamber level is actually visible. */
export function lookingGlass(scene: Scene, renderer: WebGLRenderer, water: Object3D) {
  const sea = new Reflection('Roadstead reflection')
  const inner = new Reflection('Inner harbor reflection')
  const lock = new Reflection('Lock reflection')
  const size = new Vector2()
  const frustum = new Frustum()
  const view = new Matrix4()
  const uniforms = {
    seaView: {value:sea.vp}, seaMap: {value:sea.map.texture},
    harborView: {value:inner.vp}, harborMap: {value:inner.map.texture},
    lockView: {value:lock.vp}, lockMap: {value:lock.map.texture},
    reflectSea: {value:0}, reflectLock: {value:0}, reflectHarbor:{value:0},
  }
  function expose(camera: PerspectiveCamera, level: number, fine:boolean) {
    uniforms.reflectSea.value=0
    uniforms.reflectLock.value=0
    uniforms.reflectHarbor.value=0
    // At chart height the entire visible sea is painted from the depth
    // chart. A high camera looking along the horizon still needs the mirror.
    const down=-camera.getWorldDirection(direction).y
    if(camera.position.y>=333 && down>=.70)return
    const output = renderer.getRenderTarget()
    const face = renderer.getActiveCubeFace(), mip = renderer.getActiveMipmapLevel()
    const xr = renderer.xr.enabled, visible = water.visible, clear = renderer.autoClear
    const shadow = renderer.shadowMap.autoUpdate
    renderer.getDrawingBufferSize(size)
    const scale = fine ? Math.min(.76,1536/Math.max(size.x,size.y)) : Math.min(.5,1024/Math.max(size.x,size.y))
    renderer.xr.enabled = false
    renderer.shadowMap.autoUpdate = false
    renderer.autoClear = true
    water.visible = false
    try {
      const ok = sea.capture(renderer,scene,camera,0,size,scale)
      uniforms.reflectSea.value = Number(ok)
      if (ok && camera.position.y<333) {
        frustum.setFromProjectionMatrix(view.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse))
        const visibleLock=frustum.intersectsBox(chamber)
        const atHarbor=Math.abs(level-innerLevel)<.01
        if (frustum.intersectsBox(harbor) || (atHarbor && visibleLock)) {
          uniforms.reflectHarbor.value = Number(inner.capture(renderer,scene,camera,innerLevel,size,scale*.75))
        }
        if (visibleLock && !atHarbor && level>.01) {
          uniforms.reflectLock.value = Number(lock.capture(renderer,scene,camera,level,size,scale*.75))
        }
      }
    } finally {
      water.visible = visible
      renderer.autoClear = clear
      renderer.shadowMap.autoUpdate = shadow
      renderer.xr.enabled = xr
      renderer.setRenderTarget(output,face,mip)
    }
  }
  return {uniforms, expose, dispose() { sea.map.dispose(); inner.map.dispose(); lock.map.dispose() }}
}
