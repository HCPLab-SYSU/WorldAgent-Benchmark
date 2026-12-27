import assert from 'node:assert/strict'
import {chromium} from 'playwright-core'
import {mkdir} from 'node:fs/promises'
import {fileURLToPath} from 'node:url'
import {cast,guest} from '../src/cast.ts'

const proofs=new URL('../.work/proofs/',import.meta.url)
await mkdir(proofs,{recursive:true})
const browser=await chromium.launch({channel:'chrome',chromiumSandbox:true,args:['--disable-gpu','--disable-webgl']})
try{
  const page=await browser.newPage({viewport:{width:1440,height:810}})
  const errors=[]
  page.on('pageerror',e=>errors.push(e.message))
  await page.addInitScript(()=>{
    const get=HTMLCanvasElement.prototype.getContext
    window.glStarts=0
    HTMLCanvasElement.prototype.getContext=function(id,...rest){
      if(id.includes('webgl'))window.glStarts++
      return get.call(this,id,...rest)
    }
  })
  const click=id=>page.locator('#'+id).click()
  const capture=async name=>page.screenshot({path:fileURLToPath(new URL(name+'.jpg',proofs)),quality:95})
  if(!process.env.PAGE)await page.context().setOffline(true)
  const url=new URL(process.env.PAGE||'../dist/Mist-Harbor.html',import.meta.url)
  url.searchParams.set('mode','read')
  url.searchParams.delete('lang')
  await page.goto(url.href)
  await page.waitForSelector('.jacket-top .language')
  assert.equal(await page.locator('html').getAttribute('lang'),'en')
  await click('readStory')
  assert.match(await page.locator('#textBody').textContent(),/Shen Xiaoman/)
  await click('nextPage')
  await page.locator('#pages .language').click()
  await page.waitForSelector('html[lang="zh-CN"] #pages[open]')
  assert.equal(await page.locator('#pageTitle').textContent(),'水位尺上的白线')
  url.searchParams.set('lang','zh')
  await page.goto(url.href)
  await page.waitForLoadState('networkidle')
  await capture('cover')
  await click('readStory')
  await capture('novel')
  let story=''
  for(let i=0;i<4;i++){
    story+=await page.locator('#textBody').textContent()
    await click('nextPage')
  }
  await click('people')
  const roster=await page.locator('#textBody').textContent()
  for(const name of Object.values(cast))assert(story.includes(name)&&roster.includes(name))
  assert(roster.includes(guest))
  await click('closePages')
  await page.setViewportSize({width:393,height:852})
  await capture('portrait')
  await click('readStory')
  assert.equal(await page.evaluate(()=>window.glStarts),0)
  assert.deepEqual(errors,[])
  console.log('All four chapters and nine profiles available without WebGL')
}finally{await browser.close()}
