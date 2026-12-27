import type {Room} from '../commons/places'
import {wallColors,type Opening} from './plan'
import type {Place} from '../commons/places'
import {enamelPlate} from './circulation-letters'
import {Bench,brass,bronze,gold,half,mahog,pi,tex,wood} from './workshop'
import {frame,sconce} from './luminaires'
import {radiator} from './circulation-arches'
import {winterRack} from './circulation-hall'
import {herbarium,houseBells,linen,manorRelief} from './circulation-cases'

// 回廊的酒红织毯和黄铜星花留在二楼，底层按翼区分滚边、地毯和门牌釉色。
const family:Record<string,[number,number,number]>={
  west:[0x344c66,0x9dabbe,1],east:[0x204f4f,0xb3c4b9,1],
  rear:[0x603e2f,0xc9af96,3],vestibule:[0x632736,0xe2bd99,1],corridor:[0x204f4f,0xcac4ae,1]
}
const signs=[-1,1]
export function wingColour(room:string){return family[room][0]}
export function passageRug(b:Bench,r:Room){
  if(!family[r.id])return
  const [enamel,tone,slot]=family[r.id]
  const length=Math.max(r.w,r.d)-.86,n=Math.max(1,Math.round(length/5))
  const width=r.id==='rear'?1.51:r.id==='vestibule'?1.68:1.83
  b.group(0,0,0,r.w>r.d?half:0,()=>{
    b.box(0,.008,0,width,.014,length,enamel)
    for(let i=0;i<n;i++){
      const z=(i-(n-1)/2)*length/n
      b.tile(0,.016,z,width-.136,length/n-.026,tex(slot,tone))
    }
    for(const s of signs){
      b.tile(s*(width/2-.04),.017,0,.012,length-.04,0xdab781)
      b.tile(0,.017,s*(length/2-.021),width-.07,.011,0xdab781)
      for(let i=1;i<n;i++)b.tile(s*(width/2-.055),.018,length*(i/n-.5),.063,.063,0xdab781,pi/4)
    }
  })
}

// 东翼有两条平行的长廊，通往同一处的门使用同一块目的地铭牌。
// 客房用罗马序号，不在门上提前透露到访者身份。
const eastWing:Record<number,string>={
  0:'KITCHEN',8:'DINING ROOM',12:'GALLERY',17.5:'IV',24.5:'V',32:'VI'
}
function destination(room:string,side:number,z:number){
  if(room==='east'){
    if(side===1)return eastWing[z]
    return z===0?'GRAND HALL':z===8?'VESTIBULE':'GARDEN'
  }
  if(room==='rear')return side===2?'VII':eastWing[z]
  if(room==='west')return side===1?'GRAND HALL':z===0?'STUDY':'STEWARD'
  if(room==='vestibule')return ['GRAND HALL','EAST WING','SOUTH GATE'][side]
  return ['DINING ROOM','SERVICE','IV','EAST WING'][side]
}
export function doorBadge(b:Bench,room:string,side:number,w:number,h:number){
  if(!family[room])return
  const title=destination(room,side,Math.round(b.locate(0,0,0)[2]*2)/2)
  const width=Math.min(w-.29,Math.max(.625,.306+.129*title.length))
  const c=family[room][0]
  const [,,slot]=wallColors[room as Place]
  if(h<3)b.panel(0,(h+3.49)/2,.095,w,3.49-h,tex(slot,slot===6?0xf2eadb:0xcdccaf,w/2.3,(3.49-h)/2.3))
  enamelPlate(b,title,h+.123,.275,width,c,.259)
  for(const s of signs){
    const len=(w-width)/2+.046
    b.box(s*(width+len)*.5,h+.123,.26,len,.023,.028,brass)
    b.box(s*(w/2+.051),h+.123,.268,.086,.086,.036,bronze,0,0,pi/4)
  }
}

function pier(b:Bench,x:number,c:number){
  b.box(x,2.266,.12,.155,2.303,.078,wood(0xb1856b))
  b.box(x,2.248,.167,.105,2.142,.018,c)
  for(const s of signs)b.box(x+.049*s,2.248,.183,.009,2.111,.017,bronze)
  for(const y of [1.17,3.304]){
    b.box(x,y,.177,.208,.087,.102,mahog)
    b.box(x,y+.043,.185,.211,.017,.105,gold)
  }
}

export function passageBays(b:Bench,r:Room,side:number,openings:Opening[],along:number){
  if(r.id==='corridor'&&side===2)manorRelief(b)
  if(!family[r.id]||side%2===0||along<5)return
  if(r.id==='east'||r.id==='rear'){
    for(const o of openings)if(o.kind==='window')b.group(o.x,0,0,0,()=>radiator(b))
  }
  const c=family[r.id][0],service=r.id==='rear'
  let left=-along/2+.38
  for(let i=0;i<=openings.length;i++){
    const o=openings[i],right=o?o.x-o.size/2-.32:along/2-.38
    const span=right-left
    // 窗帘、门套和转角各自留空，长墙按实际开间分格。
    if(span>1.1){
      const count=Math.max(1,Math.round(span/3.16))
      for(let j=0;j<count;j++){
        const x=left+span*(j+.5)/count,w=span/count
        if(j>0)pier(b,x-w/2,c)
        const z=r.z+(side===1?x:-x)
        if(r.id==='west'&&side===3&&z<0){
          herbarium(b,x,3,0)
        }else if(r.id==='west'&&side===1&&z>1&&z<4){
          herbarium(b,x,2,1)
        }else if(r.id==='east'&&side===1&&z>19&&z<23){
          herbarium(b,x,3,2)
        }else if(service&&side===3&&z>4&&z<7){
          houseBells(b,x)
        }else if(service&&side===3&&z>19&&z<22){
          linen(b,x)
        }else if(!service&&w>2.08&&(i+j+side)%3===1){
          const width=Math.min(1.51,w-.53)
          frame(b,x,2.154,.13,width,.746*width,tex(27+(i+j)%4,0xfff4df))
          b.box(x,2.007-.373*width,.171,.257,.061,.036,bronze)
        }else if((i+j+side)%3===0){
          pier(b,x,c)
          sconce(b,x,2.08,.211,3.47)
        }else if(w>1.42){
          const inner=w-.352
          for(const s of signs){
            b.box(x+s*inner/2,2.251,.107,.022,1.847,.025,bronze)
            b.box(x,2.251+s*.921,.107,inner,.023,.025,bronze)
          }
          b.box(x,3.165,.135,.104,.104,.039,c,0,0,pi/4)
          b.box(x,3.165,.159,.043,.043,.014,brass,0,0,pi/4)
        }
      }
    }
    if(o)left=o.x+o.size/2+.32
  }
}

// 前厅北墙的寄衣格，帽钩和搁板避开主门到大厅的中轴。
export function coatRail(b:Bench){
  b.group(-3.483,0,-2,0,()=>{
    winterRack(b)
    b.box(0,1.93,.137,2.48,1.574,.083,wood(0xae866a,2,1))
    b.box(0,1.933,.184,2.357,1.466,.027,0x273e3e)
    b.box(0,2.622,.303,2.621,.077,.443,mahog)
    b.box(0,2.609,.526,2.643,.023,.026,brass)
    b.box(0,2.143,.217,2.483,.189,.079,wood())
    for(const s of signs){
      b.box(s*1.18,1.917,.231,.098,1.473,.119,mahog)
      b.bar([s*1.16,2.243,.266],[s*1.16,2.61,.485],.028,bronze)
    }
    for(let i=-2;i<=2;i++){
      const x=i*.466
      b.box(x,1.611,.204,.014,.786,.019,bronze)
      b.orb(x,2.135,.251,.056,.083,.027,bronze,9)
      b.cable([[x,2.154,.26],[x,2.094,.357],[x,2.109,.409],[x,2.19,.445]],.017,gold,8)
      b.orb(x,2.198,.445,.034,.034,.033,brass,8)
    }
  })
}
