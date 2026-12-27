import {shedLeaves} from './utility-shed'
import type {Room} from '../commons/places'
import {Bench,tex,wood,sin,cos,pi,half,ebony,gold,brass,ivory,mahog,walnut,oak,bronze,frost,type Finish} from './workshop'
import {hallRoof,holes,wallColors} from './plan'
import {sconce,frame} from './luminaires'
import {passageRug,passageBays,doorBadge} from './circulation'
import { suiteCurtains } from './suites-textiles'

function flooring(b:Bench,r:Room) {
  b.begin(r.id,'floor')
  const {w,d,id}=r
  const slate=id==='generator'||id==='shed'
  const marble=['hall','glass','vestibule','east','west','rear','corridor'].includes(id)
  const cell=slate?1.46:marble?2.34:2.56
  b.box(0,-.152,0,w,.295,d,0x231a20)
  b.tile(0,0,0,w,d,tex(marble?12:slate?13:8,marble?0xe8d9bb:slate?0x999eab:0xb08881,w/cell,d/cell))
  if(!slate){
    for(let i=0;i<4;i++){
      const length=i%2?d:w,dep=i%2?w:d
      b.group(0,0,0,i*half,()=>{
        b.tile(0,.005,-dep/2+.306,length-.38,.24,0x29232a)
        for(const off of [.214,.397])b.tile(0,.006,-dep/2+off,length-.44,.018,0xdba868)
        if(marble)for(let j=-Math.floor((length/2-.6)/.44);j<=Math.floor((length/2-.6)/.44);j++)
          b.tile(j*.44,.009,-dep/2+.302,.079,.079,brass,.785)
      })
    }
  }
  if(id==='hall'){
    for(const [y,radius,col] of [[.01,2.49,ebony],[.012,2.43,gold],[.014,2.398,ebony],[.016,2.34,ivory]] as const)b.disk(0,y,0,radius,col,-half,96)
    b.disk(0,.018,0,2.315,tex(38),-half,96)
    for(let i=0;i<32;i++)b.group(0,.02,0,i*pi/16,()=>b.tile(0,0,2.385,.052,.052,brass,pi/4))
  }
  passageRug(b,r)
}
function panels(b:Bench,left:number,right:number,h:number,r:Room,blank=false){
  const w=right-left
  if(w<.015)return
  const x=(left+right)/2,util=r.id==='generator'||r.id==='shed'
  const [base,timber,kind]=wallColors[r.id]
  let bands=kind===6?0xf2eadb:kind===4?0xcdccaf:kind===7?0xb8bcc0:0xe5baba
  b.box(x,h/2,.04,w,h,.098,base)
  if(util){
    b.panel(x,h*.5,.092,w,h,tex(kind,r.id==='shed'?0xb49681:0x989594,w/1.7,h/1.7))
    b.box(x,.136,.12,w,.27,.142,0x3d3736)
    b.box(x,h-.126,.12,w,.25,.2,0x41362f)
    return
  }
  const wallTop=h>5?4.12:h-.26
  const sections=Math.max(1,Math.round(w/1.25))
  const tall=Math.max(.06,wallTop-1.07)
  b.panel(x,1.07+tall/2,.093,w,tall,tex(kind,bands,w/2.3,tall/2.3))
  b.box(x,.542,.108,w,1.08,.052,timber)
  const len=w/sections
  for(let i=0;i<sections;i++){
    const xx=left+(i+.5)*len
    if(len>.33){
      b.panel(xx,.574,.138,len-.105,.762,tex(39,0xa99889))
      b.box(xx-len/2+.031,.52,.15,.065,1,.078,walnut)
    }
    if(!blank&&r.id==='hall'&&len>.36){
      b.box(xx,4.77,.12,len-.03,1.16,.1,timber)
      b.panel(xx,4.77,.176,len-.116,1.066,tex(39))
    }
  }
  for(const [y,size,z,color] of [[.094,.175,.17,mahog],[.198,.033,.19,bronze],[.986,.039,.186,gold],[1.049,.105,.182,timber],[1.112,.038,.196,bronze],[h-.39,.044,.146,brass],[h-.287,.133,.164,mahog],[h-.18,.084,.212,gold],[h-.09,.114,.238,timber],[h-.015,.055,.242,bronze]]){
    b.box(x,y,z,w,size,.119,color)
  }
  if(r.id==='hall'&&!blank){
    b.panel(x,6.004,.094,w,1.328,tex(kind,0xcacabc,w/2.3,.58))
    for(const [dy,c] of [[4.07,walnut],[4.12,brass],[4.22,mahog]])b.box(x,dy,.16,w,.086,.136,c)
  }
}
function jamb(b:Bench,w:number,h:number){
  const frame=h>2.5?walnut:0x67422e
  const {room,side}=b.part
  b.begin(room,'door',side)
  for(const s of [-1,1]){
    const x=s*w*.25
    b.box(x,h*.5,-.01,w*.498,h-.035,.117,wood(0xb28a7a))
    for(const [y,d] of [[.21,.31],[.682,.536]]){
      b.box(x,h*y,.057,w*.396,h*d,.055,mahog)
      b.panel(x,h*y,.089,w*.38,h*d-.029,tex(39,0xe5c9a7))
      for(const k of [-1,1]){
        b.box(x+k*w*.197,h*y,.086,.027,h*d,.036,bronze)
        b.box(x,h*y+h*d*.497*k,.086,w*.399,.031,.036,gold)
      }
    }
    b.box(x,h*.385,.068,w*.43,.041,.052,bronze)
    b.box(s*.089,h*.397,.129,.083,.368,.042,bronze)
    b.orb(s*.089,h*.414,.192,.055,.055,.048,brass)
  }
  // 止口压条随右扇移动，门缝两边没有共用的三角形。
  b.box(.012,h*.5,.083,.023,h,.072,bronze)
  if(room==='shed')shedLeaves(b,w,h)
  if((room==='hall' && side===0) || (room==='vestibule' && side===2) || (room==='east'&&side===3&&b.part.anchor[2]>10)){
    // 外门的另一面也随门扇一起开启。
    b.group(0,0,-.092,pi,()=>{
      for(const s of [-1,1]){
        const x=s*w*.25
        b.box(x,h*.5,.006,w*.491,h-.05,.048,wood(0xa37b67))
        for(const [cy,k] of [[.204,.29],[.672,.526]]){
          const y=h*cy,span=w*.373,tall=h*k
          b.panel(x,y,.036,span,tall,tex(39,0xe8c399))
          for(const d of [-1,1]){
            b.box(x+d*span/2,y,.056,.034,tall,.044,brass)
            b.box(x,y+d*tall/2,.056,span,.037,.043,brass)
            b.box(x+d*(span/2+.037),y,.042,.051,tall+.096,.046,walnut)
            b.box(x,y+d*(tall/2+.037),.042,span+.094,.047,.046,walnut)
          }
        }
        b.box(s*w*.239,.071,.047,w*.459,.117,.046,bronze)
        b.box(s*.156,1.17,.088,.184,.356,.059,bronze)
        b.orb(s*.156,1.29,.142,.064,.062,.042,brass)
        b.ring(s*.156,1.162,.175,.122,.019,brass,.155,26)
      }
    })
  }
  b.begin(room,'wall',side)
  for(const s of [-1,1]){
    const x=s*(w/2+.018)
    b.box(x,h/2,.04,.199,h,.351,frame)
    b.box(x,h/2,.236,.061,h,.063,bronze)
    b.box(x+.067*s,h/2,.216,.026,h,.052,oak)
    for (const off of [.091,h-.073])b.box(x,off,.066,.282,.18,.406,mahog)
    b.box(x,h-.175,.105,.266,.044,.34,gold)
    // 合页留在门框内缘，门完全打开时不会悬空。
    for(const y of [.37,h*.48,h-.37]){
      b.box(x-s*.044,y,.222,.077,.162,.019,bronze)
      b.cyl(x-s*.083,y,.226,.018,.187,brass,.018,8)
    }
    b.box(x+s*.066,h/2,.249,.011,h-.38,.017,gold)
  }
  for(const [offset,d,extra,tone] of [[.012,.14,.37,mahog],[.12,.067,.44,bronze],[.208,.115,.51,frame],[.279,.035,.53,gold]]){
    b.box(0,h+offset,.049,w+extra,d,.402,tone)
  }
  // 只铺门槛向内的半边，共墙时两侧线脚不再互相覆盖。
  b.box(0,.013,.107,w,.026,.214,bronze)
  b.box(0,.027,.184,w-.166,.005,.017,brass)
  doorBadge(b,room,side,w,h)
  if(h>2.6&&!['west','east','rear','corridor','vestibule'].includes(room)){
    b.box(0,h+.122,.266,.26,.26,.048,gold,0,0,pi/4)
    b.orb(0,h+.118,.303,.072,.074,.037,0x335253)
  }
}
function windowFrame(b:Bench,width:number,top:number,col:number,style:string,curtain:boolean){
  const lo=style==='shed'?1.19:.716
  const h=top-lo,center=(lo+top)*.5,stained=style==='stained'
  b.box(0,center,.016,width,h,.139,ebony)
  // 玻璃保持原位置、贴图编号和朝向，窗台下方封到木框底沿。
  b.box(0,lo/2,.032,width,lo,.11,walnut)
  b.panel(0,lo/2,.094,width-.072,lo-.123,tex(39,0xba9881))
  b.box(0,.071,.133,width,.142,.125,mahog)
  b.box(0,lo-.112,.153,width+.073,.13,.134,wood(0xb48566))
  for(const s of [-1,1]){
    const x=s*(width/2-.11)
    b.box(x,center,.161,.019,h,.033,brass)
    b.box(x+s*.143,center,.167,.049,h+.105,.077,wood())
    b.box(x,lo-.179,.18,.106,.215,.175,mahog)
    b.box(x,lo-.242,.249,.109,.034,.048,bronze)
  }
  b.panel(0,center,.104,width-.12,h-.09,stained?tex(41):frost)
  for(const s of [-1,1])b.box(s*(width/2-.047),center,.132,.108,h+.05,.169,mahog)
  for(let i=-1;i<2;i++)b.box(i*width/4,center,.134,.033,h,.043,0x442d26)
  for(let i=-1;i<2;i++)b.box(0,center+i*h/4,.149,width,.038,.048,walnut)
  b.box(0,lo,.102,width+.19,.118,.334,walnut)
  b.box(0,lo+.019,.18,width+.278,.071,.356,bronze)
  b.box(0,top,.127,width+.165,.166,.181,mahog)
  b.box(0,top+.096,.144,width+.244,.052,.206,bronze)
  b.box(0,center,.184,.071,h,.057,wood(0xb38670))
  b.box(0,center,.216,.014,h,.012,bronze)
  if(!stained){
    b.box(0,center-.034,.232,.082,.177,.033,bronze)
    b.cyl(0,center,.264,.019,.086,brass,.019,8,half)
    b.box(.057,center,.301,.131,.029,.037,gold)
    b.orb(.132,center,.301,.031,.022,.026,brass,8)
  }
  b.light('window',0,center,.28,4.9,0)
  if(curtain){
    if(suiteCurtains(b,width,top))return
    b.cyl(0,top+.165,.313,.029,width+.788,gold,.026,12,0,half)
    for(const side of [-1,1]){
      b.orb(side*(width/2+.433),top+.165,.313,.086,.068,.068,brass)
      for(let j=0;j<8;j++){
        let u=(j-3.5)*.079
        const rows:[number,number,number,number,number][]=[
          [.08,.098,.091,width/2+.052+u*1.17,.303],[.173,.096,.085,width/2+.046+u*1.1,.297],
          [1.22,.058,.058,width/2+.095+u*.66,.292],[1.36,.057,.057,width/2+.11+u*.66,.29],
          [1.62,.075,.069,width/2+.027+u*.78,.286],[top-.3,.089,.078,width/2-.085+u,.288],[top+.144,.082,.075,width/2-.109+u,.29]]
        for(let r of rows){ r[3]*=side; r[4]+=sin(j*2.1)*.038 }
        braw(b,rows,j===0?gold:col)
      }
      b.orb(side*(width/2+.088),1.323,.316,.253,.063,.145,gold)
      b.cyl(side*(width/2-.047),1.179,.453,.011,.278,brass)
      b.cyl(side*(width/2-.047),1.058,.453,.041,.136,gold,.014)
    }
  }
}
function braw(b:Bench,rows:[number,number,number,number,number][],col:number){
 for(let i=1;i<rows.length;i++){
   const [y,w,,x,z]=rows[i-1],[ny,nw,,nx,nz]=rows[i]
   b.bar([x,y,z],[nx,ny,nz],w,col,nw,9)
 }
}
function wall(b:Bench,r:Room,side:0|1|2|3){
  const along=side%2?r.d:r.w
  const depth=side%2?r.w:r.d
  const width=along/2,h=r.id==='hall'?hallRoof:r.h
  b.group(0,0,0,-side*half,()=>b.group(0,0,-depth/2,0,()=>{
    b.begin(r.id,'wall',side)
    const openings=(holes[r.id]?.[side]||[]).map(h=>({...h,x:h.x*(side>1?-1:1)})).sort((a,b)=>a.x-b.x)
    let from=-width
    for(const o of openings){
      panels(b,from,o.x-o.size/2,h,r)
      const dr=o.kind==='door'
      const upper=o.top
      b.group(o.x,0,0,0,()=>{
        b.box(0,(upper+h)/2,.038,o.size,h-upper,.108,wallColors[r.id][0])
        if(r.id==='hall'){
          b.panel(0,(upper+h)/2,.094,o.size,h-upper,tex(7,0xcacabc,o.size/2.3,(h-upper)/2.3))
        }
        // 墙上的檐线跨过门窗，转角仰看时不再露出截面。
        if(r.id!=='shed'&&r.id!=='generator'){
          for(const [y,size,z,color] of [[h-.39,.044,.146,brass],[h-.287,.133,.164,mahog],[h-.18,.084,.212,gold],[h-.09,.114,.238,wallColors[r.id][1]],[h-.015,.055,.242,bronze]]){
            if(y-size/2>upper+(dr?.27:.10))b.box(0,y,z,o.size,size,.119,color)
          }
        }
        if(dr)jamb(b,o.size,upper)
        else{
          const plain=['glass','generator','shed','kitchen','rear','east'].includes(r.id)
          windowFrame(b,o.size,upper,['maid','butler','doctor'].includes(r.id)?0x36565a:0x781f32,r.id==='shed'?'shed':o.kind,!plain&&r.id!=='hall')
        }
      })
      from=o.x+o.size/2
    }
    // 西墙局部坐标 +X 朝北。给折廊留真实洞口，含前缘扶手和木梁的厚度。
    if(r.id==='hall'&&side===3){
      panels(b,from,3.81,h,r)
      panels(b,3.81,width,3.685,r,true)
    }else panels(b,from,width,h,r)
    passageBays(b,r,side,openings,along)
    if(r.id==='hall'){
      for(const t of [-1,1]){
        const x=t*(width-.28)
        const cut=(side===0&&t<0)||(side===3&&t>0)
        const top=cut?3.66:h
        b.box(x,top/2,.234,.386,top,.354,wood())
        for(const dx of [-.178,.178])b.box(x+dx,top/2,.407,.027,top,.023,gold)
        for(const y of [.18,1.05,...(cut?[]:[4.07]),top-.32])b.box(x,y,.249,.528,.194,.486,mahog)
        if(side!==0&&!(side===1&&t<0))sconce(b,t*(side===2?1.82:1.49),2.22,.131,4.1)
      }
      if(side===0) {
        frame(b,0,5.355,.124,1.19,1.41,tex(28))
        for(const x of [-1.62,1.62])sconce(b,x,2.38,.12,4.8)
      }
      if(side===2)for(const x of [-3.78,3.78])frame(b,x,2.495,.127,2.22,1.59,tex(x<0?29:30))
    }
  }))
}
export function buildRoom(b:Bench,r:Room) {
  flooring(b,r)
  for(const i of [0,1,2,3] as const)wall(b,r,i)
  // 暖房与柴棚分别使用弧形内顶和山墙。西翼楼板外皮不能高过楼上完成面。
  if(r.id==='glass'||r.id==='shed')return
  b.begin(r.id,'high')
  const h=r.id==='hall'?hallRoof:r.h
  b.box(0,h+.024,0,r.w,.058,r.d,0x4a322b)
  const n=Math.max(1,Math.floor(r.d/2.84))
  if(r.id==='generator'){
    for(let i=0;i<n;i++)b.box(0,h-.174,((i+.5)/n-.5)*r.d,r.w,.31,.28,mahog)
    return
  }
  const m=Math.max(1,Math.round(r.w/3.4))
  const w=r.w/m,d=r.d/n
  for(let i=0;i<m;i++)for(let j=0;j<n;j++){
    const x=(i+.5)*w-r.w/2,z=(j+.5)*d-r.d/2
    b.box(x,h-.02,z,w-.06,.044,d-.06,r.id==='kitchen'?0xc5bea5:0xb99b75)
    for(const sign of [-1,1]){
      b.box(x+sign*(w*.5-.137),h-.073,z,.055,.063,d-.251,bronze)
      b.box(x,h-.073,z+sign*(d*.5-.137),w-.251,.063,.054,bronze)
    }
    b.cyl(x,h-.071,z,.129,.065,mahog,.184,20)
    b.ring(x,h-.095,z,.146,.013,brass,half,20)
  }
  for(let i=0;i<=m;i++)b.box(i*w-r.w/2,h-.113,0,.162,.21,r.d,mahog)
  for(let j=0;j<=n;j++)b.box(0,h-.117,j*d-r.d/2,r.w,.217,.162,mahog)
}

