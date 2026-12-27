import type { Mesh } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { coal, iron, pitch } from './masonry.ts'

const bright=0xe8b467, bronze=0xb98049, green=0x628476, shadow=0x61452e
const tau=2*Math.PI

// 轴心是局部原点，+Z 指向墙。挑梁止于后轴承，弧形斜撑避开钟口。
export function bellBracket(b:Batch,reach:number) {
  b.box(0,-.335,reach-.023,.202,.839,.046,0x394245)
  for(const y of [.014,-.682])for(const x of [-.068,.068]){
    b.tube([x,y,reach-.046],[x,y,reach-.072],.021,0xa48456,.017,6)
  }
  b.box(0,0,(reach+.066)/2,.103,.087,reach-.15,iron)
  b.box(0,.041,(reach+.067)/2,.139,.018,reach-.133,0x867458)
  const stay:XYZ[]=[[0,-.673,reach-.038],[0,-.352,.573],[0,-.177,.45],[0,-.088,.328],[0,-.035,.182]]
  for(let i=1;i<stay.length;i++)b.tube(stay[i-1],stay[i],.029,iron,.029,6)
  b.tube([0,-.006,.49],[0,-.243,.495],.016,iron)
  b.tube([0,0,.176],[0,0,.078],.072,0x384243,.064,12)
  b.tube([0,0,.078],[0,0,-.084],.026,shadow)
  b.tube([0,0,-.072],[0,0,-.088],.048,bronze,.043,12)
  b.tube([0,0,-.087],[0,0,-.107],.028,0x46504a,.025,6)
  b.tube([0,0,-.106],[0,0,-.113],.014,bright)
}

// 纵剖面沿钟肩、束腰、音唇折回内腔。相邻截面共用一圈轮廓，钟口敞开。
const casting=[
  [.077,.038,shadow],[.095,.091,bronze],[.125,.143,0xb88651],
  [.146,.162,0xa67345],[.151,.172,bright],[.163,.173,bronze],
  [.169,.165,shadow],[.181,.165,green],[.186,.172,bright],
  [.194,.171,bronze],[.198,.166,shadow],[.224,.169,0x976433],
  [.32,.18,0xc38b49],[.372,.195,0xb57b40],[.405,.211,0x89613d],
  [.412,.223,bright],[.421,.225,bronze],[.425,.222,shadow],
  [.448,.244,0xb8793f],[.474,.282,0xca9152],[.488,.313,bright],
  [.501,.319,bronze],[.515,.315,shadow],[.52,.301,0xc69457],
  [.519,.279,0x543a2c],[.494,.249,0x483328],[.443,.204,0x392d28],
  [.394,.178,0x322927],[.313,.154,0x342927],[.183,.138,0x291f20],
  [.138,.098,0x372a24],[.119,.031,0x221f20],
]

function bowl(b:Batch) {
  const count=32
  const point=(i:number,j:number):XYZ=>{
    const [depth,r]=casting[j],a=i*tau/count
    return [r*Math.sin(a),-depth,-r*Math.cos(a)]
  }
  // 铜绿积在凸线下，磨亮的高点留出零碎的暖色。颜料与铸件一起摆动。
  const pigment=(i:number,j:number)=>{
    const [depth,,color]=casting[j],a=i*tau/count
    const mottling=Math.sin(5*a+depth*10)+.71*Math.cos(9*a-depth*22)+.33*Math.sin(13*a+j)
    const patina=j<20 && color!==bright && mottling>1.21
    return shade(patina?green:color,.98+.081*Math.sin(3*a-.7)+.054*mottling)
  }
  for(let i=0;i<count;i++)for(let j=1;j<casting.length;j++){
    b.face([point(i,j-1),point(i+1,j-1),point(i+1,j),point(i,j)],
      [pigment(i,j-1),pigment(i+1,j-1),pigment(i+1,j),pigment(i,j)])
  }
}

// 吊环与铸出的锚环共用一段圆弧。
function eye(b:Batch,y:number,z:number,r:number,wire:number,color:number) {
  const p=(i:number):XYZ=>[r*Math.sin(i*tau/10),y+r*Math.cos(i*tau/10),z]
  for(let i=0;i<10;i++)b.tube(p(i),p(i+1),wire,color,wire,5)
}

function anchor(b:Batch) {
  // 锚爪随腰围向后弯，底部贴合钟裙。
  eye(b,-.245,-.171,.016,.0058,bright)
  b.tube([0,-.259,-.174],[0,-.315,-.181],.008,bright)
  b.tube([0,-.313,-.181],[0,-.369,-.195],.008,bright,.01)
  for(const s of [-1,1]){
    b.tube([0,-.277,-.177],[s*.041,-.277,-.172],.006,bright,.007)
    b.tube([0,-.368,-.195],[s*.039,-.355,-.186],.009,bright,.007)
    b.tube([s*.039,-.355,-.186],[s*.06,-.326,-.171],.007,bright)
    b.tube([s*.05,-.342,-.18],[s*.062,-.312,-.17],.016,bright,0,4)
  }
}

function yoke(b:Batch) {
  b.box(0,0,0,.408,.073,.108,0x905335)
  b.box(0,.032,0,.415,.012,.112,0xae7750)
  for(const s of [-1,1]){
    b.box(.173*s,0,0,.036,.087,.12,iron)
    b.tube([.173*s,0,-.06],[.173*s,0,-.071],.013,bright,.011,6)
    b.beam([.116*s,-.033,0],[.061*s,-.105,0],.023,0x69553d)
  }
  b.box(0,0,0,.109,.098,.135,0x475752)
  b.tube([0,-.046,0],[0,-.079,0],.037,shadow,.048,12)
  b.tube([0,-.079,0],[0,-.089,0],.059,bright,.061,12)
  b.tube([0,-.089,0],[0,-.157,0],.04,shadow,.031,12)
}

function clapper(b:Batch) {
  b.tube([0,0,0],[0,-.442,0],.014,iron,.018)
  b.tube([0,-.261,0],[0,-.295,0],.022,shadow,.053,12)
  b.tube([0,-.295,0],[0,-.322,0],.053,bronze,.056,12)
  b.tube([0,-.322,0],[0,-.358,0],.056,shadow,.022,12)
  b.tube([0,-.389,0],[0,-.411,0],.022,bronze,.025)
  eye(b,-.464,0,.029,.01,0x886945)
}

function lanyard(b:Batch) {
  const hemp=0xc4a16c, red=0xa4452c
  b.tube([0,.006,0],[0,-.717,0],.013,hemp,.012,7)
  for(const z of [-.011,.011])b.tube([0,.011,z],[0,-.07,z*.61],.011,hemp)
  // 上端绳眼与水手扎线，手握处包一段褪色的红麻线。
  for(let i=0;i<5;i++) {
    const y=-.039-i*.01
    b.tube([0,y,0],[0,y-.01,0],.022,i%2?0x936541:hemp,.02)
  }
  b.tube([0,-.534,0],[0,-.698,0],.023,red,.025)
  for(const y of [-.537,-.563,-.667])b.tube([0,y,0],[0,y-.012,0],.026,hemp)
  b.tube([0,-.698,0],[0,-.724,0],.022,hemp,.038)
  b.tube([0,-.724,0],[0,-.75,0],.038,0x977046,.018)
}

export function closureBell(frontage:Mesh,pivot:XYZ) {
  const body=new Batch(), hammer=new Batch(), cord=new Batch()
  yoke(body)
  bowl(body)
  body.at(0,0,0,.377,()=>anchor(body))
  clapper(hammer)
  lanyard(cord)
  const bell=body.mesh('Port closure bell'), tongue=hammer.mesh('Clapper'), pull=cord.mesh('Bell pull')
  bell.position.set(...pivot)
  tongue.position.y=-.154
  pull.position.y=-.493
  frontage.add(bell)
  bell.add(tongue)
  tongue.add(pull)

  // 封航写入时钟舌已触到音唇。钟身受冲击起摆，钟舌回弹，绳尾晚半拍回落。
  // 每个角度只取决于事件时间，可直接跳帧、倒放和按事件单步查看。
  return (t:number)=>{
    if(t<0 || t>=6) {
      bell.rotation.z=tongue.rotation.z=pull.rotation.z=0
      return
    }
    const decay=Math.min(1,6-t)
    bell.rotation.z=.49*Math.sin(5.15*t)*Math.exp(-.77*t)*decay
    tongue.rotation.z=.445*Math.cos(8.3*t)*Math.exp(-1.86*t)*decay-.51*bell.rotation.z
    const hanging=.32*Math.cos(3.3*t)*Math.exp(-.78*t)*decay
    pull.rotation.z=hanging-tongue.rotation.z-bell.rotation.z
  }
}
