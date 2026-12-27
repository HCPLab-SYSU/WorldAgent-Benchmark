import {Bench,brass,bronze,ebony,gold,half,mahog,pi,wood,cos,sin,walnut,tex} from './workshop'
import {enamelPlate} from './circulation-letters'
import {PlaneGeometry} from 'three'

const pair=[-1,1]
const green=0x143633

// 取整毯中央连续花地，每两级折返一次纹样。横向滚边保持完整，
// 不在每个踢面和踏面上重复整块毯子的端饰。
export function runner(b:Bench,x:number,y:number,z:number,width:number,length:number,
  yaw:number,vertical:boolean,quarter:number,count=1){
  const strip=new PlaneGeometry(1,1,1,count)
  const uv=strip.getAttribute('uv')
  for(let i=0;i<uv.count;i++){
    const t=(quarter+Math.round(uv.getY(i)*count))%8
    uv.setY(i,.301+Math.min(t,8-t)*.0995)
  }
  b.add(strip,x,y,z,width,length,1,tex(0,vertical?0xc5948c:0xd5aba6),yaw,vertical?0:-half)
}

// 两段楼梯共用的压毯杆，端座压在毯边以外的木踏面上。
export function stairRod(b:Bench,x:number,y:number,z:number,end:number){
  b.cyl(x,y+.021,z+.021,.012,2*end,gold,.012,8,0,half)
  for(const s of pair){
    const u=x+s*end
    b.box(u,y+.004,z+.025,.052,.026,.058,bronze)
    b.cyl(u,y+.021,z+.021,.022,.036,brass,.022,8,0,half)
    b.cyl(u+s*.026,y+.021,z+.021,.016,.024,bronze,.016,8,0,half)
  }
}

// 车木顶珠用黄铜压脚和细腰收边。高廊按自身栏杆尺度缩小。
export function railCrown(b:Bench,x:number,y:number,z:number,scale=1){
  b.group(x,y,z,0,()=>{
    b.turn(0,0,0,[[0,.119],[.018,.124],[.031,.121],[.046,.092],[.082,.061],
      [.094,.071],[.115,.071]],bronze,16)
    b.turn(0,0,0,[[.101,.055],[.119,.079],[.168,.11],[.204,.113],[.239,.101],
      [.277,.062],[.284,.047]],wood(0xc49773),20)
    b.cyl(0,.109,0,.083,.021,gold,.079,16)
    b.cyl(0,.194,0,.115,.016,brass,.116,20)
    b.turn(0,0,0,[[.271,.069],[.291,.058],[.298,.042],[.308,.045],
      [.321,.033],[.333,0]],gold,16)
  },0,0,scale)
}

// 琴与坐凳同置于一块羊毛毯，方向和高度与 hall.gd 中的乐器一致。
export function musicCarpet(b:Bench){
  b.group(-3.76,0,3.59,28*pi/180,()=>{
    const w=2.143,d=3.409
    b.box(0,.004,0,w,.01,d,0x44252b)
    b.tile(0,.012,0,w-.046,d-.058,tex(2,0xe3caaa))
    for(const s of pair){
      b.tile(s*(w/2-.018),.011,0,.017,d-.027,0xae7542)
      b.tile(0,.011,s*(d/2-.018),w-.027,.019,0xae7542)
      // 每束流苏一片，边缘收进角部，避免几何深入钢琴脚轮。
      for(let i=-52;i<=52;i++){
        const x=i*.02,z=d/2*s,tip=z+s*(.042+.009*sin(i*2.3))
        b.face([x-.008,.008,z],[x+.008,.008,z],[x+.007,.002,tip],[x-.005,.002,tip],0xd3b88a)
      }
    }
  })
}

function lyre(b:Bench){
  for(const s of pair){
    b.cable([[0,-.283,.054],[s*.178,-.224,.063],[s*.248,-.094,.063],
      [s*.191,.152,.064],[s*.206,.256,.064],[s*.296,.286,.064]],.029,bronze,12)
    b.cable([[0,-.268,.081],[s*.161,-.204,.086],[s*.215,-.094,.086],
      [s*.164,.165,.084],[s*.206,.256,.084]],.011,brass,10)
    b.ring(s*.295,.243,.07,.041,.012,gold,0,12)
  }
  for(let i=-3;i<=3;i++){
    b.box(i*.042,.013,.067,.009,.39,.01,brass)
    b.orb(i*.042,.216,.069,.013,.022,.013,bronze,7)
  }
  b.box(0,.193,.071,.449,.038,.039,gold)
  b.box(0,-.179,.072,.375,.044,.039,gold)
  b.box(0,-.287,.067,.33,.051,.063,bronze)
  b.box(0,-.328,.067,.424,.044,.066,brass)
}

function wreath(b:Bench){
  for(const s of pair){
    b.cable([[-s*.097,-.376,.035],[s*.292,-.294,.034],[s*.429,-.081,.034],
      [s*.409,.194,.034],[s*.221,.373,.034]],.011,bronze,15)
    for(let j=0;j<10;j++){
      const a=-1.266+j*.249
      b.orb(s*.429*cos(a),.391*sin(a),.054,.032,.085,.021,
        j%2?bronze:gold,8,0,0,s*(a+(j%2?.38:-.31)))
    }
  }
}

// 门洞上方接通护墙横档。琴徽沿二层高度可见，较低的一块名牌只服务于地面来向。
export function hallFrieze(b:Bench){
  for(const side of [1,2,3]){
    const w=side===2?2.62:2.14
    b.onWall(side,()=>b.group(0,0,0,-side*half,()=>b.group(0,0,side===2?-6:-6.5,0,()=>{
      for(const [y,c] of [[4.07,walnut],[4.12,brass],[4.22,mahog]])b.box(0,y,.16,w,.086,.136,c)
      b.box(0,4.77,.12,w,1.16,.10,wood(0x80544a,2,1))
      b.box(0,4.79,.173,w-.077,1.034,.037,green)
      for(const s of pair){
        b.box(0,4.79+s*.495,.202,w-.094,.021,.021,bronze)
        b.box(s*(w*.5-.063),4.79,.202,.023,.989,.022,bronze)
        b.box(s*(w*.25+.238),4.79,.207,w*.5-.567,.018,.024,bronze)
        b.box(s*(w*.5-.212),4.79,.224,.124,.124,.025,gold,0,0,pi/4)
        b.box(s*(w*.5-.212),4.79,.241,.074,.074,.019,green,0,0,pi/4)
      }
      b.group(0,4.79,.195,0,()=>{
        wreath(b)
        if(side===2)lyre(b)
        else{
          b.disk(0,0,.009,.298,ebony,0,32)
          b.ring(0,0,.028,.302,.017,gold,0,28)
          for(let j=0;j<8;j++){
            const a=j*pi/4
            b.orb(.163*sin(a),.163*cos(a),.044,.039,.115,.021,j%2?bronze:brass,8,0,0,-a)
          }
          b.orb(0,0,.051,.062,.062,.036,brass,10)
        }
      })
      enamelPlate(b,['','EAST WING','VESTIBULE','WEST WING'][side],side===2?3.737:3.584,.127,1.52,green,.287)
    })))
  }
}

// 门厅衣帽格的冬装。搁板、布料和伞架共用原来的挂衣墙，前缘不超过帽钩所在的区域。
export function winterRack(b:Bench){
  const felt=0x252736
  b.group(.652,2.674,.322,-.215,()=>{
    b.orb(0,0,0,.219,.024,.168,felt,18)
    b.turn(0,0,0,[[.005,.124],[.057,.12],[.136,.134],[.192,.14],[.2,.126]],felt,18)
    b.cyl(0,.194,0,.127,.01,felt,.127,18)
    b.cyl(0,.046,0,.123,.047,0x643330,.123,18)
    b.box(0,.048,.124,.046,.024,.012,bronze)
  })
  // 围巾从铜钩两面落下。用前后两条曲线区分两端，避免上下重合。
  for(const s of pair){
    const x=-.464+s*.079,y=s<0?.934:1.258
    for(let i=0;i<6;i++){
      const p=(i-2.5)*.028,z=.372+s*.041+.008*cos(i*2.3),c=i===0||i===5?0xb78d5e:0x6e2131
      b.cable([[-.464+p*.29,2.176,.397],[x+p*.58,2.117,z],
        [x+p,1.776,z-.049],[x+p+.028,1.404,z-.031],[x+p+.026,y,z]],.018,c,10)
      b.bar([x+p+.026,y,z],[x+p+.034,y-.072,z+.01],.008,0xc58c57,.005,5)
    }
    b.box(x+.026,y+.054,.372+s*.041,.168,.021,.052,bronze)
  }
  b.group(.792,0,.377,0,()=>{
    b.cyl(0,.057,0,.144,.069,mahog,.138,16)
    for(const y of [.079,.139,.462,.508])b.ring(0,y,0,.133,.012,gold,half,16)
    for(let i=0;i<8;i++)b.cyl(.133*sin(i*pi/4),.285,.133*cos(i*pi/4),.009,.434,bronze,.009,6)
    for(const s of pair){
      const x=s*.069
      b.bar([x,.092,0],[x,.976,0],.011,bronze)
      b.cyl(x,.517,0,.018,.711,s>0?0x293842:0x613534,.059,9)
      b.cyl(x,.741,0,.049,.029,mahog,.049,9)
      b.cable([[x,.92,0],[x,.995,0],[x+s*.05,1.023,0],[x+s*.093,1.004,0],[x+s*.097,.961,0]],.014,gold,9)
    }
  })
}

// 东侧观景台原有的一段盲墙作为瓷盘陈列龛，柜沿离墙不超过三十九厘米。
export function porcelain(b:Bench){
  b.onWall(1,()=>b.group(6.5,4.527,-3.412,-half,()=>{
    const blue=0x21395b,milk=0xf1e5c9
    b.box(0,0,.207,2.512,1.302,.083,mahog)
    b.box(0,0,.254,2.331,1.173,.026,0x102931)
    for(const s of pair){
      b.box(0,s*.647,.264,2.594,.092,.217,wood(0xc29271))
      b.box(0,s*.614,.374,2.612,.023,.023,gold)
      b.box(1.199*s,0,.282,.112,1.241,.169,wood(0xb18362))
      b.box(1.199*s,0,.372,.023,1.207,.019,bronze)
    }
    for(const i of [-1,0,1]){
      const r=i===0?.469:.293,x=.816*i
      b.group(x,0,.275,0,()=>{
        b.cyl(0,0,.024,r*.96,.061,milk,r,32,half)
        b.disk(0,0,.057,r*.934,blue,0,32)
        b.disk(0,0,.06,r*.743,milk,0,32)
        for(const k of [.686,.942])b.ring(0,0,.061,r*k,.007,gold,0,28)
        for(let j=0;j<16;j++){
          const a=j*pi/8
          b.box(.842*r*sin(a),.842*r*cos(a),.062,.074*r,.074*r,.006,milk,0,0,pi/4-a)
        }
        const lobes=i===0?8:6
        for(let j=0;j<lobes;j++){
          const a=j*2*pi/lobes
          b.orb(.333*r*sin(a),.333*r*cos(a),.067,.094*r,.267*r,.007,
            j%2?blue:0x306285,8,0,0,-a)
        }
        b.disk(0,0,.075,.116*r,gold,0,16)
        for(const s of pair)b.box(.404*r*s,-r*.89,.057,.034,.081,.059,bronze)
      })
    }
  }))
}
