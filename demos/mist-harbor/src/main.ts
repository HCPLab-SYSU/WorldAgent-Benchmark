import { guest } from './cast.ts'
import './studio.css'
import './style.css'
import './reader.css'
import './transport.css'
import { bindPanels } from './panels.ts'
import './walkHud.css'
import { bookshelf } from './bookshelf.ts'
import { createDossier } from './dossier.ts'
import type { CameraMode } from './camera.ts'
import { studioIcons } from './studioIcons.ts'
import source from 'virtual:saltport'
import { en, tr, changeLanguage } from './locale.ts'
import { showChineseUi } from './staticUi.ts'
import { storyEn } from './storyEn.ts'
import { chartEn } from './chartEn.ts'
import { place } from './places.ts'
import { lockLevel } from './lockLevel.ts'
import './language.css'
import './cinema.css'
import { bindWalkControls } from './walkControls.ts'
import { createWorld,type World } from './world.ts'
import { parseReplay } from './replay.ts'
import type { Replay } from './replayTypes.ts'
import { HarborAudio } from './audio.ts'
import { Transport } from './transport.ts'
import { staging } from './blocking.ts'
import { icon as originalIcon } from './icons.ts'
import { chapterName,describe,numberOf,readingBlocks,stamp } from './words.ts'
import { screenCaption } from './captions.ts'
import { actors,landmarks,subjects } from './director.ts'
import { arrivals } from './visitor/walk.ts'
import { study, gouache } from './weather/gouache.ts'
import { lightMode } from './weather/lightMode.ts'

document.documentElement.lang=en?'en':'zh-CN'
if(!en)showChineseUi()
// Keep the standalone offline edition independent of the Pages site.
if (/^https?:$/.test(location.protocol) && /\/demos\/mist-harbor\//.test(location.pathname)) {
  const label=tr('返回雾港案例','Back to the Mist Harbor case')
  for (const link of document.querySelectorAll<HTMLAnchorElement>('.case-return, .topbar .brand')) {
    link.href='../../cases/mist-harbor/?lang='+(en?'en':'zh')
    link.title=label
    link.setAttribute('aria-label',label)
    if (link.classList.contains('case-return')) link.textContent='← '+label
    link.hidden=false
  }
}
// Only translate the bundled book. Imported stories retain their own prose.
const book=source as {case:{title:string},rounds:{id:string,title:string,paragraphs:string[]}[]}
const input=en?{...book,case:{...book.case,title:'The Two Gates of Mist Harbor'},
  rounds:book.rounds.map(r=>({...r,...storyEn[r.id]}))}:book

const el = <T extends HTMLElement=HTMLElement>(id:string)=>document.getElementById(id) as T
const btn = (id:string)=>el<HTMLButtonElement>(id)
const slider=el<HTMLInputElement>('time')
const volume=el<HTMLInputElement>('volume')
const canvas=el<HTMLCanvasElement>('sea')
const stage=document.querySelector<HTMLElement>('.theatre')!
const options=new URLSearchParams(location.search)
const software=options.get('renderer')==='cpu'
const article=el('article'), reader=el('novel'), menu=el('popover')
const modal=el<HTMLDialogElement>('dialog'), body=el('dialogBody')
const walkMenu=el<HTMLDialogElement>('walkMenu')
const main=document.querySelector('main')!
const icon=(id:string)=>studioIcons[id]??originalIcon(id)
const modes:Record<CameraMode,string>={free:tr('自由','Free'),orbit:tr('全局','Orbit'),cinematic:tr('电影','Film'),follow:tr('跟随','Follow'),event:tr('事件','Event'),walk:tr('游玩','Walk')}
const modeIds=Object.keys(modes) as CameraMode[]
const presets=[
  ['harbor','hero'],['island','aerial'],['top','top'],['regional','lock'],
  ['wharf','bay'],['clinic','hospital'],['village','village'],['market','waterline'],['ridge','ridge'],
]
const tip=el('toast')
let tipTimer=0
function tell(message:string) {
  tip.textContent=message
  tip.hidden=false
  clearTimeout(tipTimer)
  tipTimer=window.setTimeout(()=>tip.hidden=true,3900)
}
function element(tag:string,value='',className='') {
  const node=document.createElement(tag)
  node.textContent=value
  node.className=className
  return node
}
function button(text:string,fn:()=>void,className='') {
  const item=document.createElement('button')
  item.type='button'
  item.textContent=text
  item.onclick=fn
  item.className=className
  return item
}
function glyph(id:string,key:string,name:string) {
  const b=btn(id)
  b.innerHTML=icon(key)
  b.title=name
  b.setAttribute('aria-label',name)
}
document.querySelectorAll<HTMLElement>('[data-icon]').forEach(n=>n.insertAdjacentHTML('afterbegin',icon(n.dataset.icon!)))

let film:Replay, player:Transport, world:World, sound:HarborAudio
let dirty=true, muted=false, ready=false
let last=0,lastChapter=-1,lastEvent=-2, loopId=0,due=0,settleUntil=0
let remarkTimer=0
let scrolls=new Map<number,number>()
let imported=false
const switchKey='mist-harbor.switch:'+location.pathname
type Resume={time?:number,walk?:number[],page?:number,profiles?:boolean,reading?:boolean}
let resume:Resume={}
try{
  const saved=sessionStorage.getItem(switchKey)
  sessionStorage.removeItem(switchKey)
  if(saved)resume=JSON.parse(saved)
}catch{/* Standalone files can run with storage disabled. */}
async function copyMoment(){
  if(imported)return tell(tr('本地导入的轨迹仅在本机可见','Imported replays stay on your device.'))
  if(!/^https?:$/.test(location.protocol))return tell(tr('请在网页版复制此刻链接','Open the web edition to copy a replay link.'))
  const {chapterIndex,time,eventIndex}=player.frame
  const {mode,tracking}=world.camera
  // Start with a clean path so device-specific flags never travel with the link.
  const link=new URL(location.pathname,location.origin)
  link.searchParams.set('lang',en?'en':'zh')
  link.searchParams.set('chapter',String(chapterIndex+1))
  link.searchParams.set('t',String(time))
  link.searchParams.set('mode',mode)
  if(mode==='follow'&&tracking)link.searchParams.set('place',tracking)
  if(player.individual)link.searchParams.set('event',String(eventIndex+1))
  else if(eventIndex===film.chapters[chapterIndex].firstEvent&&time===film.chapters[chapterIndex].start)link.searchParams.set('start','1')
  try{
    await navigator.clipboard.writeText(link.href)
    tell(tr('链接已复制','Link copied')+' · '+chapterName(chapterIndex)+' · '+stamp(time))
  }catch{
    tell(tr('无法自动复制，请手动复制下方链接','Copy the selected link manually.'))
    const field=document.createElement('input')
    field.readOnly=true
    field.value=link.href
    field.ariaLabel=tr('此刻链接','Replay link')
    field.onclick=()=>field.select()
    field.onkeydown=e=>e.stopPropagation()
    tip.append(field)
    field.focus({preventScroll:true})
    field.select()
    clearTimeout(tipTimer)
    tipTimer=window.setTimeout(()=>tip.hidden=true,16000)
  }
}
function switchLocale(){
  if(imported&&!confirm(tr('切换语言将重新打开内置样本。需要重新选择本地文件，继续吗？','Switching languages reopens the built-in replay. You will need to choose your local file again. Continue?')))return
  const url=new URL(location.href)
  const snapshot:Resume={}
  if(ready&&!imported){
    snapshot.time=player.frame.time
    snapshot.reading=reading()
    if(world.camera.mode==='walk'){
      url.searchParams.set('mode','walk')
      snapshot.walk=world.walk.viewpoint()
    }else url.searchParams.delete('mode')
  }
  if(el<HTMLDialogElement>('pages').open&&!imported){
    snapshot.page=Number(el('pages').dataset.chapter??0)
    snapshot.profiles=el('prevPage').hidden
  }
  try{sessionStorage.setItem(switchKey,JSON.stringify(snapshot))}catch{/* Keep the language in the URL. */}
  changeLanguage(url)
}
for(const selector of ['.topbar-tools','.jacket-top','#pages header','.walk-actions','.reading-tools','#walkMenu header']){
  const host=document.querySelector(selector)!
  const toggle=button(en?'中文':'EN',switchLocale,'language')
  toggle.lang=en?'zh-CN':'en'
  toggle.title=toggle.ariaLabel=en?'Switch to Chinese':'切换到英文'
  host.insertBefore(toggle,host.matches('.jacket-top,#pages header,#walkMenu header')?host.lastElementChild:host.firstChild)
}
bindWalkControls()
btn('book').dataset.label=tr('小说','Story')
const panels=bindPanels(rememberScroll,restoreScroll)
const chapterText=new Map<number,HTMLElement[]>()
const dossier=createDossier(jumpChapter,i=>{player.select(i);controls();redraw()},
  id=>world.camera.setMode('follow',id))
function chooseMode(mode:CameraMode) {
  tip.hidden=true
  const id=el<HTMLSelectElement>('entity-select').value
  world.camera.setMode(mode,world.camera.tracking||id)
  if(mode==='walk'&&player.atStart&&!player.playing)play(1)
}
for(const [index,id] of modeIds.entries()){
  const label=id==='cinematic'?tr('返回电影','Back to film'):id==='walk'?tr('漫游','Walk'):modes[id]
  const key=String(index+1)
  const b=button('',()=>chooseMode(id),'mode-btn')
  if(id==='walk'||id==='cinematic')b.innerHTML=icon(id==='walk'?'stroll':'film')
  b.append(element('span',label,'mode-label'))
  b.title=(id==='walk'?tr('旅人 · ','Traveler · ')+guest:label+tr('视角',' view'))+' ('+key+')'
  b.id=id==='cinematic'?'mode':'mode-'+id
  b.dataset.mode=id
  b.setAttribute('aria-label',label)
  el('modebar').append(b)
}
for(const [id,symbol] of presets){
  const b=button('',()=>world.camera.observe(id))
  b.dataset.preset=id
  b.innerHTML=icon(symbol)
  b.title=place(landmarks[id]().name)
  b.dataset.label=b.title
  b.setAttribute('aria-label',tr('机位：','View: ')+b.title)
  el('viewrail').insertBefore(b,btn('points'))
}
function redraw(){ dirty=true }
function reading(){
  return main.classList.contains('walking') ? main.classList.contains('walkReading') : !main.classList.contains('cinema')
}
function rememberScroll() {
  // A hidden article reports zero even when its last visible position was deep
  // into a chapter. Switching chapters in cinema mode must not erase it.
  if(lastChapter>=0 && reading() && panels.reading()) scrolls.set(lastChapter,article.scrollTop)
}
function restoreScroll() {
  if(reading() && panels.reading()) article.scrollTop=scrolls.get(lastChapter)??0
}
function syncChapter() {
  const index=player.frame.chapterIndex
  if (index===lastChapter)return
  rememberScroll()
  lastChapter=index
  const c=film.chapters[index]
  el('ordinal').textContent=chapterName(index)
  el('tl-round-title').textContent=c.title
  el('heading').textContent=c.title
  const next=film.chapters[index+1]
  const end=btn('continueStory')
  end.textContent=next?tr('下一章　','Next · ')+next.title+'　›':tr('回到开篇　↺','Back to the start ↺')
  end.title=next?tr('跳到下一章','Go to next chapter'):tr('回到第一章','Back to chapter one')
  end.onclick=()=>jumpChapter(next?.index??0)
  let nodes=chapterText.get(index)
  if(!nodes){
    const paragraphs=c.paragraphs.length?c.paragraphs:[tr('这份只读轨迹没有附带小说原文。','This replay has no story text.')]
    nodes=paragraphs.flatMap(readingBlocks).map(p=>element('p',p))
    chapterText.set(index,nodes)
  }
  el('prose').replaceChildren(...nodes)
  restoreScroll()
  btn('backChapter').disabled=index===0
  btn('nextChapter').disabled=index===film.chapters.length-1
  Array.from(el('chapters').children).forEach((b,i)=>{
    b.classList.toggle('active',i===index)
    b.classList.toggle('done',i<index)
  })
}
function configure() {
  lastChapter=-1; lastEvent=-2; scrolls=new Map()
  chapterText.clear()
  panels.story()
  dossier.configure(film)
  const library=bookshelf({rounds:film.chapters})
  if(resume.page!==undefined)library.show(resume.page,resume.profiles)
  resume.page=undefined
  btn('openCast').onclick=()=>{
    if(!ready)return
    closeMenu()
    world.camera.stopInput()
    library.profiles(Math.max(0,lastChapter))
  }
  document.title=film.title+' · WorldAgent'
  el('duration').textContent=stamp(film.duration).slice(0,-2)
  el('duration').title=stamp(film.duration)
  slider.max=String(Math.max(.001,film.duration))
  el('notches').replaceChildren(...film.events.map(e=>{
    const notch=element('i','','timeline-mark')
    notch.classList.toggle('round',film.chapters[e.chapterIndex].firstEvent===e.index)
    notch.style.left=(100*e.start/Number(slider.max))+'%'
    return notch
  }))
  el('chapters').replaceChildren(...film.chapters.map(c=>{
    const b=button('',()=>jumpChapter(c.index),'round-band-btn')
    b.style.left=(100*c.start/Number(slider.max))+'%'
    b.append(element('span',numberOf(c.index+1),'round-band-num'))
    b.title=chapterName(c.index)+' · '+c.title
    b.setAttribute('aria-label',b.title)
    return b
  }))
  syncVolume()
  controls()
  redraw()
}
function controls() {
  showControls()
  el('reel').classList.toggle('is-playing',player.playing)
  if (player.playing) glyph('play','pause',tr('暂停 (空格)','Pause (Space)'))
  else if (player.finished) glyph('play','replay',tr('重新播放 (空格)','Replay (Space)'))
  else glyph('play','play',tr('正放 (空格)','Play (Space)'))
  btn('reverse').setAttribute('aria-pressed',String(player.direction<0&&player.playing))
  el('rate').textContent=player.speed+'×'
  const resume=btn('walkResume')
  const playText=player.playing?tr('暂停','Pause'):player.finished?tr('重播','Replay'):tr('播放','Play')
  btn('play').append(element('span',playText,'play-label'))
  resume.hidden=false
  resume.innerHTML=icon(player.playing?'pause':player.finished?'replay':'play')+playText
  resume.ariaLabel=playText
  resume.title=tr('空格 · ','Space · ')+playText
  const playLabel=walkMenu.querySelector('[data-action="play"] span')!
  playLabel.innerHTML=resume.innerHTML
}
// Each 45° division occupies 90 CSS pixels. Extend past both ends of
// the atan2 range so crossing south has no seam or scrolling animation.
const ribbon=el('ribbon')
for(let i=-6;i<=6;i++){
  const mark=element('span',['N','NE','E','SE','S','SW','W','NW'][(i+8)%8])
  mark.style.left=i*90+'px'
  ribbon.append(mark)
}
function syncWalkLayout(){
  const walking=world.camera.mode==='walk'
  if(walking===main.classList.contains('walking'))return
  if(!walking)world.walk.stopGreeting()
  rememberScroll()
  closeMenu()
  walkMenu.close()
  main.classList.remove('walkReading','clearHud')
  main.classList.toggle('walking',walking)
  el('walkTools').hidden=!walking
  el('remark').hidden=true
  displayed=undefined
  restoreScroll()
  // Resize before rendering. Resizing after a frame clears its drawing buffer.
  world.resize()
}
function syncVolume() {
  const v=Number(volume.value)
  glyph('sound',muted||!v?'mute':'speaker',muted||!v?tr('打开声音 (V)','Unmute (V)'):tr('静音 (V)','Mute (V)'))
  sound.setVolume(v)
  sound.setMuted(muted)
  volume.style.setProperty('--amount',(muted?0:v*100)+'%')
}
let displayed:Transport['frame']|undefined
function update() {
  const {time,eventIndex:i}=player.frame
  const studio=world.camera.mode!=='walk'
  if(studio&&player.frame!==displayed){
    const label=stamp(time)
    const brief=label.slice(0,-2)
    if(el('elapsed').textContent!==brief)el('elapsed').textContent=brief
    if(!player.seeking)slider.value=String(time)
    el('tl-fill').style.width=100*time/Number(slider.max)+'%'
    slider.setAttribute('aria-valuetext',label)
  }
  // Dragging across a chapter should not synchronously reflow hundreds
  // of CJK glyphs, measure event rows or change the reader's scroll.
  if(player.seeking){
    el('caption').hidden=true
    return
  }
  if(player.frame!==displayed){
    syncChapter()
    if(studio||reading())dossier.update(player.frame)
    displayed=player.frame
  }
  const ch=film.chapters[player.frame.chapterIndex]
  if(i!==lastEvent) {
    lastEvent=i
    el('count').textContent=i<0?film.events.length+tr(' 个事件',' events'):numberOf(i+1)+' / '+film.events.length
    el('current').textContent=i<0?tr('开场','Opening'):describe(film.events[i],film)
    btn('prev').disabled=i<0
    btn('next').disabled=i===film.events.length-1
    Array.from(el('notches').children).forEach((b,j)=>{
      b.classList.toggle('done',j<i)
      b.classList.toggle('active',j===i)
    })
  }
  const {camera}=world
  const cue=screenCaption(film,i,time,camera.mode==='cinematic'&&!player.individual?camera.label:undefined)
  const caption=el('caption')
  caption.hidden=!cue || !['cinematic','event'].includes(camera.mode) || player.finished
  if(cue&&!caption.hidden) {
    const {event,start,span}=cue
    if(caption.dataset.event!==event.id){
      caption.dataset.event=event.id
      caption.classList.toggle('lock-caption',['navigate_boat','lower_water','open_gate','close_gate'].includes(event.action))
      el('lt-title').textContent=describe(event,film)
      el('lt-kicker').textContent=chapterName(ch.index)+'　·　'+numberOf(event.index+1)+' / '+film.events.length
    }
    if(event.action==='lower_water'){
      const height=lockLevel(player.frame).toFixed(2)
      const text=describe(event,film)+' · '+height+' m'
      if(el('lt-title').textContent!==text)el('lt-title').textContent=text
    }
    el('lt-fill').style.width=(100*Math.max(0,Math.min(1,(time-start)/span)))+'%'
    caption.style.opacity=String(Math.max(0,Math.min(1,(start+span-time)/.17)))
  }
  const locationLabel=place(camera.label)
  if(el('place').textContent!==locationLabel)el('place').textContent=locationLabel
  const heading=Math.atan2(camera.target.x-camera.view.position.x,camera.view.position.z-camera.target.z)
  if(camera.mode==='walk'){
    ribbon.style.transform='translateX('+(-heading*360/Math.PI).toFixed(2)+'px)'
    if(el('district').textContent!==locationLabel)el('district').textContent=locationLabel
    if(el('obstacle').hidden===world.walk.blocked)el('obstacle').hidden=!world.walk.blocked
    const person=world.walk.nearby
    const greet=btn('greet')
    if(greet.hidden===!!person)greet.hidden=!person
    if(person&&greet.dataset.speaker!==String(person.index)){
      greet.dataset.speaker=String(person.index)
      greet.querySelector('span')!.textContent=tr('向','Greet ')+person.name+tr('打招呼','')
    }
  }
  else el('compass').style.transform='rotate('+(-heading)+'rad)'
  if(el('cam-status').dataset.mode!==camera.mode){
    el('cam-status').dataset.mode=camera.mode
    showControls()
    for(const b of el('modebar').querySelectorAll('button')){
      const active=b.dataset.mode===camera.mode
      b.classList.toggle('active',active)
      b.setAttribute('aria-pressed',String(active))
    }
  }
  for(const b of el('viewrail').querySelectorAll<HTMLButtonElement>('button[data-preset]'))
    b.classList.toggle('active',camera.mode==='free'&&b.title===locationLabel)
}
function draw(dt:number) {
  syncWalkLayout()
  world.render(player.frame,dt,player.individual)
  world.queue.submit()
  sound.update(player.frame,world.camera.view,world.locate,player)
  update()
  dirty=false
}
function nextFrame(now:number) {
  if (!ready||document.hidden)return
  const active=player.playing&&!player.seeking
  const ambient=world.camera.resting&&!active&&!world.walk.greeting
  // A paused, untouched traveller needs no recurring shadow or mirror
  // draws. After movement allow the camera boom and feet to settle.
  if(world.camera.mode==='walk'&&(!ambient||dirty))settleUntil=now+550
  const moving=world.camera.moving&&(!ambient||now<settleUntil)
  const interval=1000/(ambient?20:world.quality==='light'?40:60)
  if (dirty||((moving||active)&&now+.8>=due)) {
    try {
      if(!world.queue.available()){
        loopId=requestAnimationFrame(nextFrame)
        return
      }
    }catch(error){fail(error);return}
    const dt=last ? Math.max(0,(now-last)/1000) : 0
    if(!ambient&&!dirty&&(active||world.camera.moving))world.pace(dt)
    // Keep fractional cadence on high refresh displays. Input, seeks and
    // one-off repaints have priority over the continuous rendering budget.
    due=dirty||now-due>interval?now+interval:due+interval
    last=now
    try {
      const running=player.playing
      if (running)player.advance(dt)
      if (running!==player.playing)controls()
      draw(dt)
    } catch(error) {fail(error);return}
  }else if(!moving&&!active)last=now
  loopId=requestAnimationFrame(nextFrame)
}
function pause() {
  player.pause()
  controls()
  redraw()
}
function unlock() {void sound.unlock().catch(()=>tell(tr('声音设备不可用，可继续无声观看。','Audio unavailable. You can keep watching without sound.')))}
function play(direction:1|-1) {
  tip.hidden=true
  // A user gesture may occur between animation frames. Give the sound track
  // the exact discontinuity before opening the next continuous interval.
  if (dirty) sound.update(player.frame,world.camera.view,world.locate,player)
  const restart=player.play(direction)
  if(restart)sound.restart()
  if(!muted)unlock()
  last=performance.now()
  sound.update(player.frame,world.camera.view,world.locate,player)
  controls();redraw()
}
function step(d:1|-1) {player.step(d);controls();redraw()}
function jumpChapter(i:number) {player.chapter(i);last=performance.now();controls();redraw()}
function closeMenu() {
  if(menu.dataset.owner)btn(menu.dataset.owner).setAttribute('aria-expanded','false')
  if(menu.dataset.anchor)btn(menu.dataset.anchor).focus({preventScroll:true})
  if(menu.contains(volume))btn('speed').before(volume)
  menu.replaceChildren()
  menu.hidden=true
  delete menu.dataset.owner
  delete menu.dataset.anchor
}
function openMenu(id:string,fill:()=>void) {
  const previous=menu.dataset.owner
  closeMenu()
  if(previous===id)return
  menu.hidden=false
  menu.dataset.owner=id
  btn(id).setAttribute('aria-expanded','true')
  menu.classList.toggle('night',reader.classList.contains('dark'))
  fill()
  const fallback=world.camera.mode==='walk'?'walkOptions':id==='events'?'chapterMenu':'more'
  const anchor=btn(id).getClientRects().length?btn(id):btn(fallback)
  const p=anchor.getBoundingClientRect(), w=menu.offsetWidth,h=menu.offsetHeight
  const area=anchor.closest('.theatre,.dossier')?.getBoundingClientRect()
  const left=area?area.left:0,right=area?area.right:innerWidth
  const top=p.bottom+h+15>innerHeight?p.top-h-10:p.bottom+8
  menu.style.top=Math.max(8,Math.min(innerHeight-h-8,top))+'px'
  menu.style.left=Math.max(left+8,Math.min(right-w-8,p.x+p.width/2-w/2))+'px'
  menu.scrollTop=0
  const active=menu.querySelector<HTMLButtonElement>('.active')
  if(id!=='quality'&&id!=='points')active?.scrollIntoView({block:'nearest'})
  if(anchor.matches(':focus-visible')){
    menu.dataset.anchor=anchor.id
    ;(active??menu.querySelector('button'))?.focus({preventScroll:true})
  }
}
function option(label:string,fn:()=>void,active=false) {
  const b=button(label,()=>{closeMenu();fn()},active?'active':'')
  menu.append(b)
  return b
}
function listEvents() {
  openMenu('events',()=>{
    for (const c of film.chapters) {
      menu.append(element('h3',chapterName(c.index)+' · '+c.title))
      for (const e of film.events.slice(c.firstEvent,c.lastEvent+1)) {
        const b=option('',()=>{player.select(e.index);controls();redraw()},player.frame.eventIndex===e.index)
        b.classList.add('evrow')
        b.append(element('b',numberOf(e.index+1)),element('span',stamp(e.start),'stamp'),element('span',describe(e,film)))
        b.title=e.id+' · '+stamp(e.start)+' — '+stamp(e.end)
      }
    }
  })
}
function dialog(title:string,chart=false) {
  closeMenu()
  world.camera.stopInput()
  modal.classList.toggle('chart',chart)
  el('dialogTitle').textContent=title
  body.replaceChildren()
  if (!modal.open)modal.showModal()
}
function showMap() {
  dialog(tr('雾港海图','Harbor map'),true)
  const options=element('div','','mapBar'), tabs=element('div')
  const surface=element('div','','mapCanvas')
  const image=document.createElement('img')
  const marker=element('i')
  marker.style.pointerEvents='none'
  image.alt=tr('港区地图，点击地点前往观察','Select a location on the map')
  const images:Record<string,string>={island:'island.jpg',town:'town.jpg'}
  const maps={
    island:[1847.2205525918,810.9887424416,1.5646385335],
    town:[1843.82051282,728.135198135,3.4428904429],
  }
  let values=maps.island
  function locate() {
    const [ox,oy,s]=values, at=world.camera.target
    const x=ox+at.x*s,z=oy+at.z*s
    marker.hidden=x<43||x>2357||z<43||z>1520
    marker.style.left=x/24+'%'
    marker.style.top=z/16.96+'%'
  }
  function map(id:keyof typeof maps) {
    values=maps[id]
    surface.querySelectorAll('.gate-pin').forEach(pin=>pin.remove())
    if(!en && id==='town' && player.frame.items.flood_gate){
      for(const [i,x] of [0,34].entries()){
        const pin=element('span',String(i+1),'gate-pin')
        pin.style.left=(values[0]+x*values[2])/24+'%'
        pin.style.top=values[1]/16.96+'%'
        pin.style.background=i?'#236660':'#a34b32'
        surface.insertBefore(pin,marker)
      }
    }
    image.src=en?chartEn(id):document.getElementById('map-'+id)?.textContent||'./maps/'+images[id]
    Array.from(tabs.children).forEach((b,i)=>b.classList.toggle('active',i===Number(id==='town')))
    locate()
  }
  surface.onclick=e=>{
    const [ox,oy,s]=values
    const rect=surface.getBoundingClientRect()
    const x=(e.clientX-rect.x)/rect.width*2400,z=(e.clientY-rect.y)/rect.height*1696
    if(x<43||x>2357||z<43||z>1520)return
    const u=(x-ox)/s,v=(z-oy)/s
    if(world.camera.mode==='walk'){
      if(!world.walk.place(u,v)){
        options.lastElementChild!.textContent=tr('此处无法落脚，请选择陆地上的空地或街道','Choose a clear spot on land or a street.')
        return
      }
      redraw()
    }else world.camera.point(u,v)
    modal.close()
  }
  tabs.append(button(tr('全岛','Island'),()=>map('island')),button(tr('港城','Town'),()=>map('town')))
  options.append(tabs,element('span',world.camera.mode==='walk'?tr('点击陆地移动旅人 · 红点为当前地点','Tap land to move. The red dot marks your position.'):tr('红点标记打开海图时的观察中心 · 点击地图前往','The red dot marks your view. Select a destination.')))
  surface.append(image,marker)
  body.append(options,surface)
  map('island')
}
function openFile() {
  pause()
  dialog(tr('载入本地轨迹','Open local replay'))
  body.append(element('p',tr('选择《雾港》的回放文件。文件只在本机读取。载入后从电影视角开场，按空格播放。','Choose a Mist Harbor replay. The file stays on this device. Press Space to play in film mode.')),
    button(tr('选取 JSON 文件','Choose JSON file'),()=>el<HTMLInputElement>('file').click(),'plainButton primary'),
    button(tr('恢复内置样本','Restore built-in replay'),()=>loadFilm(input),'plainButton'))
}
function loadFilm(data:unknown) {
  const newFilm=parseReplay(data)
  const stage=staging(newFilm)
  const replacement=new Transport(newFilm)
  replacement.speed=player.speed
  const track=new HarborAudio(newFilm)
  sound.dispose()
  sound=track
  world.load(newFilm,stage)
  player=replacement
  imported=data!==input
  film=newFilm
  delete el('caption').dataset.event
  configure()
  modal.close()
  tell(tr('已载入 ','Loaded ')+film.title+' · '+film.events.length+tr(' 个事件　按空格播放',' events · Space to play'))
}
function guide() {
  dialog(tr('观看与操作','Controls'))
  const dl=element('dl')
  dl.append(element('dt',tr('6 · 游玩','6 · Walk')),element('dd',tr('WASD 行走、Shift 跑步、Q / E 转向、拖动环视、滚轮调距离。点击罗盘下的地名换地点，T 招呼，Esc 菜单，H 隐藏或恢复界面，3 返回电影。','WASD to walk, Shift to run, Q / E to turn. Drag to look around and scroll to zoom. Select the place below the compass to travel. T to greet, Esc for menu, H to toggle controls, 3 for film mode.')))
  dl.append(element('dt',tr('双击','Double-click')),element('dd',tr('靠近地面或水面，双击人物或船艇可跟随','Move closer to land or water, or follow a person or boat.')))
  dl.append(element('dt',tr('跟随时','Following')),element('dd',tr('拖动和滚轮环绕目标，右键平移切到自由观察','Drag to orbit and scroll to zoom. Right-drag for free view.')))
  const tips=[[tr('空格','Space'),tr('播放或暂停','Play or pause')],['1 — 5',tr('自由、全局、电影、跟随、事件','Free, orbit, film, follow, event')],['R',tr('倒放或恢复正放','Reverse or play forward')],['← / →',tr('前后逐事件，包括同一时刻的记录','Step through events, including simultaneous ones')],['[ / ]',tr('上一章或下一章','Previous or next chapter')],[tr('拖动 / 滚轮','Drag / Scroll'),tr('环绕观察、调整俯角与缩放','Orbit, tilt and zoom')],[tr('右键拖动','Right-drag'),tr('平移镜头','Pan')],['W A S D / Q E',tr('移动视点、降低或升高','Move, descend or ascend')],['C',tr('接管镜头或回到电影','Toggle free view and film mode')],['M / L',tr('港区地图、事件列表','Map, events')],['B / V / F',tr('小说、声音、全屏','Story, audio, full screen')]]
  for (const [key,text] of tips)dl.append(element('dt',key),element('dd',text))
  body.append(dl,element('p',tr('时间轴显示世界时间。默认以 0.2 倍速放映。自由观察只改变视点，不会改变回放记录。','The timeline shows world time. Playback starts at 0.2×. Exploring changes only your viewpoint.')))
}
// Only fade the film chrome while the viewer is watching without input.
// Dialogue, the reader and the walking controls remain independently usable.
let hideTimer=0
function showControls(){
  if(stage.classList.contains('idle'))stage.classList.remove('idle')
  window.clearTimeout(hideTimer)
  if(!ready||!player.playing||world.camera.mode!=='cinematic')return
  hideTimer=window.setTimeout(()=>{
    if(!ready||!player.playing||world.camera.mode!=='cinematic')return
    if(player.seeking||!menu.hidden||modal.open||stage.querySelector(':focus-visible'))return
    stage.classList.add('idle')
  },3600)
}
function bind() {
  window.addEventListener('pointermove',showControls,{passive:true})
  window.addEventListener('pointerdown',showControls,{passive:true})
  window.addEventListener('keydown',showControls,true)
  window.addEventListener('focusin',showControls)
  document.addEventListener('click',e=>{
    if(e.detail&&document.activeElement instanceof HTMLButtonElement)document.activeElement.blur()
  })
  menu.onkeydown=e=>{
    const items=Array.from(menu.querySelectorAll('button'))
    const current=items.indexOf(document.activeElement as HTMLButtonElement)
    if(current<0)return
    if(e.key==='Tab'){closeMenu();return}
    const offset:Record<string,number>={ArrowDown:1,ArrowRight:1,ArrowUp:-1,ArrowLeft:-1,Home:-current,End:items.length-1-current}
    if(!Object.hasOwn(offset,e.key))return
    e.preventDefault()
    e.stopPropagation()
    items[(current+offset[e.key]+items.length)%items.length].focus()
  }
  const click=(id:string,action:()=>void)=>{btn(id).onclick=()=>{if(ready)action()}}
  click('share',copyMoment)
  // Menu rows call the same buttons as keyboard shortcuts. They share all
  // disabled states and use one popover, even for nested camera settings.
  function tool(id:string,label?:string,symbol?:string){
    const source=btn(id)
    const item=option(label??source.getAttribute('aria-label')!,()=>source.click())
    item.dataset.tool=id
    item.disabled=source.disabled
    item.insertAdjacentHTML('afterbegin',icon(symbol??source.dataset.icon??'list'))
    if(['points','playbackTools','quality','speed'].includes(id))
      item.insertAdjacentHTML('beforeend',icon('right'))
  }
  click('more',()=>openMenu('more',()=>{
    tool('share')
    tool('playbackTools',tr('播放设置','Playback'),'play')
    tool('points')
    tool('atlas')
    tool('quality')
    tool('keyboard')
    tool('import')
    const back=document.querySelector<HTMLAnchorElement>('.brand[href]')
    if(back){
      const link=option(back.title,()=>location.assign(back.href))
      link.insertAdjacentHTML('afterbegin',icon('left'))
      link.classList.add('menu-return')
    }
  }))
  click('playbackTools',()=>openMenu('playbackTools',()=>{
    const row=document.createElement('label')
    row.className='menu-volume'
    row.append(tr('音量','Volume'),volume)
    menu.append(row)
    tool('speed',tr('播放速度','Speed')+'　'+player.speed+'×','film')
    tool('reverse',player.playing&&player.direction<0?tr('恢复正放','Play forward'):tr('倒放','Reverse'))
    tool('reset')
    if(!btn('prev').getClientRects().length){tool('prev');tool('next')}
  }))
  click('chapterMenu',()=>openMenu('chapterMenu',()=>{
    for(const c of film.chapters)option(numberOf(c.index+1)+'　'+c.title,()=>jumpChapter(c.index),lastChapter===c.index)
    tool('events')
  }))
  click('walkMap',showMap)
  click('walkResume',()=>btn('play').click())
  click('walkOptions',()=>{
    closeMenu()
    world.camera.stopInput()
    const silent=muted||!Number(volume.value)
    walkMenu.querySelector('[data-action="sound"] span')!.innerHTML=silent?icon('mute')+tr('打开声音','Unmute'):icon('speaker')+tr('静音','Mute')
    el('walkTitle').textContent=guest+tr(' · 雾港漫游',' · Explore')
    walkMenu.showModal()
  })
  click('walkClose',()=>walkMenu.close())
  click('walkBack',()=>walkMenu.close())
  walkMenu.onclick=e=>{
    if(e.target!==walkMenu)return
    const r=walkMenu.getBoundingClientRect()
    if(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom)walkMenu.close()
  }
  for(const action of walkMenu.querySelectorAll<HTMLButtonElement>('button[data-action]')){
    action.onclick=()=>{
      walkMenu.close()
      btn(action.dataset.action!).click()
    }
  }
  click('quality',()=>openMenu('quality',()=>{
    menu.append(element('h3',tr('画质与性能','Graphics')))
    for(const [id,label,detail] of [
      ['native',tr('原画质','Original'),tr('固定分辨率和抗锯齿','Fixed resolution and antialiasing')],
      ['auto',tr('自动平衡','Adaptive'),tr('按帧率调整分辨率','Adjust resolution to frame rate')],
      ['fine',tr('精细','Fine'),tr('增强采样和倒影','Better sampling and reflections')],
      ['light',tr('流畅','Light'),tr('简化后期和抗锯齿','Simpler effects and antialiasing')],
    ] as const){
      const button=option(label,()=>{
        world.setQuality(id)
        btn('quality').title=tr('画质与性能 · ','Graphics · ')+label+' (G)'
        tell(tr('画质 · ','Quality · ')+label)
      },world.quality===id)
      button.append(element('span',detail,'detail'))
    }
    menu.append(element('h3',tr('光照','Lighting')))
    for(const [mode,label] of [
      ['base',tr('基础光照','Basic')],['gi',tr('间接光','Indirect')],['hdr',tr('HDR 高光','HDR highlights')],['full',tr('HDR + 间接光','HDR + indirect')]
    ]){
      if(!lightMode.capable&&(mode==='hdr'||mode==='full'))continue
      option(label,()=>{lightMode.set(mode);redraw()},mode===lightMode.active)
    }
    if(!lightMode.capable)menu.append(element('h3',tr('当前设备或模式未启用 HDR','HDR unavailable in this mode or on this device')))
    if(study){
      menu.append(element('h3',tr('画风　·　P','Art style · P')))
      for(const [i,label] of [tr('原色','Original'),tr('水彩','Watercolor')].entries()){
        option(label,()=>{gouache.value=i;redraw()},gouache.value===i)
      }
    }
  }))
  click('greet',()=>{
    const person=world.walk.nearby
    if(!person||world.camera.mode!=='walk')return
    world.walk.greet()
    const box=el('remark')
    box.querySelector('b')!.textContent=person.name+' · '+person.trade
    box.querySelector('span')!.textContent=person.words
    box.hidden=false
    clearTimeout(remarkTimer)
    remarkTimer=window.setTimeout(()=>box.hidden=true,4200)
  })
  click('travel',()=>openMenu('travel',()=>{
    el('remark').hidden=true
    menu.append(element('h3',tr('选择落脚点','Travel to')))
    arrivals.forEach((spot,i)=>option(spot.name,()=>{
      el('remark').hidden=true
      if(!world.walk.arrive(i))tell(tr('落脚点暂不可用，请换一个位置','Cannot land here. Choose another spot.'))
      redraw()
    },spot.name===world.camera.label))
  }))
  const pad=btn('joystick')
  function steer(e:PointerEvent) {
    const r=pad.getBoundingClientRect()
    const x=(e.clientX-r.x-r.width/2)/33,y=(e.clientY-r.y-r.height/2)/33
    const scale=Math.max(1,Math.hypot(x,y))
    const stick=world.walk.stick
    stick.x=x/scale;stick.y=y/scale
    pad.style.setProperty('--knob','translate('+stick.x*27+'px,'+stick.y*27+'px)')
  }
  pad.onpointerdown=e=>{pad.setPointerCapture(e.pointerId);steer(e)}
  pad.onpointermove=e=>{if(pad.hasPointerCapture(e.pointerId))steer(e)}
  pad.onlostpointercapture=()=>{world.walk.stick.x=world.walk.stick.y=0;pad.style.removeProperty('--knob')}
  click('play',()=>player.playing?pause():play(1))
  click('reverse',()=>play(player.playing&&player.direction===-1?1:-1))
  click('prev',()=>step(-1));click('next',()=>step(1))
  click('backChapter',()=>jumpChapter(lastChapter-1));click('nextChapter',()=>jumpChapter(lastChapter+1))
  click('events',listEvents)
  click('reset',()=>{pause();player.seek(0);world.camera.resume();controls();redraw()})
  click('closeReader',()=>btn('book').click())
  click('paperShade',()=>btn('book').click())
  click('points',()=>openMenu('points',()=>{
    for(const mode of modeIds){
      const item=option(modes[mode],()=>chooseMode(mode),world.camera.mode===mode)
      item.dataset.camera=mode
    }
    menu.append(element('h3',tr('跟随与特写','Follow & close-ups')))
    for(const [id,[name]] of Object.entries(subjects)) option(place(name),()=>world.camera.observe(id),world.camera.tracking===id)
    for(const [id,name] of Object.entries(actors)) if(world.locate(id))
      option(place(name),()=>world.camera.observe(id),world.camera.tracking===id)
    menu.append(element('h3',tr('港镇与岛屿','Town & island')))
    for(const [id,get] of Object.entries(landmarks)) option(place(get().name),()=>world.camera.observe(id)).dataset.landmark=id
  }))
  click('toc',()=>openMenu('toc',()=>{
    for(const c of film.chapters)option(chapterName(c.index)+'　'+c.title,()=>jumpChapter(c.index),lastChapter===c.index)
  }))
  click('typography',()=>openMenu('typography',()=>{
    menu.append(element('h3',tr('正文字号','Text size')))
    for(const size of [14,15,17,19,22])option(size+' px',()=>{
      const relative=article.scrollTop/Math.max(1,article.scrollHeight)
      reader.style.setProperty('--size',size+'px')
      article.scrollTop=relative*article.scrollHeight
    },Math.round(parseFloat(getComputedStyle(el('prose').firstElementChild!).fontSize))===size)
    menu.append(element('h3',tr('纸张','Paper')))
    const dark=reader.classList.contains('dark')
    for(const [i,name] of [tr('浅色纸张','Light'),tr('深色纸张','Dark')].entries())option(name,()=>reader.classList.toggle('dark',!!i),dark===!!i)
  }))
  click('book',()=>{
    closeMenu()
    rememberScroll()
    if(world.camera.mode==='walk'){
      world.camera.stopInput()
      main.classList.remove('clearHud')
      main.classList.toggle('walkReading')
      if(reading()){dossier.update(player.frame);panels.story()}
      restoreScroll()
      return
    }
    const hidden=main.classList.toggle('cinema')
    restoreScroll()
    glyph('book','book',hidden?tr('展开小说 (B)','Show story (B)'):tr('收起小说 (B)','Hide story (B)'))
    if(!hidden)panels.reveal()
    world.resize()
  })
  click('speed',()=>openMenu('speed',()=>{
    for(const value of [.125,.2,.25,.5,.75,1,1.5,2,4]) option(value+'×'+(value===.2?tr('　默认',' Default'):''),()=>{
      player.speed=value;controls();redraw()
    },player.speed===value)
  }))
  click('sound',()=>{
    muted=!muted
    if(!Number(volume.value)){volume.value='.75';muted=false}
    if(!muted&&player.playing)unlock()
    syncVolume();redraw()
  })
  volume.oninput=()=>{ muted=false;if(player.playing)unlock();syncVolume();redraw() }
  slider.onpointerdown=e=>{player.seeking=true;slider.setPointerCapture(e.pointerId);redraw()}
  const finish=()=>{
    if(!player.seeking)return
    player.seeking=false
    displayed=undefined
    last=performance.now()
    redraw()
  }
  slider.onpointerup=slider.onpointercancel=slider.onlostpointercapture=finish
  window.addEventListener('blur',finish)
  slider.oninput=()=>{
    const finished=player.finished
    player.seek(Number(slider.value));last=performance.now()
    if(finished!==player.finished)controls()
    redraw()
  }
  const hover=el('hover')
  slider.onpointermove=e=>{
    const box=slider.getBoundingClientRect()
    const x=Math.min(box.width,Math.max(0,e.clientX-box.left))
    const t=x/box.width*film.duration
    const chapter=film.chapters.findLast(c=>c.start<=t)??film.chapters[0]
    hover.hidden=false
    hover.textContent=stamp(t)+'　'+chapter.title
    const half=hover.offsetWidth/2
    hover.style.left=Math.max(half,Math.min(box.width-half,x))+'px'
  }
  slider.onpointerleave=()=>{hover.hidden=true}
  click('keyboard',guide);click('atlas',showMap);click('import',openFile)
  click('close',()=>modal.close())
  modal.onclick=e=>{if(e.target===modal)modal.close()}
  click('full',()=>{void (document.fullscreenElement?document.exitFullscreen():document.documentElement.requestFullscreen()).catch(()=>tell(tr('浏览器未允许全屏显示','Full screen blocked by browser')))})
  document.onfullscreenchange=()=>glyph('full',document.fullscreenElement?'contract':'expand',document.fullscreenElement?tr('退出全屏 (F)','Exit full screen (F)'):tr('全屏观看 (F)','Full screen (F)'))
  const file=el<HTMLInputElement>('file')
  file.onchange=async()=>{
    const selected=file.files?.[0]
    if(!selected)return
    file.value=''
    try{loadFilm(JSON.parse((await selected.text()).replace(/^\uFEFF/,'')))}
    catch(e){
      openFile()
      body.prepend(element('strong',e instanceof SyntaxError?tr('JSON 文件无法解析，已保留原回放。','Invalid JSON. Your current replay is unchanged.'):String(e instanceof Error?e.message:e)))
    }
  }
  window.addEventListener('pointerdown',e=>{
    if(menu.hidden)return
    const node=e.target as Node
    if(!menu.contains(node)&&!btn(menu.dataset.owner!).contains(node))closeMenu()
  })
  window.addEventListener('resize',closeMenu)
  document.addEventListener('keydown',e=>{
    if(!ready||modal.open||el<HTMLDialogElement>('pages').open||e.metaKey||e.ctrlKey||e.altKey)return
    if(walkMenu.open){
      if(e.repeat||!['Space','Digit3','KeyM','KeyB','KeyG','KeyV','KeyH'].includes(e.code))return
      walkMenu.close()
    }
    const walking=world.camera.mode==='walk'
    if(reading()&&innerWidth<=900&&e.key==='Escape'&&menu.hidden){
      btn('book').click()
      return
    }
    if(study&&e.code==='KeyP'&&!e.repeat){
      gouache.value=1-gouache.value
      redraw()
      return
    }
    if(e.key==='Escape') {
      if(e.repeat)return
      e.preventDefault()
      if(!menu.hidden)closeMenu()
      else if(!walking)world.camera.resume()
      else if(reading())btn('book').click()
      else if(!main.classList.contains('clearHud'))btn('walkOptions').click()
      else main.classList.remove('clearHud')
      return
    }
    if(walking&&e.code==='KeyH'){
      if(!e.repeat){
        closeMenu()
        if(reading())btn('book').click()
        main.classList.toggle('clearHud')
        tip.hidden=el('remark').hidden=true
      }
      return
    }
    if(walking&&['KeyM','KeyG','KeyL','Slash'].includes(e.code))main.classList.remove('clearHud')
    if(e.target instanceof HTMLInputElement&&['ArrowLeft','ArrowRight','ArrowUp','ArrowDown','Home','End'].includes(e.key))return
    if(e.target instanceof HTMLButtonElement&&e.code==='Space'&&e.target.matches(':focus-visible'))return
    if(e.target instanceof HTMLSelectElement)return
    if(e.code==='KeyG'&&!e.repeat){btn('quality').click();return}
    if(e.code==='KeyT'&&walking&&!reading()&&!main.classList.contains('clearHud')&&!e.repeat){btn('greet').click();return}
    if(/^Digit[1-6]$/.test(e.code)){if(!e.repeat)chooseMode(modeIds[Number(e.code.slice(-1))-1]);return}
    const keys:Record<string,string>={Space:'play',KeyR:'reverse',KeyC:world.camera.free?'mode':'mode-free',KeyB:'book',KeyM:'atlas',KeyL:'events',KeyV:'sound',KeyF:'full',ArrowLeft:'prev',ArrowRight:'next',BracketLeft:'backChapter',BracketRight:'nextChapter',Slash:'keyboard',Home:'reset'}
    if(keys[e.code]) {e.preventDefault();if(!e.repeat)btn(keys[e.code]).click()}
  })
  document.addEventListener('visibilitychange',()=>{
    if(!ready)return
    cancelAnimationFrame(loopId)
    if(document.hidden){
      world.camera.stopInput()
      if(player.playing){pause();sound.update(player.frame,world.camera.view,world.locate,player)}
    }else{
      last=due=0
      loopId=requestAnimationFrame(nextFrame)
    }
  })
  canvas.onpointerdown=redraw
}
function fail(error:unknown) {
  ready=false
  document.body.dataset.ready='no'
  el('loader').classList.remove('busy')
  el('ui').hidden=true
  cancelAnimationFrame(loopId)
  sound?.dispose()
  console.error(error)
  el('loader').hidden=false
  el('loadingText').textContent=tr('无法放映','Unable to play')
  el('loadDetail').textContent=error instanceof Error?error.message:tr('请确认浏览器支持 WebGL 2','Check that your browser supports WebGL 2.')
  btn('retry').textContent=tr('重新加载','Reload')
  btn('retry').hidden=false
  btn('retry').onclick=()=>location.reload()
  const read=element('a', tr('直接阅读四章故事','Read all four chapters'),'case-return')
  const url=new URL(location.href)
  url.searchParams.set('mode','read')
  read.setAttribute('href',url.href)
  btn('retry').after(read)
}
async function start() {
  if(innerWidth<=900) {
    main.classList.add('cinema')
    glyph('book','book',tr('展开小说 (B)','Show story (B)'))
  }
  film=parseReplay(input)
  sound=new HarborAudio(film)
  player=new Transport(film)
  configure()
  const t=resume.time??Number(options.get('t'))
  if (Number.isFinite(t)&&t>0)player.seek(t)
  // A chapter boundary or single step can precede other events at exactly t.
  const chapter=film.chapters[Number(options.get('chapter'))-1]
  const event=film.events[Number(options.get('event'))-1]
  if(chapter&&resume.time===undefined){
    if(event&&event.chapterIndex===chapter.index&&event.start===t)player.select(event.index)
    else if(options.get('start')==='1'&&chapter.start===t)player.chapter(chapter.index)
  }
  el('loadDetail').textContent=tr('读取轨迹与模型','Loading replay and models')
  world=await createWorld(canvas,film,redraw,text=>{el('loadDetail').textContent=text},software)
  if(options.has('place')) {
    const id=options.get('place')!
    if(Object.hasOwn(landmarks,id)||Object.hasOwn(subjects,id)) world.camera.observe(id)
  }
  const mode=options.get('mode')
  if(mode==='orbit'||mode==='event')world.camera.setMode(mode)
  if(mode==='free'&&world.camera.mode!=='free')world.camera.observe('harbor')
  if(mode==='follow'){
    const id=options.get('place')??''
    if(Object.hasOwn(subjects,id)||Object.hasOwn(actors,id))world.camera.setMode('follow',id)
  }
  if(mode==='walk'){
    world.camera.setMode('walk')
    if(resume.walk)world.walk.restoreView(resume.walk)
  }else if(resume.reading!==undefined)main.classList.toggle('cinema',!resume.reading)
  syncWalkLayout()
  if(resume.walk&&resume.reading){main.classList.add('walkReading');world.resize()}
  await world.firstFrame(player.frame,player.individual)
  bind()
  let lost=false, recoveryTimer=0
  canvas.addEventListener('webglcontextlost',event=>{
    event.preventDefault()
    if(!ready)return
    lost=true
    ready=false
    document.body.dataset.ready='no'
    cancelAnimationFrame(loopId)
    world.camera.stopInput()
    player.seeking=false
    pause()
    sound.update(player.frame,world.camera.view,world.locate,player)
    closeMenu()
    walkMenu.close()
    modal.close()
    el('loader').hidden=false
    el('loadingText').textContent=tr('绘制已暂停','Rendering paused')
    el('loadDetail').textContent=tr('图形连接中断。保留当前视角和进度，等待浏览器恢复。','Graphics connection lost. Waiting to reconnect with your view and progress saved.')
    recoveryTimer=window.setTimeout(()=>{
      el('loadDetail').textContent=tr('图形设备仍未恢复，请关闭页面。','Graphics unavailable. Please close this page.')
      btn('retry').hidden=false
      btn('retry').textContent=tr('重新加载','Reload')
      btn('retry').onclick=()=>location.reload()
    },8000)
  })
  canvas.addEventListener('webglcontextrestored',()=>{
    if(!lost)return
    clearTimeout(recoveryTimer)
    el('loadDetail').textContent=tr('图形连接已恢复，当前进度和视角已保留。','Graphics restored. Your view and progress are saved.')
    const retry=btn('retry')
    retry.textContent=tr('按原画质恢复','Resume at original quality')
    retry.hidden=false
    retry.onclick=async()=>{
      retry.hidden=true
      lost=false
      try{
        world.restore()
        await world.firstFrame(player.frame,player.individual)
        finishStart()
        tell(tr('已保留进度和画质，按空格继续播放','Progress and quality saved. Press Space to resume.'))
      }catch(error){fail(error)}
    }
  })
  finishStart()
  if(options.has('inspect')) {
    Object.assign(window,{harbor:{get player(){return player},world,lightMode,get film(){return film}}})
  }
}
function finishStart(){
  el('ui').hidden=false
  el('loader').classList.remove('busy')
  if(reading()){restoreScroll();panels.reveal()}
  sound.update(player.frame,world.camera.view,world.locate,player)
  update()
  dirty=false
  due=last=settleUntil=0
  ready=true
  document.body.dataset.ready='yes'
  el('loader').hidden=true
  loopId=requestAnimationFrame(nextFrame)
}
// Reading is a separate, optional route. Film and walk start immediately.
if(options.get('mode')==='read'){
  el('loader').classList.add('reading')
  const library=bookshelf(input)
  if(resume.page!==undefined)library.show(resume.page,resume.profiles)
  btn('openFilm').onclick=()=>{
    const filmURL=new URL(location.href)
    filmURL.searchParams.delete('mode')
    location.assign(filmURL)
  }
}else{
  el('loader').classList.add('busy')
  void start().catch(fail)
}
