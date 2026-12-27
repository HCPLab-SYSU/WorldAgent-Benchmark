import {Bench,brass,bronze,gold,mahog,half,pi,wood,cos,sin,ebony,type Vec} from './workshop'
import type {Room} from '../commons/places'

// 开间按世界坐标手工排，留出吊灯半径及门扇开启空间。穿行的中段不加立柱。
const spans:Record<string,number[]>={west:[1.748],east:[3.77,16.08,28.25],rear:[1.61,13.61]}

// 按椭圆法线偏移截面，保证拱腰与拱顶的压条同宽。
function archivolt(b:Bench,y0:number,rise:number,rad:number,colour:number,soffit:boolean){
  const point=(i:number,offset:number,z:number):Vec=>{
    const a=pi*i/28,x=-cos(a),y=sin(a)
    const k=offset/Math.hypot(x*rise,y*rad)
    return [x*(rad+k*rise),y0+y*(rise+k*rad),z]
  }
  const profile=[
    [-.051,.112],[-.047,.151],[-.024,.165],[-.012,.165],[.007,.141],[.062,.141],
    [.079,.157],[.096,.157],[.109,.115]
  ]
  for(let i=0;i<28;i++){
    const p=point(i,0,.115),q=point(i+1,0,.115)
    b.face(p,q,[q[0],3.513,.115],[p[0],3.513,.115],colour)
    if(soffit){
      for(const s of [-1,1]){
        b.face(point(i,-.051,s*.112),point(i+1,-.051,s*.112),point(i+1,-.051,s*.075),point(i,-.051,s*.075),mahog)
      }
      b.face(point(i,-.051,-.075),point(i+1,-.051,-.075),point(i+1,-.051,.075),point(i,-.051,.075),wood(0xca996c,.21,.13))
    }
    const finishes=[mahog,bronze,gold,ebony,wood(i%4<2?0xd1a37d:0xb78766,.18,.12),mahog,gold,bronze]
    for(let j=0;j<finishes.length;j++){
      const [a,z]=profile[j],[c,u]=profile[j+1]
      b.face(point(i,a,z),point(i+1,a,z),point(i+1,c,u),point(i,c,u),finishes[j])
    }
    if(i>0&&i%2===0){
      b.face(point(i-.021,0,.143),point(i+.021,0,.143),point(i+.021,.067,.143),point(i-.021,.067,.143),ebony)
    }
  }
}

export function arcades(b:Bench,r:Room,colour:number){
  const service=r.id==='rear'
  for(const z of spans[r.id]??[])b.group(0,0,z-r.z,0,()=>{
    const top=service?3.34:3.395,rise=service?.476:.836
    const y0=top-rise,rad=1.228
    b.box(0,3.509,0,2.79,.294,.224,wood(0xb48a74,2.3,.24))
    for(const s of [-1,1]){
      b.box(1.279*s,y0+.417,0,.198,.982,.249,mahog)
      // 把悬空的拱脚落到护墙板横档，与窗台和门扇保持间距。
      const h=y0-1.177
      b.box(1.336*s,1.081+h*.5,0,.126,h,.206,wood(0xc69572,.2,1.65))
      b.box(1.271*s,1.081+h*.5,0,.018,h,.126,colour)
      for(const side of [-1,1]){
        b.box(1.269*s,1.081+h*.5,.069*side,.018,h,.017,bronze)
        b.box(1.332*s,1.081+h*.5,.111*side,.094,h,.019,mahog)
      }
      b.box(1.329*s,1.151,0,.163,.104,.242,mahog)
      b.box(1.329*s,1.211,0,.163,.019,.246,gold)
      for(const [y,h,w,m] of [[-.083,.069,.235,bronze],[-.016,.064,.298,mahog],[.033,.029,.319,brass]]){
        b.box(1.271*s,y0+y,0,w,h,.303,m)
      }
      b.box(0,3.548,s*.127,2.678,.023,.031,bronze)
      // 深色拱腹和两侧镀金压条一起连续翻过门心，双向通过时均能看见内弧。
      b.group(0,0,0,s>0?0:pi,()=>{
        archivolt(b,y0,rise,rad,colour,s>0)
        for(const k of [-1,1]){
          const x=k*1.099,y=3.247
          b.cyl(x,y,.133,.114,.046,bronze,.096,16,half)
          b.disk(x,y,.158,.084,mahog,0,16)
          b.box(x,y,.169,.083,.083,.024,brass,0,0,pi*.25)
        }
        const base=top-.093
        b.box(0,(base+3.552)/2,.158,.198,3.552-base,.094,mahog)
        b.box(0,base+.008,.16,.229,.034,.126,bronze)
        b.box(0,3.549,.16,.268,.039,.137,wood())
        b.box(0,top+.026,.211,.128,.128,.028,bronze,0,0,pi*.25)
        b.orb(0,top+.026,.231,.045,.045,.025,brass,8)
      })
    }
  })
}

// 高脚铸铁片和成对供回水管。最高点低于窗台，阀门位于窗侧。
export function radiator(b:Bench){
  const black=0x283135,edge=0x50504b
  for(const s of [-1,1]){
    b.box(s*.457,.109,.272,.084,.214,.123,black)
    b.box(s*.457,.033,.272,.117,.053,.174,edge)
    b.cyl(s*.694,.197,.253,.029,.392,bronze,.029,9)
    b.cyl(s*.694,.059,.253,.051,.071,black,.051,9)
    b.bar([s*.53,.346,.254],[s*.694,.346,.254],.029,bronze)
    b.cyl(s*.694,.375,.253,.041,.089,gold,.041,8)
    b.cyl(s*.694,.427,.253,.011,.076,bronze,.011,8)
    b.ring(s*.694,.456,.253,.048,.009,black,half,12)
    for(let j=0;j<3;j++)b.box(s*.694,.456,.253,.092,.016,.011,edge,j*pi/3)
  }
  for(const y of [.153,.474])b.cyl(0,y,.249,.054,1.221,black,.054,8,0,half)
  for(let j=-6;j<=6;j++){
    const x=j*.091
    b.box(x,.315,.251,.069,.352,.119,black)
    b.box(x,.319,.313,.045,.372,.021,edge)
    for(const y of [.159,.479])b.cyl(x,y,.256,.076,.074,black,.076,8,0,half)
  }
}
