import {Scene} from 'three'
import {createTerrain} from '../src/terrain.ts'
import {createPaths} from '../src/paths.ts'
import {createBuildings} from '../src/buildings.ts'
import {createWaterworks} from '../src/waterworks.ts'
import {createLife} from '../src/life.ts'
import {createWaterfront} from '../src/waterfront.ts'
import {walkingSurface} from '../src/visitor/surface.ts'

// 跟随 createWorld 的顺序，先建街区和泊位，再为旅人和剧情角色取同一份静态碰撞面。
export async function townSurface(inspect){
  const scene=new Scene()
  for(const create of [createTerrain,createPaths,createWaterworks,createLife,createBuildings,createWaterfront]){
    create(scene)
  }
  inspect?.(scene)
  const surface=walkingSurface(scene)
  await surface.prepare()
  return surface
}
