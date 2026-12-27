import assert from 'node:assert/strict'
import {chromium} from 'playwright-core'
import {readFile,mkdir} from 'node:fs/promises'
import {fileURLToPath} from 'node:url'

// Exercise only the software renderer. An unavailable backend must stop
// before scene construction, never fall back to a hardware stress test.
const launcher=await readFile(new URL('../dist/Mist-Harbor-CPU.cmd',import.meta.url),'utf8')
const args=launcher.match(/--[\w-]+(?:=[\w-]+)?/g).filter(x=>!['--app','--user-data-dir'].includes(x))
assert(args.includes('--use-angle=swiftshader'))
const url=new URL('../dist/Mist-Harbor.html'+launcher.match(/\?renderer=[^"]+/)[0],import.meta.url)
url.searchParams.set('inspect','1')
url.searchParams.set('lang','zh')
const dir=new URL('../.work/launch/',import.meta.url)
await mkdir(dir,{recursive:true})
const browser=await chromium.launch({channel:'chrome',chromiumSandbox:true,ignoreDefaultArgs:['--enable-unsafe-swiftshader'],args})
try{
  const context=await browser.newContext({viewport:{width:960,height:540},offline:true})
  const errors=[]
  context.on('weberror',e=>errors.push(e.error().message))
  await context.addInitScript(()=>{
    window.boot={contexts:0,workers:0,frames:0}
    const get=HTMLCanvasElement.prototype.getContext
    HTMLCanvasElement.prototype.getContext=function(kind,...args){
      if(kind.startsWith('webgl'))window.boot.contexts++
      return get.call(this,kind,...args)
    }
    window.Worker=class extends Worker{constructor(...args){window.boot.workers++;super(...args)}}
    const fence=WebGL2RenderingContext.prototype.fenceSync
    WebGL2RenderingContext.prototype.fenceSync=function(...args){
      window.boot.frames++
      return fence.apply(this,args)
    }
  })
  const page=await context.newPage()
  page.on('console',m=>{if(m.type()==='error')errors.push(m.text())})
  // The software-only launcher must reject an unknown backend before
  // decoding any assets, even though there is no interstitial to click.
  const blocked=await context.newPage()
  await blocked.addInitScript(()=>WebGL2RenderingContext.prototype.getExtension=()=>null)
  await blocked.goto(url.href)
  await blocked.locator('#retry').waitFor()
  assert.match(await blocked.locator('#loadDetail').textContent(),/SwiftShader/)
  assert.equal(await blocked.evaluate(()=>window.boot.workers),0)
  await blocked.close()
  await page.goto(url.href)
  await page.waitForFunction(()=>window.harbor||!document.querySelector('#retry').hidden,undefined,{timeout:90000})
  assert(await page.evaluate(()=>!!window.harbor),await page.locator('#loadDetail').textContent()+errors.join())
  const state=()=>page.evaluate(()=>{
    const {world,player}=window.harbor,gl=world.renderer.getContext()
    return {device:gl.getParameter(gl.getExtension('WEBGL_debug_renderer_info').UNMASKED_RENDERER_WEBGL),
      quality:world.quality,level:world.level,shadow:world.scene.children.find(o=>o.isDirectionalLight).shadow.mapSize.x,
      mode:world.camera.mode,time:player.frame.time,frames:window.boot.frames,position:world.walk.body.position.toArray()}
  })
  const before=await state()
  console.log(before)
  assert.match(before.device,/SwiftShader/)
  assert.equal(before.quality,'native')
  assert.equal(before.level,0)
  assert.equal(before.shadow,3072)
  assert.equal(before.frames,2)
  assert.equal(before.mode,'walk')
  assert.equal(await page.evaluate(()=>window.harbor.lightMode.active),'full')
  await page.waitForTimeout(700)
  assert.deepEqual(await state(),before)
  await page.screenshot({path:fileURLToPath(new URL('first.jpg',dir))})
  await page.keyboard.press('t')
  await page.locator('#remark').waitFor()
  assert.match(await page.locator('#remark b').textContent(),/陈见山/)
  await page.keyboard.press('g')
  await page.getByRole('button',{name:'基础光照',exact:true}).click()
  await page.waitForFunction(()=>window.harbor.lightMode.active==='base')
  await page.keyboard.press('g')
  await page.getByRole('button',{name:'HDR + 间接光',exact:true}).click()
  await page.waitForFunction(()=>window.harbor.lightMode.active==='full')
  await page.waitForTimeout(900)
  // Opening a second tab must immediately start the ordinary film path.
  // Intercept its context request so two scenes need not be allocated.
  const duplicate=await context.newPage()
  await duplicate.addInitScript(()=>{
    const get=HTMLCanvasElement.prototype.getContext
    HTMLCanvasElement.prototype.getContext=function(kind,...args){
      if(kind==='webgl2'){window.requested3D=true;return null}
      return get.call(this,kind,...args)
    }
  })
  await duplicate.goto(new URL('../dist/Mist-Harbor.html',import.meta.url).href)
  await duplicate.locator('#retry').waitFor()
  assert(await duplicate.evaluate(()=>window.requested3D))
  assert.match(await duplicate.locator('#loadDetail').textContent(),/WebGL 2/)
  assert(await duplicate.locator('#openFilm').isHidden())
  await duplicate.close()
  await page.bringToFront()
  const preLoss=await state()
  await page.evaluate(()=>{
    const gl=window.harbor.world.renderer.getContext()
    const ext=gl.getExtension('WEBGL_lose_context')
    gl.canvas.addEventListener('webglcontextlost',()=>setTimeout(()=>ext.restoreContext(),300),{once:true})
    ext.loseContext()
  })
  const resume=page.locator('#retry').filter({hasText:'按原画质恢复'})
  await resume.waitFor()
  await page.waitForTimeout(400)
  assert.equal(await page.evaluate(()=>window.boot.frames),preLoss.frames)
  await resume.click()
  await page.locator('#loader').waitFor({state:'hidden',timeout:60000})
  const after=await state()
  assert.deepEqual({...after,frames:before.frames},before)
  // Simulate a busy GPU at the fence, without placing any actual load
  // on it. Even repeated key and pointer events must wait for admission.
  await page.evaluate(()=>{
    const {world}=window.harbor
    const gl=world.renderer.getContext()
    window.signal=gl.clientWaitSync.bind(gl)
    gl.clientWaitSync=()=>gl.TIMEOUT_EXPIRED
    world.queue.submit()
    for(let i=0;i<50;i++)world.pace(.06)
  })
  await page.keyboard.press('p')
  await page.mouse.wheel(0,110)
  await page.waitForTimeout(250)
  const blockedFrame=await state()
  assert.equal(blockedFrame.frames,after.frames+1)
  assert.equal(blockedFrame.level,0)
  await page.evaluate(()=>window.harbor.world.renderer.getContext().clientWaitSync=window.signal)
  await page.keyboard.press('3')
  await page.locator('#reel').waitFor()
  assert.equal((await state()).mode,'cinematic')
  await page.keyboard.press('Space')
  await page.waitForFunction(()=>window.harbor.player.frame.time>0)
  await page.keyboard.press('Space')
  assert.equal(await page.evaluate(()=>window.harbor.player.playing),false)
  assert.deepEqual(errors,[])
  console.log('Direct 3D startup, concurrent tab entry, CPU backend, idle, manual recovery and return to film verified.')
}finally{await browser.close()}
