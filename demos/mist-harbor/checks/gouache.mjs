import {chromium} from 'playwright-core'
import {copyFile,mkdir,writeFile} from 'node:fs/promises'
import {fileURLToPath} from 'node:url'
import assert from 'node:assert/strict'

const dir=new URL('../.work/folio/',import.meta.url)
await mkdir(dir,{recursive:true})
const browser=await chromium.launch(process.env.CHROME_PATH?{executablePath:process.env.CHROME_PATH}:{channel:'chrome'})
const page=await browser.newPage({viewport:{width:1440,height:810}})
const errors=[]
page.on('console',m=>{if(m.type()==='error')errors.push(m.text())})
page.on('pageerror',e=>errors.push(e.message))

// Resolve the two paints in one task so that even a paused traveller's
// idle motion is identical. Render at dt=0, without the DOM controls.
async function pair(name,time,index){
  const {a,b,restored,pose}=await page.evaluate(({time,index})=>{
    const {world,player}=window.harbor
    if(index!==undefined&&!world.walk.arrive(index))throw Error('No landing')
    player.seek(time)
    const camera=world.camera
    const render=()=>{
      world.render(player.frame,0,player.individual)
      return document.querySelector('#sea').toDataURL('image/jpeg',.96)
    }
    const toggle=()=>document.dispatchEvent(new KeyboardEvent('keydown',{code:'KeyP',key:'p'}))
    render()
    const b=render()
    const eye=camera.view.position.clone()
    toggle()
    const a=render()
    toggle()
    const c=render()
    return {a,b,restored:b===c,pose:eye.equals(camera.view.position)&&player.frame.time===time}
  },{time,index})
  assert(pose,name+' camera or time changed')
  assert(a!==b,name+' shows no change')
  assert(restored,name+' did not restore the same painted frame')
  for(const [id,data] of [['A',a],['B',b]])await writeFile(new URL(name+'-'+id+'.jpg',dir),Buffer.from(data.split(',')[1],'base64'))
}
try{
  await page.context().setOffline(true)
  await page.goto(new URL('../dist/Mist-Harbor.html?inspect=1&study=gouache&mode=walk',import.meta.url).href)
  await page.locator('#walkTools').waitFor()
  for(const [i,name,t] of [[8,'village',8],[0,'street',0],[5,'ridge',10],[3,'dock',7],[1,'square',14],[7,'yard',5],[6,'clinic',18]])await pair(name,t,i)
  await page.keyboard.press('3')
  await page.locator('#reel').waitFor()
  await page.keyboard.press('b')
  await page.waitForFunction(()=>document.querySelector('#sea').width===1440)
  for(const [name,t] of [['port',0],['ship',4.45],['hospital',21]])await pair(name,t)
  assert.deepEqual(errors,[])
  await copyFile(new URL('./compare.html',import.meta.url),new URL('Compare.html',dir))
  await copyFile(new URL('../dist/Mist-Harbor.html',import.meta.url),new URL('Mist-Harbor.html',dir))
  await copyFile(new URL('../dist/Mist-Harbor-CPU.cmd',import.meta.url),new URL('Mist-Harbor-CPU.cmd',dir))
  console.log('Verified 10 reversible shader comparisons with fixed poses and replay time in',fileURLToPath(dir))
}finally{
  if(errors.length)console.error(errors[0])
  await browser.close()
}
