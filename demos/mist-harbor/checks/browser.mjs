import { clickFilmTool } from './filmTools.mjs'
import { chromium } from 'playwright-core'
import { mkdir,readFile } from 'node:fs/promises'
import { fileURLToPath } from 'node:url'
import assert from 'node:assert/strict'
import { fixture } from '../tools/sample.mjs'
const {events}=JSON.parse(await readFile(fixture,'utf8')).trace
const loading=events.findIndex(e=>e.action==='load_cargo_onto_boat')
const entry=events.find(e=>e.action==='navigate_boat'&&e.movements[0].to_cell==='chamber')
const approach=Number((entry.start+(entry.end-entry.start)*.42).toFixed(3))
const received=events.find(e=>e.action==='accept_cargo').end+.2
const root = new URL('../',import.meta.url)
const dir = fileURLToPath(new URL('.work/browser/',root))
await mkdir(dir,{recursive:true})
const browser=await chromium.launch(process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH} : {channel:'chrome'})
const errors=[]
const url=new URL(process.env.ASTRA_URL||new URL('dist/Mist-Harbor.html',root))
url.searchParams.set('inspect','1')
url.searchParams.set('lang','zh')
const slow=process.env.REALTIME==='1'
const width=1440
const page=await browser.newPage({viewport:{width,height:900}})
page.setDefaultTimeout(45000)
page.on('pageerror',e=>errors.push(String(e)))
page.on('console',e=>{if(e.type()==='error') errors.push(e.text())})
if (url.protocol==='file:') {
  page.on('request',req=>{if(req.url().startsWith('http')) errors.push('external '+req.url())})
  await page.context().setOffline(true)
  const html=await readFile(url,'utf8')
  assert(!/<(?:script[^>]+src|link[^>]+stylesheet)/i.test(html))
}
const click=id=>clickFilmTool(page,id)
async function shot(tag) {await page.screenshot({path:dir+'/'+tag+'.jpg',quality:95})}
const settle=()=>page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(()=>resolve(true)))))
const state=()=>page.evaluate(()=>{
  const {player,world}=window.harbor
  const f=player.frame
  return {time:f.time,event:f.eventIndex,chapter:f.chapterIndex,playing:player.playing,
    medic:f.items.medic.holder.id,cargo:f.items.medicine_box.holder.id,received:f.items.medicine_box.state.accepted,
    free:world.camera.free,dir:player.direction,
    scroll:document.querySelector('#article').scrollTop,eye:world.camera.view.position.toArray(),
    pose:world.camera.view.quaternion.toArray(),crate:world.locate('medicine_box').toArray(),launch:world.locate('evac_boat').toArray()}
})
async function seek(value) {
  await page.locator('#time').evaluate((node,v)=>{node.value=String(v);node.dispatchEvent(new Event('input',{bubbles:true}))},value)
  await settle()
}
const holdUntil=async predicate=>page.waitForFunction(predicate)
async function landmark(text) {
  await click('points')
  await page.locator('#popover button').getByText(text,{exact:true}).first().click()
  await settle()
}
try {
  await page.goto(url.href)
  await holdUntil(()=>document.body.dataset.ready==='yes'||!document.querySelector('#retry').hidden)
  assert.equal(await page.getAttribute('body','data-ready'),'yes',errors.join('\n'))
  assert.equal((await state()).event,-1)
  await shot('00-start')
  for(const mode of ['free','orbit','follow','event','cinematic']){
    await click(mode==='cinematic'?'mode':'mode-'+mode)
    await settle()
    assert.equal(await page.evaluate(()=>window.harbor.world.camera.mode),mode)
    assert.equal((await state()).event,-1)
  }
  await page.locator('#rounds button').nth(2).click()
  await settle()
  assert.equal((await state()).chapter,2)
  await click('reset')
  await settle()
  await click('next');await click('next');assert.equal((await state()).event,1)
  await click('prev');assert.equal((await state()).event,0)
  await click('toc')
  await page.locator('#popover button').nth(2).click()
  await settle()
  assert.equal((await state()).event,loading)
  await click('prev');await settle()
  assert.equal((await state()).cargo,'medic')
  assert.equal((await state()).chapter,1)
  await click('next');await settle()
  assert.equal((await state()).cargo,'evac_boat')
  assert.equal((await state()).chapter,2)
  await seek(approach)
  const start=await state()
  assert.equal(start.cargo,'evac_boat');assert.equal(start.medic,'wharf')
  await shot('03-boat')
  await seek(20);await seek(approach)
  assert.deepEqual((await state()).crate,start.crate)
  assert.deepEqual((await state()).launch,start.launch)
  const old=await page.locator('#article').evaluate(a=>{a.scrollTop=153;return a.scrollTop})
  assert(old>0)
  await page.mouse.move(420,353);await page.mouse.down();await page.mouse.move(675,284,{steps:10});await page.mouse.up()
  await settle()
  const manual=await state()
  assert(manual.free)
  assert.equal(manual.time,approach); assert.notDeepEqual(manual.eye,start.eye)
  await landmark('许砚秋 · 医护')
  assert.equal((await state()).time,approach)
  await shot('03-ashore')
  // Orbit while still tethered to a moving subject. Only a pan or a
  // keyboard move releases the lock, including when playback is paused.
  await landmark('避难艇')
  const orbit=()=>page.evaluate(()=>{
    const {camera}=window.harbor.world
    return {mode:camera.mode,id:camera.tracking,target:camera.target.toArray(),
      offset:camera.view.position.clone().sub(camera.target).toArray()}
  })
  const original=await orbit()
  await page.mouse.move(485,365);await page.mouse.down()
  await page.mouse.move(571,410,{steps:5});await page.mouse.up()
  await page.mouse.wheel(0,-125);await settle()
  const moved=await orbit()
  assert.equal(moved.mode,'follow');assert.equal(moved.id,'evac_boat')
  assert.notDeepEqual(moved.offset,original.offset)
  await seek(approach+.45)
  const later=await orbit()
  assert.notDeepEqual(later.target,moved.target)
  for(const [j,v] of later.offset.entries())assert.ok(Math.abs(v-moved.offset[j])<1e-4)
  await page.keyboard.down('w');await settle();await page.keyboard.up('w')
  assert.equal((await orbit()).mode,'free')
  await seek(approach)
  await click('mode');await settle()
  const boatPixel=await page.evaluate(()=>{
    const w=window.harbor.world, r=document.getElementById('sea').getBoundingClientRect()
    const p=w.locate('evac_boat').clone()
    p.y+=1.45;p.project(w.camera.view)
    return [r.x+r.width*(p.x+1)/2,r.y+r.height*(1-p.y)/2]
  })
  await page.mouse.dblclick(...boatPixel);await settle()
  assert.equal((await orbit()).id,'evac_boat')
  await page.mouse.move(430,352);await page.mouse.down({button:'right'})
  await page.mouse.move(508,351,{steps:4});await page.mouse.up({button:'right'})
  await settle()
  assert.equal((await orbit()).mode,'free')
  await click('points')
  await page.locator('#popover [data-landmark="top"]').click();await settle()
  const fromAbove=await orbit()
  await page.mouse.dblclick(412,392);await settle()
  assert.notDeepEqual((await orbit()).target,fromAbove.target)
  assert.equal((await state()).time,approach)
  assert.deepEqual((await state()).crate,start.crate)
  await click('mode');await settle()
  const back=await state()
  assert.deepEqual(back.eye,start.eye);assert.deepEqual(back.pose,start.pose)
  assert.equal(back.scroll,old)
  // Reading positions belong to each chapter, even when time crosses a
  // boundary while the novel is hidden.
  await click('book')
  await page.keyboard.press('BracketRight');await settle()
  await click('book');await settle()
  assert.equal((await state()).chapter,3)
  assert.equal((await state()).scroll,0)
  await click('backChapter');await settle()
  assert.equal((await state()).scroll,old)
  await seek(approach)
  await click('atlas')
  await page.waitForFunction(()=>document.querySelector('.mapCanvas img')?.naturalWidth>0)
  await shot('island')
  await page.getByText('港城',{exact:true}).click()
  await settle();await shot('town')
  const map=await page.locator('.mapCanvas').boundingBox()
  await page.mouse.click(map.x+.65*map.width,map.y+.48*map.height);await settle()
  assert((await state()).free);assert.equal((await state()).time,approach)
  await click('mode')
  for(const [name,file] of [['旧水利设施','old-works'],['钟楼广场','town-hall'],['渔市码头','market'],['全岛','overhead']]){
    await landmark(name); await shot(file)
  }
  await click('mode')
  await click('events')
  assert.equal(await page.locator('.evrow').count(),events.length)
  await page.locator('.evrow').nth(39).click();await settle()
  assert.equal((await state()).event,39)
  await seek(received);await shot('04-transfer')
  assert((await state()).received)
  await click('reverse')
  await page.waitForFunction(t=>window.harbor.player.frame.time<t,received-.06)
  await click('play');assert.equal((await state()).playing,false)
  await click('sound');await click('sound')
  await click('book')
  await settle()
  assert.equal(await page.locator('#novel').isVisible(),false)
  await click('book');await settle()
  await click('import')
  await page.locator('#file').setInputFiles({name:'bad.json',mimeType:'application/json',buffer:Buffer.from('{}')})
  await page.locator('#dialogBody strong').waitFor()
  assert((await state()).time>0)
  // Use the archived input through the native file chooser, distinct from
  // the viewer's compact embedded projection. Import must leave free mode.
  await click('close')
  await click('mode-free')
  await click('import')
  const choosing=page.waitForEvent('filechooser')
  await page.locator('#dialogBody .primary').click()
  await (await choosing).setFiles(fileURLToPath(fixture))
  await page.locator('#dialog').waitFor({state:'hidden'})
  await settle()
  assert.equal((await state()).event,-1)
  assert.equal((await state()).free,false)
  assert.equal(await page.locator('#mode').getAttribute('aria-pressed'),'true')
  assert.equal(await page.locator('#rounds button').count(),4)
  if(!slow) {
    await click('speed')
    await page.getByText('2×',{exact:true}).click()
  }
  await page.evaluate(()=>{
    const chapters=new Set(),shots=new Set()
    const frames=[]
    let last=performance.now(),t=0
    function monitor(now) {
      const app=window.harbor
      if (!app.player.playing&&!app.player.finished) {requestAnimationFrame(monitor);return}
      const current=app.player.frame
      // On a 120/200 Hz display a refresh can present the previous frame.
      // Count only intervals between new replay samples.
      if(current.time===t&&!app.player.finished){requestAnimationFrame(monitor);return}
      if(app.world.camera.mode!=='cinematic')throw new Error('Film camera detached')
      if(!app.world.camera.view.position.toArray().every(Number.isFinite))throw new Error('Invalid camera position')
      shots.add(app.world.camera.label)
      if (current.time<t) throw new Error('Film time regressed')
      if(last)frames.push(now-last)
      last=now
      t=current.time
      chapters.add(current.chapterIndex)
      if(!app.player.finished)requestAnimationFrame(monitor)
      else {
        frames.shift()
        frames.sort((a,b)=>a-b)
        window.filmReport={chapters:[...chapters],shots:[...shots],frames:frames.length,median:frames[Math.floor(frames.length/2)],p95:frames[Math.floor(frames.length*.95)],max:frames.at(-1)}
      }
    }
    requestAnimationFrame(monitor)
  })
  await click('play')
  await page.waitForFunction(()=>window.filmReport,undefined,{timeout:slow?270000:65000})
  const result=await page.evaluate(()=>window.filmReport)
  assert.deepEqual(result.chapters,[0,1,2,3])
  for(const label of ['旧盐港','后甲板','双泵共控室','内港闸 · 越线','内港闸 · 合拢','随水下降','闸室水尺','闸室水道','外湾闸 · 越线','外湾闸 · 合拢','外湾航道','父女会合','药箱上岸','医院药柜','雾港 · 归航'])
    assert.ok(result.shots.includes(label),label)
  const last=await state()
  assert.equal(last.playing,false);assert.equal(last.event,events.length-1);assert.equal(last.cargo,'hospital_cabinet');assert(last.received)
  await shot('05-final')
  await click('play');await holdUntil(()=>window.harbor.player.frame.time<2);await click('play')
  assert.equal((await state()).playing,false)
  for(const [w,h] of [[1280,720],[1024,768],[393,852]]) {
    await page.setViewportSize({width:w,height:h});await settle()
    assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth&&document.querySelector('#sound').getBoundingClientRect().right<=innerWidth))
  }
  assert.deepEqual(errors,[])
  console.log('Offline:',url.protocol==='file:', 'Playback speed',slow?.2:2,'World time',last.time,'render ms', result)
} finally {
  if(errors.length)console.error(errors)
  await browser.close()
}
