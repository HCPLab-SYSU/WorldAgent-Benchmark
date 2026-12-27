import { clickFilmTool } from './filmTools.mjs'
import {chromium} from 'playwright-core'
import assert from 'node:assert/strict'

const browser=await chromium.launch(process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH} : {channel:'chrome'})
const page=await browser.newPage({viewport:{width:1600,height:900}})
const errors=[]
page.on('pageerror',e=>errors.push(String(e)))
page.on('console',m=>{if(m.type()==='error')errors.push(m.text())})
const frame=()=>page.evaluate(()=>new Promise(done=>requestAnimationFrame(()=>requestAnimationFrame(()=>done(true)))))
const width=()=>page.evaluate(()=>document.querySelector('#sea').width)
async function choose(name){
  await page.keyboard.press('g')
  await page.locator('#popover button').filter({hasText:name}).click()
  await frame()
}
try{
  await page.context().setOffline(true)
  await page.goto(new URL('../dist/Mist-Harbor.html?inspect=1&lang=zh&place=market',import.meta.url).href)
  await page.waitForFunction(()=>window.harbor)
  const native=await width()
  await choose('精细')
  assert.ok(await width()>native)
  await choose('流畅')
  assert.ok(await width()<native)
  await choose('自动平衡')
  assert.equal(await width(),native)
  // Cut the pump house for an interior view, then back away. Both
  // surfaces must still be submitted to the depth pass throughout.
  const screens=await page.evaluate(()=>{
    const {world,film}=window.harbor
    const c=world.camera,original=c.director,V=c.target.constructor
    const f=film.sample(1.7)
    const layers=['Riverside brickwork','Dryer lantern and furnaces'].map(
      part=>world.scene.getObjectByName('Evaporator hall / '+part))
    try{
      c.resume()
      return [[-52,12,1],[-52,9,-2],[-52,10,-4]].map(eye=>{
        c.director=()=>({name:'Pump room',eye:new V(...eye),aim:new V(-49,4,-13),fov:51})
        world.render(f,0,false)
        return layers.map(mesh=>({depth:mesh.visible&&mesh.castShadow,opacity:mesh.material.opacity}))
      })
    }finally{
      c.director=original
      c.observe('market')
    }
  })
  assert(screens.flat().every(screen=>screen.depth))
  assert(screens[0].every(screen=>screen.opacity===1))
  assert(screens[1].every(screen=>screen.opacity>0&&screen.opacity<1))
  assert(screens[2].every(screen=>screen.opacity===0))
  const bar=await page.locator('#time').boundingBox()
  await page.mouse.move(bar.x+3,bar.y+bar.height/2)
  await page.mouse.down()
  await page.mouse.move(bar.x+bar.width*.93,bar.y+bar.height/2,{steps:35})
  const during=await page.evaluate(()=>[window.harbor.player.seeking,window.harbor.player.frame.chapterIndex,document.querySelector('#heading').textContent])
  assert.deepEqual(during,[true,3,await page.evaluate(()=>window.harbor.film.chapters[0].title)])
  await page.mouse.up()
  await frame()
  assert(await page.evaluate(()=>!window.harbor.player.seeking&&document.querySelector('#heading').textContent===window.harbor.film.chapters[3].title))
  await clickFilmTool(page,'reset')
  await frame()
  // Synthetic pressure keeps this assertion independent of the test GPU.
  const levels=await page.evaluate(()=>{
    const {world}=window.harbor
    const series=[]
    for(const [count,dt] of [[1,.12],[20,.035],[24,.037],[310,.017],[310,.017]]){
      for(let i=0;i<count;i++)world.pace(dt)
      series.push(world.level)
    }
    return series
  })
  assert.deepEqual(levels,[0,1,2,1,0])
  await page.locator('#mode-walk').click()
  await page.waitForFunction(()=>window.harbor.player.frame.time>.1)
  const before=await page.evaluate(()=>{
    const {world,player}=window.harbor
    const gl=world.renderer.getContext(), ext=gl.getExtension('WEBGL_lose_context')
    if(!ext)throw Error('WebGL context loss simulation unavailable')
    const at=world.walk.body.position.toArray(),t=player.frame.time
    gl.canvas.addEventListener('webglcontextlost',()=>setTimeout(()=>ext.restoreContext(),300),{once:true})
    ext.loseContext()
    return {at,t}
  })
  await page.locator('#retry').filter({hasText:'按原画质恢复'}).click()
  await page.waitForFunction(()=>window.harbor.world.quality==='auto'&&document.querySelector('#loader').hidden)
  const after=await page.evaluate(()=>{
    const {world,player}=window.harbor
    return {at:world.walk.body.position.toArray(),time:player.frame.time,mode:world.camera.mode,playing:player.playing}
  })
  assert.deepEqual(after.at,before.at)
  assert.equal(after.mode,'walk')
  assert.ok(!after.playing&&Math.abs(after.time-before.t)<.1)
  await page.locator('#walkResume').click()
  await page.waitForFunction(t=>window.harbor.player.frame.time>t+.1,after.time)
  await choose('精细')
  await page.keyboard.press('Digit3')
  await frame()
  assert.equal(await page.evaluate(()=>window.harbor.world.camera.mode),'cinematic')
  assert.deepEqual(errors,[])
  console.log('室内切镜投影、画质切换、持续压力降档与恢复、WebGL 连接恢复、回放继续和返回电影均通过。')
}finally{await browser.close()}
