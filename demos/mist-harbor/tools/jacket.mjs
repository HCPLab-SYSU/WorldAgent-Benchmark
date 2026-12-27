// Render the book jacket from a dedicated camera in the actual harbour.
// Like the startup check, this only accepts a verified software renderer.
import { chromium } from 'playwright-core'
import { mkdir, writeFile } from 'node:fs/promises'
import { fileURLToPath } from 'node:url'
import assert from 'node:assert/strict'
const browser=await chromium.launch({channel:'chrome',chromiumSandbox:true,
  ignoreDefaultArgs:['--enable-unsafe-swiftshader'],
  args:['--use-gl=angle','--use-angle=swiftshader','--disable-gpu-compositing','--disable-gpu-rasterization']})
const dir=new URL('../.work/proofs/',import.meta.url)
await mkdir(dir,{recursive:true})
const review=process.argv.includes('--review')
try{
  const page=await browser.newPage({offline:true,viewport:{width:review?1088:1920,height:review?612:1080}})
  const errors=[]
  page.on('pageerror',e=>errors.push(e.message))
  page.on('console',e=>{if(e.type()==='error')errors.push(e.text().slice(0,540))})
  await page.goto(new URL('../dist/Mist-Harbor.html?renderer=cpu&inspect=1',import.meta.url).href)
  await page.waitForFunction(()=>window.harbor||!document.querySelector('#retry').hidden,undefined,{timeout:80000})
  assert(await page.evaluate(()=>!!window.harbor),errors.join())
  await page.keyboard.press('b')
  await page.waitForFunction(()=>document.querySelector('#sea').clientWidth===innerWidth&&window.harbor.world.queue.available())
  const views=[
    ['jacket',[-106,4.55,-22],[-196,10,71],38,0],
    ['harbour',[-106,5,-22],[-210,5,64],36,0],
    ['alley',[-168,8.3,83],[-177,9,94],51,1.2],
    ['headland',[1.8,14.45,16.1],[17.4,14.18,18.9],48,10],
    ['sunrise',[-56,5,19],[-168,13,48],38,0],
    ['orchard',[-186,9.3,88],[-202,10,105],50,2],
  ]
  for(const [name,eye,aim,fov,time] of review?views:views.slice(0,1)){
    const result=await page.evaluate(async ({eye,aim,fov,time})=>{
      const {world,player}=window.harbor
      const camera=world.camera,V=camera.target.constructor
      camera.director=()=>({name:'雾港',eye:new V(...eye),aim:new V(...aim),fov})
      player.seek(time)
      world.render(player.frame,0,false)
      const artwork=document.querySelector('#sea').toDataURL('image/webp',.94)
      await world.queue.drain()
      return artwork
    },{eye,aim,fov,time})
    await writeFile(new URL(name+'.webp',dir),Buffer.from(result.split(',')[1],'base64'))
    console.log(name)
  }
  assert.deepEqual(errors,[])
  console.log(fileURLToPath(dir))
}finally{await browser.close()}
