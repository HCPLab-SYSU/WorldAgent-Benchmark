import {Bench,mahog,brass,bronze,ebony,gold,half,sin,cos,TWO,tex,type Finish} from './workshop'
export function frame(b:Bench,x:number,y:number,z:number,w:number,h:number,mat:Finish){
  b.group(x,y,z,0,()=>{
    const rail=(d:number,sz:number,c:number)=>{
      for(const s of [-1,1]){
        b.box(s*(w/2+sz/2),0,d,sz,h+2*sz,.054,c)
        b.box(0,s*(h/2+sz/2),d,w,sz,.054,c)
      }
    }
    b.box(0,0,0,w+.19,h+.19,.067,mahog)
    rail(.037,.084,bronze);rail(.069,.047,gold);rail(.087,.023,brass)
    b.panel(0,0,.095,w,h,mat)
  })
}
// 乳白玻璃和压边共用同一条回转轮廓，熄灯后保留灯罩的本色。
const opal=tex(32,0xe8d9c8)
function tulip(b:Bench,y:number,z:number,large:boolean){
  const n=large?16:12
  b.turn(0,y,z,[[-.166,.02],[-.142,.049],[-.118,.084],[-.098,.088],[-.091,.08]],bronze,n)
  b.cyl(0,y-.098,z,.091,.013,brass,.091,n)
  b.turn(0,y,z,[[-.098,.078],[-.061,.109],[.004,.123],[.054,.118],[.113,.082],[.128,.082]],opal,n)
  b.turn(0,y,z,[[.114,.084],[.128,.09],[.136,.064],[.146,.032],[.166,.021],[.177,.001]],gold,n)
  if(large){
    b.cyl(0,y+.121,z,.091,.009,brass,.091,n)
    for(let k=0;k<4;k++)b.group(0,y,z,TWO*k/4,()=>{
      b.cable([[0,-.101,.081],[0,-.057,.112],[0,.008,.124],[0,.057,.118],[0,.122,.083]],.0048,bronze,5)
    })
  }
}
export function sconce(b:Bench,x:number,y:number,z:number,r=3){
  b.group(x,y,z,0,()=>{
    b.orb(0,0,0,.098,.214,.044,bronze)
    b.orb(0,0,.026,.079,.182,.033,gold)
    b.orb(0,0,.044,.066,.154,.025,ebony)
    for(const s of [-1,1])b.orb(0,s*.119,.06,.017,.017,.012,brass,7)
    b.cable([[0,-.055,.046],[0,-.114,.137],[0,-.112,.221],[0,-.058,.268],[0,.041,.27]],.021,gold,9)
    b.cable([[0,.064,.047],[0,.019,.131],[0,-.069,.172],[0,-.111,.208]],.011,bronze,6)
    b.cyl(0,.019,.27,.041,.024,brass,.034,10)
    tulip(b,.184,.27,true)
    // 光心向室内错开，双面投影的灯罩就不会把整盏灯封在里面。
    b.light('bulb',0,.13,.515,r,.24)
  })
}
export function chandelier(b:Bench,x:number,y:number,z:number,drop:number,count=8,size=1){
 b.group(x,y-drop,z,0,()=>{
   const tall=size>1,stem=drop/size
   b.cyl(0,(stem+.4)/2,0,.023,Math.max(.001,stem-.4),gold,.021,8)
   b.turn(0,stem,0,[[-.186,.027],[-.143,.063],[-.126,.052],[-.077,.146],[-.052,.226],[-.024,.25],[.018,.25]],bronze)
   b.cyl(0,stem-.045,0,.245,.014,brass,.245)
   if(tall)for(let k=0;k<4;k++)b.group(0,0,0,TWO*k/4,()=>{
     b.cable([[0,stem-.122,.053],[0,.98,.202],[0,.487,.341],[0,.064,.51]],.012,bronze,8)
   })
   b.turn(0,0,0,[[-.51,.012],[-.44,.068],[-.41,.045],[-.36,.159],[-.33,.164],[-.28,.114],[-.18,.085],[.015,.26],[.09,.25],[.203,.102],[.37,.095],[.41,.171],[.453,.042],[.51,.055]],gold)
   b.ring(0,.022,0,.51,.032,bronze,half)
   b.ring(0,.071,0,.51,.012,brass,half)
   for(let k=0;k<count;k++)b.group(0,0,0,k*TWO/count,()=>{
     b.cable([[0,-.23,.055],[0,-.1,.37],[0,.021,.54],[0,-.04,.74],[0,.06,.83]],.025,gold,8)
     b.cable([[0,.39,.09],[0,.09,.28],[0,.077,.5]],.015,brass,6)
     tulip(b,.218,.83,tall)
     b.cyl(0,-.127,.51,.011,.26,brass,.013,5)
     b.turn(0,-.27,.51,[[-.124,.001],[.008,.042],[.042,.021],[.051,.009]],0xe7d7b4,6)
     if(tall){
       const a=TWO/count
       b.cable([[0,.015,.51],[.51*sin(a/2),-.113,.51*cos(a/2)],[.51*sin(a),.015,.51*cos(a)]],.009,brass,6)
     }
     b.light('bulb',0,.218,.83,0,.18*size)
   })
   b.turn(0,0,0,[[-.312,.114],[-.273,.202],[-.209,.273],[-.09,.304],[-.052,.291]],opal,20)
   b.turn(0,0,0,[[-.078,.301],[-.063,.322],[-.044,.321],[-.034,.274],[.016,.238]],bronze,20)
   b.cyl(0,-.044,0,.324,.012,brass,.324,20)
   b.light('bulb',0,tall?-.672:-.897,0,tall?6.45:5.25,.44*size)
 },0,0,size)
}
export function fern(b:Bench,x:number,z:number,size=1,pot=0x375260,y=0){
 b.group(x,y,z,0,()=>{
  b.turn(0,0,0,[[.01,.202],[.044,.225],[.064,.181],[.327,.277],[.45,.286],[.475,.307],[.56,.302],[.59,.28],[.58,.258]],pot,18)
  b.cyl(0,.555,0,.258,.04,0x281916)
  for(const h of [.09,.41,.558])b.ring(0,h,0,h===.09?.201:.29,.012,gold,half,18)
  for(let j=0;j<21;j++){
   const a=2.4*j,l=.45+b.r*.39,h=.46+b.r*.71
   const c=[0x438047,0x6e964c,0x345e3b,0x90ad57,0x467048][j%5]
   b.group(0,.55,0,a,()=>{
    let p=[0,0,0] as [number,number,number]
    for(let k=1;k<=7;k++){
      const t=k/7;const q:[number,number,number]=[.1*t*t,h*(t*1.87-1.4*t*t),l*t]
      b.bar(p,q,.012,c,.005,4)
      const u=.18*(1.15-t*.86)
      for(const s of [-1,1]){
        b.face(p,[q[0]+s*u,q[1]-.07,q[2]-.09], [q[0]+s*u*.89,q[1]-.053,q[2]+.08],q,c)
      }
      p=q
    }
   })
  }
 },0,0,size)
}

