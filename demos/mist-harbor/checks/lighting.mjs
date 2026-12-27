import {chromium} from 'playwright-core'
import {mkdir,writeFile,copyFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
const dest=new URL('../.work/light/',import.meta.url)
await mkdir(dest,{recursive:true})
const errors=[]
const browser=await chromium.launch({channel:'chrome',chromiumSandbox:true,ignoreDefaultArgs:['--enable-unsafe-swiftshader'],
  args:['--use-gl=angle','--use-angle=swiftshader','--disable-gpu-compositing','--disable-gpu-rasterization']})
const page=await browser.newPage({offline:true,viewport:{width:960,height:540}})
page.on('pageerror',e=>{console.log(e.message);errors.push(e.message)})
page.on('console',e=>{if(e.type()==='error'){console.log(e.text().slice(0,700));errors.push(e.text())}})
const views=[
  ['harbour',[-106,5,-22],[-210,5,64],36,0],
  ['street',[-168,8.3,83],[-177,9,94],51,1.2],
  ['pumps',[-51,6.4,-8],[-49,4,-13],57,1.7],
  ['ward',[58,5.43,33.3],[55.8,4.85,41.44],58,21],
  ['office',[-62.8,5.36,23.75],[-61.5,4.25,20.7],62,1.3],
]
try{
  await page.goto(new URL('../dist/Mist-Harbor.html?renderer=cpu&lighting=full&inspect=1',import.meta.url).href)
  await page.waitForFunction(()=>window.harbor||!document.querySelector('#retry').hidden,undefined,{timeout:90000})
  assert(await page.evaluate(()=>!!window.harbor),errors.join())
  await page.keyboard.press('b')
  await page.waitForFunction(()=>window.harbor.world.renderer.domElement.width===960&&window.harbor.world.queue.available())
  const summary=await page.evaluate(()=>{
    const {world,lightMode}=window.harbor,gl=world.renderer.getContext()
    return {device:gl.getParameter(gl.getExtension('WEBGL_debug_renderer_info').UNMASKED_RENDERER_WEBGL),
      float:lightMode.capable,samples:Array.from(gl.getInternalformatParameter(gl.RENDERBUFFER,gl.RGBA16F,gl.SAMPLES))}
  })
  console.log(summary)
  assert.match(summary.device,/SwiftShader/)
  assert(summary.float)
  const metrics=[]
  for(const [name,eye,aim,fov,time] of views){
    for(const mode of ['base','hdr','gi','strong','full']){
      const result=await page.evaluate(async ({mode,eye,aim,fov,time})=>{
        const {world,lightMode,player}=window.harbor
        const c=world.camera,V=c.target.constructor
        lightMode.set(mode)
        player.seek(time)
        c.director=()=>({name:'试光',eye:new V(...eye),aim:new V(...aim),fov})
        world.render(player.frame,0,false)
        const gl=world.renderer.getContext()
        const pixels=new Uint8Array(960*540*4)
        gl.readPixels(0,0,960,540,gl.RGBA,gl.UNSIGNED_BYTE,pixels)
        const frame=gl.canvas.toDataURL('image/webp',.96)
        await world.queue.drain()
        const hist=new Uint32Array(256)
        let clip=0,black=0
        for(let i=0;i<pixels.length;i+=4){
          const r=pixels[i],g=pixels[i+1],b=pixels[i+2]
          const y=Math.round(.213*r+.715*g+.072*b)
          hist[y]++
          if(Math.max(r,g,b)>=254)clip++
          if(y<32)black++
        }
        function percentile(f){
          let n=0
          for(let i=0;i<hist.length;i++)if((n+=hist[i])>=960*540*f)return i
        }
        return {frame,clip,black,lo:percentile(.1),mid:percentile(.5),hi:percentile(.99),time:player.frame.time,eye:c.view.position.toArray()}
      },{mode,eye,aim,time,fov})
      assert.deepEqual(result.eye,eye)
      assert.equal(result.time,time)
      await writeFile(new URL(name+'-'+mode+'.webp',dest),Buffer.from(result.frame.split(',')[1],'base64'))
      metrics.push({name,mode,clip:result.clip,black:result.black,p10:result.lo,median:result.mid,p99:result.hi})
    }
    console.log(name,metrics.slice(-5).map(m=>[m.mode,m.clip,m.p10,m.median,m.p99]))
  }
  assert.deepEqual(errors,[])
  await copyFile(new URL('lighting.html',import.meta.url),new URL('Lighting.html',dest))
  await copyFile(new URL('../dist/Mist-Harbor.html',import.meta.url),new URL('Mist-Harbor.html',dest))
  await copyFile(new URL('../dist/Mist-Harbor-CPU.cmd',import.meta.url),new URL('Mist-Harbor-CPU.cmd',dest))
  await writeFile(new URL('results.json',dest),JSON.stringify({summary,metrics},null,2))
}finally{await browser.close()}
