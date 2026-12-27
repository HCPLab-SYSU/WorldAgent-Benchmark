import { cast,guest } from './cast.ts'
import { en } from './locale.ts'
import { chapterName,readingBlocks } from './words.ts'
import './bookshelf.css'

const crew:[keyof typeof cast,string,string][]=en?[
  ['dispatcher','Dispatcher','She keeps watch at the Old Salt Harbor radio desk. She knows every notch on the tide gauge.'],
  ['engineer','Engineer','He tends the two pump houses and their shared controls. He always keeps a service tag pinned to his cuff.'],
  ['boatswain','Deckhand','He works the lines and the linkages to both gates. He can tell how much strain a rope is under by the sound it makes.'],
  ['skipper','Skipper','He knows the channel by heart, even in fog. Today he must get a father, a daughter and a medicine chest safely to East Cape.'],
  ['medic','Medic','She checks the medical records at the shelter. Once she hands over the medicine chest, she must hurry along the high boardwalk to meet the boat.'],
  ['father','Passenger','He waits with his daughter at the old harbor. Once aboard, he turns and reaches for her hand.'],
  ['child','Passenger','She has a wristband of her own. The hospital is lost in the fog, but she keeps looking for the light on shore.'],
  ['inlet_guard','Gatekeeper','He watches the flood gate on the north channel, keeping the incoming tide out of the harbor.'],
]:[
  ['dispatcher','调度','守着旧盐港电台。潮尺上每一道刻痕，她都认得。'],
  ['engineer','技师','照管两座泵房和共控台，总把保养签别在袖口。'],
  ['boatswain','船工','管缆绳和两道闸的连杆，听得出绳子吃了多少力。'],
  ['skipper','船长','熟悉雾里的航线，这趟要把父女和药箱平安送到东岬。'],
  ['medic','医护','在候船棚核对病历。交出药箱后，她要走高栈道赶去接船。'],
  ['father','乘客','带着女儿在旧港等船，登艇后转身去接她的手。'],
  ['child','乘客','有一条自己的腕带。雾里看不见医院，她一直在找岸上的灯。'],
  ['inlet_guard','值守','守在北侧来水渠的防洪闸旁，防止涨潮的水涌入内港。'],
]
type Book={rounds:{title:string,paragraphs:string[]}[]}

// Read the public paragraphs directly. No transport, audio, terrain or
// graphics context is needed to open the book or the cast list.
export function bookshelf(input:unknown){
  const chapters=(input as Book).rounds
  const el=(id:string)=>document.getElementById(id)!
  const pages=el('pages') as HTMLDialogElement
  const text=el('textBody')
  const prev=el('prevPage'),next=el('nextPage'),flip=el('changePage')
  let current=0,profiles=false
  const offsets=new Map<number,number>()
  function show(index:number,people=false){
    if(pages.open)offsets.set(profiles?-1:current,el('pageBody').scrollTop)
    current=index
    pages.dataset.chapter=String(index)
    profiles=people
    text.replaceChildren()
    el('folio').textContent=people?(en?'Old Salt Harbor / Cast':'旧盐港　/　人物志'):chapterName(index)
    el('pageTitle').textContent=people?(en?'People of the Harbor':'港口的人们'):chapters[index].title
    if(people){
      const roster=crew.map(([key,role,line])=>[cast[key],role,line])
      roster.push(en?[guest,'Traveler','Your journey starts on Fishmongers’ Street. Walk the harbor in Wen Xia’s shoes and hear the neighbors’ stories.']:
        [guest,'旅人','从渔行街出发的访客。你可以跟随这双脚，去港里听一听街坊们的故事。'])
      for(const [name,role,line] of roster){
        const card=document.createElement('section')
        const head=document.createElement('h3')
        head.textContent=name+(en?' · ':'　·　')+role
        card.append(head,line)
        text.append(card)
      }
    }else for(const paragraph of chapters[index].paragraphs.flatMap(readingBlocks)){
      const p=document.createElement('p')
      p.textContent=paragraph
      text.append(p)
    }
    prev.hidden=next.hidden=people
    prev.textContent=index?(en?'Previous':'上一章'):(en?'Cover':'回到封面')
    next.textContent=index===chapters.length-1?(en?'Close':'合上书页'):(en?'Next':'下一章')
    flip.textContent=people?(en?'Story':'阅读正文'):(en?'Cast':'人物志')
    if(!pages.open)pages.showModal()
    el('pageBody').scrollTop=offsets.get(people?-1:index)??0
    el('pageBody').focus({preventScroll:true})
  }
  el('pageBody').onscroll=()=>{if(pages.open)offsets.set(profiles?-1:current,el('pageBody').scrollTop)}
  el('people').onclick=()=>show(current,true)
  el('readStory').onclick=()=>show(current)
  el('closePages').onclick=()=>pages.close()
  prev.onclick=()=>current?show(current-1):pages.close()
  next.onclick=()=>current+1<chapters.length?show(current+1):pages.close()
  flip.onclick=()=>show(current,!profiles)
  pages.onkeydown=e=>{
    if(profiles||e.altKey||e.metaKey||e.ctrlKey)return
    if(e.key==='ArrowRight'&&current+1<chapters.length)show(current+1)
    if(e.key==='ArrowLeft'&&current>0)show(current-1)
  }
  return {show,profiles:(chapter:number)=>show(chapter,true)}
}
