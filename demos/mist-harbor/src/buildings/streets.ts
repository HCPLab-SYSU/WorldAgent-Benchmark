import type { Parcel } from '../site.ts'
import type { XYZ } from '../atlas.ts'
import { ground, terrainHeight } from '../terrain.ts'
import { limewash } from '../weather/bounce.ts'
import { Batch, shade } from '../paint.ts'
import { coal, fir, iron, pitch, smoked } from './masonry.ts'

/** Additive scales. A street viewed from sea keeps the exact same silhouettes
 * and window lights as the one the observer approaches on foot. */
export type Courses = { shell: Batch, joinery: Batch, hardware: Batch }
export function turn(parts:Courses, x:number, y:number, z:number, yaw:number, draw:()=>void) {
  parts.shell.at(x,y,z,yaw,()=>parts.joinery.at(x,y,z,yaw,()=>parts.hardware.at(x,y,z,yaw,draw)))
}

const lime=[0xeadac1,0xd69c50,0xcf7956,0x95aba8,0xecc2a1,0xf3debb,0xc88b68,0xeee4d6]
const tile=[0x843942,0x632d39,0x934034,0x9b5341,0x79313a,0x464652,0x6d2f32]
const paint=[0x2e625f,0x6e5346,0x364056,0x883b31,0x586148,0x425456]

function panel(b:Batch, x:number, y:number, z:number, w:number, h:number, pigment:number, top=pigment, light=0) {
  b.face([[x-w/2,y,z],[x+w/2,y,z],[x+w/2,y+h,z],[x-w/2,y+h,z]], [pigment,pigment,top,top],light)
}

/** Continuous damp plinth and lime wash. Keep the visible eaves shadow
 * narrow, especially on a distant row in which the houses read as one mass. */
export function render(b:Batch,w:number,h:number,color:number) {
  panel(b,0,0,0,w,.386,shade(color,.51),shade(color,.712))
  panel(b,0,.386,0,w,h-.703,shade(color,.841),color)
  panel(b,0,h-.317,0,w,.317,color,shade(color,.781))
}

export function casement(c:Courses, x:number,y:number,w:number,h:number,lit:number,shutter?:number) {
  const {shell,joinery,hardware}=c
  const tint=lit ? 0xffcc78 : 0x374651
  panel(shell,x,y,.046,w,h,lit?0xc87a41:0x201e29,tint,lit)
  // A dark reveal, thin frame, masonry sill and worn louvres. The slender
  // fittings disappear before they shimmer on a distant headland.
  joinery.box(x,y-.045,.048,w+.22,.102,.206,0xc6ad89)
  const frame=lit?0x443d36:0x8e8473
  panel(joinery,x,y+h*.641,.065,w,.04,frame)
  panel(joinery,x,y,.066,.032,h,frame)
  joinery.box(x,y+h+.045,.036,w+.194,.095,.151,0x97775d)
  hardware.box(x,y+h-.019,.068,w,.046,.096,0x443c34)
  const l=x-w*.495,r=x+w*.495
  hardware.face([[l,y+.019,.056],[r,y+.019,.056],[r,y+h*.363,.056],[l,y+h*.186,.056]],
    lit?0x79503b:0x2b3337,lit*.61)
  for (const s of [-1,1]) {
    const u=x+s*(w/2+.024)
    hardware.box(u,y+h/2,.03,.057,h,.093,smoked)
    if (shutter) {
      joinery.at(u,0,.107,-s*.134,()=>{
        const q=w*.481
        panel(joinery,s*q/2,y,0,q,h,shade(shutter,.84),shutter)
      })
      hardware.at(u,0,.107,-s*.134,()=>{
        const q=w*.481
        for(const height of [.173,h-.181]) panel(hardware,s*q/2,y+height,.013,q,.061,shade(shutter,.62))
      })
    }
  }
  if (w>1.24) for(const s of [-1,1]) panel(joinery,x+s*w*.253,y,.071,.029,h,0x363637)
}

/** The ridge follows the long X axis recorded for the plot, even when a
 * lane reverses which frontage is presented to the water. */
export function pitches(c:Courses,w:number,d:number,eave:number,ridge:number,color:number,roof:number,hip:number,attic=true) {
  const {shell,joinery,hardware}=c
  const u=w/2, v=d/2, length=u-hip
  for(const s of [-1,1]) {
    shell.face([[-u,eave,v*s],[u,eave,v*s],[length,ridge,0],[-length,ridge,0]],
      [shade(roof,.81),shade(roof,.945),shade(roof,1.092),roof])
    shell.face([[u*s,eave,-v],[u*s,eave,v],[s*length,ridge,0]],hip?roof:shade(color,.78))
    joinery.box(0,eave-.07,v*s,w+.178,.131,.153,shade(roof,.676))
    joinery.beam([u*s,eave,v],[s*length,ridge,0],.062,roof)
    joinery.beam([u*s,eave,-v],[s*length,ridge,0],.062,roof)
    if(!hip) {
      joinery.box(u*s,eave-.064,0,.106,.124,d,shade(color,.69))
      if(attic && ridge-eave>1.86) {
        joinery.box(u*s,eave+.742,0,.071,.76,.54,0x3a3433)
        joinery.box(u*s,eave+.347,0,.154,.093,.766,0xcbb69b)
        joinery.box(u*s,eave+.742,0,.092,.767,.042,0x8c7257)
      }
    }
    // Faded clay from small repairs rather than a regular tile grid.
    for(let j=0;j<8;j++) {
      const t=.046+hardware.rng()*.861, t2=t+.029+hardware.rng()*.051
      const x=(hardware.rng()*1.62-.906)*(u-hip*t2)
      const z=v*(1-t)*s, z2=v*(1-t2)*s
      const y=eave+(ridge-eave)*t+.012, y2=eave+(ridge-eave)*t2+.012
      const end=Math.min(u-hip*t2-.002,x+.16+.41*hardware.rng())
      hardware.face([[x,y,z],[end,y,z],[end,y2,z2],[x,y2,z2]],shade(roof,.72+.378*hardware.rng()))
    }
  }
  joinery.box(0,ridge,0,2*length+.072,.091,.113,shade(roof,1.146))
}

// The cheeks and the little ridge terminate at the main roof, including
// on a shallow pitch. The front faces the street away from the chimney.
function dormer(c:Courses,x:number,d:number,eave:number,rise:number,roof:number) {
  const {shell,joinery}=c
  const z=d*.428, sill=eave+.144*rise, lintel=sill+1.04
  const cap=lintel+.405, back=(y:number)=>d*.5*(1-(y-eave)/rise)
  const trim=0xe6cda5
  panel(shell,x,sill,z,1.42,1.04,trim)
  shell.face([[x-.71,lintel,z],[x+.71,lintel,z],[x,cap,z]],trim)
  panel(shell,x,sill+.12,z+.017,.87,.792,0x201e29,0x394854)
  joinery.box(x,sill+.522,z+.04,.047,.79,.05,trim)
  joinery.box(x,sill+.11,z+.04,1.16,.084,.19,trim)
  for(const side of [-1,1]){
    const u=x+.71*side, edge=x+.84*side
    shell.face([[u,sill,z],[u,lintel,z],[u,lintel,back(lintel)]],shade(trim,.72))
    shell.face([[edge,lintel,z+.14],[x,cap+.066,z+.14],[x,cap+.066,back(cap+.066)],[edge,lintel,back(lintel)]],roof)
    joinery.beam([edge,lintel,z+.14],[x,cap+.066,z+.14],.084,shade(roof,.76))
  }
}

// The gabled storey on a merchant's house meets the long roof in a valley.
// Both valley endpoints are on the pitch, so no intersecting roof planes
// protrude through the back, including on the shallow uphill lots.
function loft(c:Courses,x:number,half:number,d:number,eave:number,rise:number,wall:number,roof:number) {
  const {shell,joinery}=c
  const z=d*.5, peak=eave+rise*.935, tail=d*.0325
  const brow=shade(wall,1.08)
  shell.face([[x-half,eave,z],[x+half,eave,z],[x,peak,z]],[wall,wall,brow])
  const edge=shade(roof,.69)
  for(const s of [-1,1]) {
    const u=x+half*s
    shell.face([[u,eave,z],[x,peak,z],[x,peak,tail]],[edge,roof,shade(roof,.92)])
    shell.face([[u,eave,z],[u,eave,z+.24],[x,peak,z+.24],[x,peak,z]],roof)
    joinery.beam([u,eave,z+.24],[x,peak,z+.24],.123,edge)
    joinery.beam([u,eave,z+.058],[x,peak,z+.058],.11,creamTint)
  }
  joinery.beam([x,peak,tail],[x,peak,z+.24],.095,shade(roof,1.12))
  const h=Math.min(.98,rise*.45)
  panel(shell,x,eave+.218,z+.041,.751,h,0x312e30,0x4a5551)
  joinery.box(x,eave+.158,z+.08,.99,.109,.17,brow)
  joinery.box(x,eave+.218+h*.5,z+.067,.049,h,.046,brow)
  joinery.box(x,eave+.218+h*.73,z+.067,.762,.04,.048,brow)
}

// A timber vestibule set into the plaster, with brackets tucked beneath
// the projecting hood. Keep clear of the upstairs gallery and shop blind.
function hood(c:Courses,x:number,y:number,roof:number) {
  const {joinery,hardware}=c
  const top=Math.min(2.59,y-.15)
  for(const s of [-1,1]) {
    const u=x+s*.71
    joinery.box(u,top*.5,.114,.122,top,.18,0x78503d)
    joinery.beam([u,top-.61,.152],[u,top-.27,.689],.089,smoked)
    hardware.box(u,.268,.111,.165,.536,.23,0x8b7e6d)
  }
  joinery.box(x,top-.113,.373,1.743,.101,.858,roof,.265)
  joinery.box(x,top-.26,.772,1.77,.102,.067,shade(roof,.61))
}

function shopfront(c:Courses,w:number,h:number,shutter:number) {
  const {joinery,shell}=c
  const top=Math.min(2.83,h-.063)
  panel(shell,0,0,.016,w-.106,top,shade(shutter,.58),shutter)
  joinery.box(0,top-.118,.092,w,.218,.193,shade(shutter,1.13))
  for(const s of [-1,1]) {
    joinery.box(s*(w/2-.127),top*.5,.091,.175,top,.147,shutter)
    joinery.box(s*(w/2-.127),.19,.106,.232,.38,.18,0x908371)
  }
}

// 两片带折角的叶面沿主脉共边，逆光时也能看出叶尖和叶背。
function herbLeaf(b:Batch,root:XYZ,tip:XYZ,width:number,tint:number) {
  const dx=tip[0]-root[0],dy=tip[1]-root[1],k=width/Math.hypot(dx,dy)
  for(const s of [-1,1]){
    const t=.48+s*.07
    b.face([root,[root[0]+dx*t-s*dy*k,root[1]+dy*t+s*dx*k,
      root[2]+(tip[2]-root[2])*t-width*.41],tip],
      [shade(tint,.62),shade(tint,1+s*.115),shade(tint,1.24)])
  }
}

function herbStem(b:Batch,[x,y,z]:XYZ,[u,v,w]:XYZ) {
  b.face([[x-.007,y,z],[x+.007,y,z],[u+.005,v,w],[u-.005,v,w]],0x536338)
}

// 花槽以后墙或凸窗正面为基准，避开伸出 15.1 厘米的石窗台。
function herbs(c:Courses,x:number,y:number,lookout:boolean) {
  const {joinery,hardware}=c
  turn(c,x,y,lookout?.564:0,0,()=>{
    joinery.box(0,-.19,.307,1.084,.17,.262,0x874837)
    // 托臂后端随凸窗底板的斜率收进墙体，水平上沿承托整个槽底。
    const back=(h:number)=>lookout?(.175+h)*.564/.292-.008:-.008
    for(const u of [-.36,.36]){
      const side=(v:number):XYZ[]=>[[v,-.275,back(-.275)],[v,-.275,.421],
        [v,-.319,.421],[v,-.448,back(-.448)]]
      const a=side(u-.036),b=side(u+.036)
      for(const face of [a,b])joinery.face(face,[iron,iron,smoked,coal])
      for(let i=0;i<3;i++)joinery.face([a[i],a[i+1],b[i+1],b[i]],i===1?iron:smoked)
    }
    // 沿用原槽沿和六丛花的取色次数，避免改变后续街景。
    const glaze=hardware.rng(),rim=shade(0xb76b4a,.91+.18*glaze)
    const corners=(w:number,d:number,h:number):XYZ[]=>[[-w,h,.307+d],[w,h,.307+d],[w,h,.307-d],[-w,h,.307-d]]
    const outer=corners(.568,.147,-.061),inner=corners(.518,.11,-.061)
    const foot=corners(.542,.131,-.105),soil=corners(.518,.11,-.099)
    joinery.face(soil,0x49352b)
    for(let i=0;i<4;i++){
      const j=(i+1)%4
      joinery.face([foot[i],foot[j],outer[j],outer[i]],[0x844332,0x844332,rim,rim])
      joinery.face([outer[i],outer[j],inner[j],inner[i]],shade(rim,1.23))
      joinery.face([inner[i],inner[j],soil[j],soil[i]],shade(rim,.67))
    }
    for(let i=0;i<6;i++){
      const r=hardware.rng(),u=-.411+i*.164,s=i%2?1:-1
      const h=.11+.161*r,v=u+.073*(r-.5),z=.397+.038*s
      const node=(t:number):XYZ=>[u+(v-u)*t,-.101+(h+.101)*t,.294+(z-.294)*t]
      const tint=i%2?0x788444:0x526b40
      herbStem(hardware,node(0),node(1))
      herbLeaf(joinery,node(.05),[u+.137*s,h*.71,.222],.063,tint)
      herbLeaf(joinery,node(.05),[u-.146*s,h*.39,.456],.071,shade(tint,.87))
      herbLeaf(hardware,node(.45),[v-.092*s,h+.021,.328],.048,shade(tint,1.12))
      if(i%3!==0){
        const dye=i%2?(glaze<.5?0xd95743:0xbe4752):(glaze<.5?0xf2b34d:0xffdfac)
        const point=(a:number,b:number,d:number):XYZ=>[v+a,h+b,z+d+a*s*.29-b*.21]
        for(let petal=0;petal<5;petal++){
          const angle=petal*Math.PI*.4+i*.81+r,rad=.052+.016*r
          const dx=rad*Math.cos(angle),dy=rad*Math.sin(angle)
          hardware.face([node(1),point(dx*.67-dy*.55,dy*.67+dx*.55,.006),
            point(dx,dy,.018),point(dx*.67+dy*.55,dy*.67-dx*.55,.009)],
            [shade(dye,.62),dye,shade(dye,1.25),dye])
        }
        hardware.face([node(1),point(.018,.011,.013),point(0,.027,.016),point(-.018,.011,.013)],
          [0xc68638,0xffce64,0xffe498,0xffce64])
      }
    }
    // 枝条从土中越过陶沿，再在外侧交替长叶。
    for(const s of [-1,1]){
      const u=s*(.302+.075*glaze),length=.229+.155*(s>0?glaze:1-glaze)
      let last:XYZ=[u,-.101,.332]
      for(let j=0;j<5;j++){
        const t=j*.25,v=u+s*(.083*t+.028*Math.sin(6*t)),h=-.009-length*t
        const next:XYZ=[v,h,.486+.036*Math.sin(t*3)]
        herbStem(hardware,last,next)
        herbLeaf(hardware,next,[v+(j%2?-.095:.091)*s,h-.074,.545],.043-.016*t,j%2?0x687941:0x80964e)
        last=next
      }
    }
  })
}

// Deep framing and an uneven shelf of local wares break up the panes of
// light at street level. The stock is painted only at walking distance.
function display(c:Courses,x:number,y:number,w:number,shutter:number,inn:boolean) {
  const {hardware,joinery}=c
  for(const s of [-1,1]) {
    joinery.box(x+s*w*.5,y+.736,.099,.094,1.508,.107,shade(shutter,1.43))
  }
  hardware.box(x,y+.242,.076,w,.064,.041,0x604536)
  const count=inn?5:3
  for(let i=0;i<count;i++) {
    const u=x+((i+.5)/count-.5)*w, h=.127+.216*hardware.rng()
    const tint=[0x50413a,0x794c32,0x3f4841][i%3]
    const a=y+.256
    if(inn) {
      hardware.face([[u-.091,a,.06],[u-.077,a+h*.79,.06],[u-.032,a+h,.06],[u+.032,a+h,.06],
        [u+.077,a+h*.79,.06],[u+.091,a,.06]],tint)
      panel(hardware,u,a+h,.06,.066,.105,tint)
    } else {
      panel(hardware,u,a,.06,w*.24,h,tint)
      panel(hardware,u,a+h,.06,w*.27,.056,shade(tint,1.27))
      panel(hardware,u,a+h*.31,.061,w*.16,.067,0x976f4b)
    }
  }
}

function gallery(c:Courses,x:number,y:number,w:number,shop:boolean) {
  const {joinery,hardware}=c
  joinery.box(x,y-.073,.389,w,.137,.784,0x72665b)
  joinery.box(x,y+.858,.731,w,.044,.049,coal)
  const posts=Math.ceil(w/.189)
  for(let i=0; i<=posts; i++) {
    const u=x+w*(i/posts-.5)
    if(i%5===0||i===posts) joinery.box(u,y+.413,.736,.055,.866,.055,coal)
    else panel(hardware,u,y,.736,.026,.866,coal)
    // 商铺的挑梁坐在过梁上，斜撑会穿过下层的布篷。
    if(i%4===1) hardware.beam([u,y-(shop?.192:.653),.031],[u,y-.129,.57],.058,smoked)
  }
  for(const s of [-1,1]) {
    const end=x+s*w*.5
    joinery.box(end,y+.856,.365,.037,.043,.748,coal)
    joinery.box(end,y+.413,.047,.044,.866,.044,coal)
    for(const z of [.219,.391,.563]) {
      hardware.face([[end,y-.01,z-.013],[end,y+.86,z-.013],
        [end,y+.86,z+.013],[end,y-.01,z+.013]],coal)
    }
  }
}

// 靠陡坎的铺面收起篷布，招牌平挂。采样整段门面而非只看门口的坡度。
function uphill(p:Parcel,w:number,d:number) {
  const angle=-p.yaw+(p.front<0?Math.PI:0), a=Math.cos(angle), b=Math.sin(angle)
  const threshold=ground(p.x,p.z)+.156, count=Math.ceil(w/.48)
  for(let i=0;i<=count;i++) {
    const u=(w-.28)*(i/count-.5)
    for(const v of [d*.5+.54,d*.5+1.13]) {
      if(terrainHeight(p.x+a*u+b*v,p.z-b*u+a*v)>threshold)return true
    }
  }
  return false
}

// 以两道横杆拉起篷布。低层阳台下收浅挑檐，收边的最低点仍高于门槛 2.08 米。
function awning(c:Courses,x:number,y:number,width:number,pigment:number,striped=false,mode:'farm'|'open'|'rolled'='farm') {
  const {joinery,hardware}=c
  const n=2*Math.floor(width/1.04)+1
  const dye=(j:number)=>striped&&j%2===1?0xe9cfa1:shade(pigment,j%2?.953:1.034)
  if(mode==='rolled') {
    joinery.box(x,y,.094,width,.092,.198,smoked)
    joinery.tube([x-width/2,y,.231],[x+width/2,y,.231],.096,pigment,.096,7)
    for(let j=0;j<n;j++)panel(joinery,x+width*((j+.5)/n-.5),y-.135,.328,width/n,.169,dye(j))
    return
  }
  const shop=mode==='open'
  const drop=Math.min(.285,(y-2.08)*.56), hem=Math.min(.158,y-drop-2.08)
  const depth=shop?.732+drop*1.24:.924, root=shop?.182:0
  const cloth=(i:number,t:number):XYZ=>[
    x+width*(i/n-.5), y-t*drop-.058*Math.sin(Math.PI*t), root+(depth-root)*t,
  ]
  joinery.box(x,y,root,width+.07,.064,.066,smoked)
  joinery.box(x,y-drop,depth-.018,width+.054,.049,.051,shade(pigment,.69))
  for(const s of [-1,1]) {
    const end=x+s*(width/2-.036)
    hardware.beam([end,Math.max(2.125,y-.61),.017],[end,y-drop,depth-.018],.044,coal)
  }
  for(let j=0;j<n;j++) {
    const tint=dye(j)
    const a=cloth(j,1), b=cloth(j+1,1)
    joinery.face([cloth(j,0),cloth(j+1,0),cloth(j+1,.45),cloth(j,.45)],tint)
    joinery.face([cloth(j,.45),cloth(j+1,.45),b,a],[tint,tint,shade(tint,1.094),shade(tint,1.094)])
    joinery.face([a,b,[b[0],b[1]-.69*hem,depth+.029],[(a[0]+b[0])/2,a[1]-hem,depth+.041],
      [a[0],a[1]-.69*hem,depth+.029]],shade(tint,.863))
  }
}

// 靠海几户楼上有三面看得到来船的凸窗。把原有窗扇移到挑出的正面，
// 两翼斜收至墙内，底部是包板的托座，顶部用折锌板压住木框。
function oriel(c:Courses,x:number,sill:number,head:number,bay:number,color:number,lit:number) {
  const {shell,joinery}=c
  const back=Math.min(1.085,bay*.5-.275), front=back-.271, depth=.564
  const low=sill-.175, top=head+.122, trim=0xd3b78c, metal=0x475a58
  const glass=lit?0xe7ae65:0x455963
  turn(c,x,0,0,0,()=>{
    turn(c,0,0,depth,0,()=>casement(c,0,sill,front*2-.178,head-sill,lit))
    panel(shell,0,low,depth,2*front,top-low,color,shade(color,1.15))
    shell.face([[-back,low-.292,0],[back,low-.292,0],[front,low,depth],[-front,low,depth]],shade(color,.63))
    shell.face([[-back,top+.108,0],[back,top+.108,0],[front,top,depth],[-front,top,depth]],metal)
    for(const s of [-1,1]) {
      const a=s*back,b=s*front
      shell.face([[a,low-.292,0],[a,top+.108,0],[b,top,depth],[b,low,depth]],color)
      const edge=(t:number,h:number):XYZ=>[a+(b-a)*t+s*.012,h,depth*t]
      shell.face([edge(.08,sill),edge(.95,sill),edge(.95,head),edge(.08,head)],
        [shade(glass,.65),shade(glass,.65),glass,glass],lit*.82)
      for(const h of [sill-.05,sill+(head-sill)*.641,head+.024]) {
        const t=h<sill?.069:.032
        joinery.face([[a+s*.033,h-t,0],[b+s*.033,h-t,depth],[b+s*.033,h+t,depth],[a+s*.033,h+t,0]],trim)
      }
      panel(joinery,b-s*.018,low,depth+.026,.071,top-low,trim)
    }
    panel(joinery,0,top-.044,depth+.041,2*front+.118,.066,shade(metal,.77))
  })
}

function plaque(c:Courses,blade:number,top:number,inn:boolean,rolled=false) {
  const {joinery,hardware}=c
  if(rolled)joinery.box(blade+.116,top,.594,.245,.064,.824,iron)
  else joinery.box(blade,top,.515,.052,.064,1.037,iron)
  joinery.box(blade,top-.306,.594,.084,.496,.698,0x342d29)
  hardware.box(blade,top-.306,.594,.093,.422,.619,0xb28449)
  hardware.box(blade,top-.306,.594,.099,.391,.582,inn?0x632b25:0x243f42)
  for(const s of [-1,1]) {
    const u=blade+s*.052
    if(inn) {
      hardware.face([[u,top-.426,.486],[u,top-.177,.455],[u,top-.177,.689],[u,top-.426,.659]],creamTint)
      hardware.box(u,top-.29,.718,.009,.143,.082,creamTint)
    } else {
      hardware.face([[u,top-.306,.385],[u,top-.201,.594],[u,top-.306,.743],[u,top-.411,.594]],creamTint)
      hardware.face([[u,top-.306,.729],[u,top-.207,.822],[u,top-.405,.822]],creamTint)
    }
    hardware.box(blade,top-.048,.594+s*.214,.028,.126,.039,iron)
  }
}

function door(c:Courses,x:number,y:number,w:number,paint:number,freight=false) {
  const h=freight ? Math.min(3.846,y-.519) : Math.min(2.236,y-.346)
  panel(c.shell,x,0,.058,w,h,shade(paint,.68),paint)
  c.joinery.box(x,h+.093,.066,w+.241,.145,.188,0x887663)
  for(const s of [-1,1]) {
    c.joinery.box(x+s*w/2,h*.5,.071,.078,h,.105,smoked)
    if (freight) c.hardware.beam([x+s*(w/2-.086),.271,.093],[x,h-.247,.093],.078,pitch)
  }
  const verticals=freight?10:4
  for(let j=1;j<verticals;j++) panel(c.hardware,x+w*(j/verticals-.5),.01,.067,.014,h-.037,shade(paint,.603))
  if (freight) c.joinery.box(x,h/2,.094,.088,h,.089,fir)
  else {
    panel(c.hardware,x,h-.485,.08,w-.208,.376,0x272727,0x493b34)
    c.hardware.box(x+w*.353,1.106,.114,.066,.059,.084,0x9b7847)
    c.hardware.box(x,.13,.096,w-.057,.167,.039,shade(paint,.744))
    for(const s of [-1,1]) c.hardware.box(x+s*w*.265,h-.301,.097,.036,.375,.033,smoked)
  }
}

function rippledCloth(c:Courses,w:number,h:number) {
  const {joinery,hardware}=c
  const end=w*.417,y=h-.367
  for(const s of [-1,1]) joinery.beam([s*end,y-.121,0],[s*end,y,.691],.033,iron)
  const height=(x:number)=>y-.184*(1-(x/end)**2)
  let last=-end
  for(let k=1;k<=7;k++){
    const x=end*(2*k/7-1)
    joinery.tube([last,height(last),.678],[x,height(x),.678],.009,pitch,.009,4)
    if(k>=2&&k<6){
      const a=last+.061, b=x-.061, length=.397+hardware.rng()*.537, f=.751+hardware.rng()*.087
      const color=[0xffe5b4,0xa54136,0x61938e,0xe1a75a][k-2]
      joinery.face([[a,height(a),.668],[b,height(b),.669],[b-.079,height(b)-length,f],[a-.11,height(a)-length,f-.038]],
        [shade(color,.81),color,shade(color,.726),shade(color,.884)])
    }
    last=x
  }
}

function waterfrontTrade(c:Courses,p:Parcel,w:number,eave:number,color:number) {
  const {joinery,hardware}=c
  const clear=Math.min(5.62,eave-.58)
  const portal=Math.min(w*.39,5.473)
  const side=(w-portal)*.25
  door(c,0,eave,portal,color,true)
  for(const s of [-1,1]) {
    const u=s*(portal/2+side)
    casement(c,u,clear*.397,side*1.135,clear*.517,joinery.rng()>.74?.269:0)
    joinery.box(s*(w*.5-.22),eave/2,.091,.213,eave,.173,0x664f43)
    if (p.kind==='works') {
      hardware.box(u,1.067,.058,side*1.237,.402,.104,0x51483e)
      hardware.box(u-.074,1.081,.113,side*.778,.044,.009,0x9c8668)
    }
  }
  joinery.box(0,Math.min(clear+.127,4.287),.142,w*.809,.108,.173,iron)
  if (p.kind==='works' && w>11) {
    joinery.box(.238,eave-.361,.75,.159,.19,1.68,smoked)
    hardware.tube([.238,eave-.37,1.571],[.238,eave-1.308,1.571],.018,coal)
    hardware.beam([.238,eave-1.371,1.571],[.313,eave-1.268,1.571],.051,coal)
  }
}

// High pantry light on the blind side of a house. Use faces throughout so
// the batch's random sequence for neighbouring roofs and windows stays put.
function pantry(c:Courses,x:number,storey:number,paint:number) {
  const y=Math.min(1.46,storey-1.12)
  panel(c.shell,x,y,.043,1.04,.69,0x201e29,0x45525a)
  panel(c.joinery,x,y+.69,.059,1.21,.092,0x907b65)
  for(const s of [-1,0,1]) panel(c.joinery,x+s*.5,y,.061,.055,.69,paint)
  panel(c.joinery,x,y+.438,.063,1.04,.043,paint)
  panel(c.joinery,x,y-.104,.158,1.26,.083,0x99856d)
  c.joinery.face([[x-.63,y-.021,.158],[x+.63,y-.021,.158],
    [x+.63,y,0],[x-.63,y,0]],0xcab899)
  for(const s of [-1,1]){
    const u=x+s*.63
    c.joinery.face([[u,y-.104,0],[u,y-.104,.158],[u,y-.021,.158],[u,y,0]],0x82715e)
  }
}

/** Ordinary plots range from a single low drying shed to a three-level
 * inn. Dimensions and frontage come from the survey, not a prefab scale. */
export function homes(c:Courses,p:Parcel,index:number,hearth?:(x:number,y:number,z:number)=>void) {
  const {shell,joinery,hardware}=c
  const w=p.width-.266,d=p.depth-.268
  const cottage=p.kind==='farm', commercial=p.kind==='inn'||p.kind==='shop'
  const yard=p.kind==='works'||p.kind==='shed'||p.kind==='store'
  const floors=yard?1:p.height>=9.2?3:p.height>=6.54?2:1
  const rise=Math.min(p.height-(yard?3.15:2.45*floors),d*((yard?.17:.272)+.135*shell.rng()),p.height*.396)
  const eave=p.height-rise, storey=eave/floors
  const tint=yard?[0x855f47,0x756554,0x846c54,0x967458][index%4]:lime[Math.floor(shell.rng()*lime.length)]
  const pigment=shade(tint,.884+.184*shell.rng())
  limewash(index,pigment)
  const roof=yard&&index%2?0x545752:tile[Math.floor(shell.rng()*tile.length)]
  const shutter=paint[index%paint.length]
  const gable=!yard && rise>1.74 && (commercial ? index%3!==0 : index%4===2 || index%7===0)
  const hip=yard||gable||index%3!==1?0:w*(.092+.187*joinery.rng())
  pitches(c,w,d,eave,p.height,pigment,roof,hip)
  if (gable) {
    const width=Math.min(2.39,w*.353)
    loft(c,w>6.1?(index%2?-1:1)*w*.128:0,width,d,eave,rise,pigment,roof)
  } else if(!yard && rise>1.89 && w>5.5 && (commercial||index%3===0))
    dormer(c,(index%2?-1:1)*w*.158,d,eave,rise,roof)
  if (!yard && (commercial || cottage || index%4!==0)) {
    const x=(index%2?1:-1)*w*(gable?.324:.18), z=d*(gable?-.097:.126)
    const height=p.height+.52+rise*(index%3===0?.124:.288)
    if(index%9===5 || (commercial&&index%5===0))hearth?.(x+(commercial?.169:0),height+.244,z)
    const bricks=index%4===1?0x945338:shade(pigment,.91)
    const span=commercial?.758:.50
    shell.box(x,(height+eave)*.5,z,span,height-eave,.451,bricks)
    joinery.box(x,height-.177,z,span+.094,.081,.533,shade(bricks,.81))
    joinery.box(x,height-.04,z,span+.183,.121,.59,shade(bricks,1.185))
    for(const side of commercial?[-1,1]:[0]) {
      const at=x+side*.169
      joinery.tube([at,height,z],[at,height+.272,z],.106,0x6b4332,.091,5)
      hardware.tube([at,height+.22,z],[at,height+.291,z],.121,smoked,.113,6)
    }
  }
  const balcony=floors>1&&(p.kind==='inn'||index%8===1)
  const lower=yard||floors===1?pigment:index%4===0?0x988778:index%3===2?shade(pigment,.735):pigment
  for(let face=0;face<4;face++) {
    const width=face%2?d:w
    const front=face===0
    turn(c,[0,w/2,0,-w/2][face],0,[d/2,0,-d/2,0][face],face*Math.PI/2,()=>{
      render(shell,width,eave,pigment)
      if(p.kind==='house' && face%2===1) {
        // Split the wet footing into stone blocks, just inside the lip of
        // the foundation. Keep the upper edges below the painted dado.
        const count=Math.ceil(width/.92), span=width/count
        for(let j=0;j<count;j++) {
          const tone=(index+3*j+face)%5
          panel(hardware,(j+.5)*span-width/2,0,.018,span-.022,.246+tone*.009,
            shade(0x665d50,.74+tone*.035),shade(0x928570,.83+tone*.046))
        }
        if(face===1 && floors>1) {
          const offset=width>5.8?width*.221:0
          pantry(c,index%2?offset:-offset,storey,shutter)
          if(width>7.6) pantry(c,index%2?-offset:offset,storey,shutter)
        }
      }
      if(index===33 && face===3) netLoft(c,width,eave)
      if (lower!==pigment) {
        panel(shell,0,.303,.008,width,storey-.304,shade(lower,.84),lower)
        joinery.box(0,storey-.067,.024,width,.143,.131,shade(lower,1.084))
      }
      if (!yard && (commercial||index%3===2)) {
        for(const s of [-1,1]) {
          const u=s*(width*.5-.111)
          panel(shell,u,.29,.021,.222,eave-.317,shade(pigment,.72),0xe2cdb0)
          for(let n=0;n<4;n++) panel(hardware,u-s*.033,n*.383+.36,.025,.289,.34,0xb4a389)
        }
      }
      if (front && commercial) shopfront(c,w,storey,shutter)
      if (commercial && face===1 && floors>1) {
        // The side facing the drying yard carries the delivery shutter.
        const span=width*.38
        panel(joinery,0,.579,.047,span,1.328,shade(shutter,.7),shutter)
        joinery.box(0,.529,.12,span+.247,.122,.281,0x826d56)
        joinery.box(0,1.96,.084,span+.18,.14,.174,smoked)
        for(const s of [-1,0,1])joinery.box(s*span*.495,1.246,.088,.076,1.307,.087,smoked)
        for(const h of [.796,1.678])joinery.box(0,h,.104,span,.091,.065,shade(shutter,1.31))
        for(let j=1;j<10;j++) panel(hardware,span*(j/10-.5),.589,.057,.013,1.302,pitch)
      }
      if (front&&yard) waterfrontTrade(c,p,w,eave,shutter)
      else {
        const n=front?Math.max(2,Math.round(width/2.589)):Math.max(1,Math.floor(width/2.89))
        const entrance=index%2===0?0:n-1
        for(let k=0;k<floors;k++){
          const y=k*storey
          for(let i=0;i<n;i++) {
            const street=front&&k===0
            const u=width*((i+.5)/n-.5)
            if(street&&i===entrance) {
              door(c,u,storey,commercial?1.332:1.076,commercial?0x855539:shutter)
              joinery.box(u,-.039,.19,commercial?1.581:1.286,.269,.473,0x776e60)
              if(!commercial&&!balcony&&storey>2.56) hood(c,u,storey,roof)
              continue
            }
            if (!front && k===0 && face===1 && floors>1) continue
            if (!front && (index+face*7+k+i)%5===0) {
              if(p.kind==='house' && face%2===1 && n===1)
                turn(c,0,y,0,0,()=>pantry(c,0,storey,shutter))
              continue
            }
            const shop=commercial && street
            const lit=shop||shell.rng()<.105 ? (shop?.233:.435)+.49*shell.rng():0
            // One glazed door opens directly onto the gallery floor.
            const access=front && balcony && k===1 && i===Math.floor(n/2)
            const sill=access?.064:shop?.56:yard?eave*.51:.918
            const high=yard?eave-.722:Math.min(storey-.37,2.237)
            const bloom=!yard&&!shop&&width/n>2.24&&(front?(index+k)%3!==0:(i+index+k)%5===2)
            const pane=shop?Math.min(1.83,width/n-.269):yard?1.625:bloom?.852:index%4===1?1.116:.879
            const lookout=front && k===1 && !balcony && i===(entrance===0?n-1:0)
              && (commercial || (p.kind==='house' && index<75 && index%4===2))
            if(lookout) {
              oriel(c,u,y+sill,y+high,width/n,shutter,lit)
            } else if(access) {
              casement(c,u,y+sill,1.02,high-sill,lit)
              panel(joinery,u,y+sill,.076,1.014,.498,shade(shutter,.72),shutter)
              panel(hardware,u,y+.143,.085,.824,.322,shade(shutter,.7))
              hardware.box(u+.431,y+1.054,.1,.091,.046,.065,0xbc9457)
            } else casement(c,u,y+sill,pane,high-sill,lit,bloom?shutter:undefined)
            if(shop) display(c,u,y+sill,pane,shutter,p.kind==='inn')
            else if(front&&!yard&&!balcony&&k===1&&(index+i)%3===0) herbs(c,u,y+sill,lookout)
          }
          if (k===1 && front && balcony) gallery(c,0,y,w*.745,commercial)
        }
        if (commercial&&front) {
          const sign=entrance===0?-1:1
          const paper=index%4===0?0xb44332:index%3===0?0x397978:0xc88b37
          // 街灯从外侧立柱挑出，靠灯的一端让出灯罩及挂钩的位置。
          const lamp=[30,32,47,50,53,55].includes(index)?.627:0, rolled=uphill(p,w,d)
          awning(c,-sign*(w/(2*n)-lamp*.5),Math.min(storey-(balcony?.215:.075),2.735),
            w*(1-1/n)-.28-lamp,paper,index%2===0,rolled?'rolled':'open')
          const x=sign*w*(.5-.5/n)
          const blade=balcony?sign*(w*.5-.327):x+sign*(width/n*.313)
          const top=rolled?2.995:Math.max(2.644,Math.min(2.76,storey-.169))
          if(rolled)turn(c,x-.594,0,.232,Math.PI/2,()=>plaque(c,0,top,p.kind==='inn',true))
          else plaque(c,blade,top,p.kind==='inn')
        }
        if(!yard&&face===2&&floors>1&&index%7===3) rippledCloth(c,width,storey+.193)
        if(cottage && face===1) {
          awning(c,-width*.14,2.526,2.774,0x63463a)
          for(const side of [-1,1]) joinery.box(-width*.14+side*1.264,1.125,.721,.075,2.366,.074,fir)
        }
      }
      if (front||face===2) {
        const end=-width/2+.16
        joinery.tube([end,.232,.071],[end,eave,.071],.041,shade(iron,.941),.04,6)
        if(floors>1 && index%3!==1 && lower===pigment)joinery.box(0,storey-.047,.024,width,.099,.09,shade(pigment,.695))
        for (const y of [.421,eave*.52,eave-.263]) hardware.box(end,y,.086,.133,.043,.083,pitch)
        const mark=shade(pigment,.743)
        for(let k=0;k<3;k++){
          const x=width*(hardware.rng()-.5)*.772, v=.137+hardware.rng()*.329
          hardware.face([[x-.391,.096,.011],[x+.149,.096,.011],[x+.109,v,.011],[x-.137,v+.066,.011]],
            [shade(mark,.897),mark,shade(mark,1.024),shade(mark,.965)])
        }
      }
    })
  }
}

const creamTint=0xb6a17a

/** The net loft's faded fish and wave mark faces the drying court. */
function netLoft(c:Courses,w:number,h:number){
  const b=c.joinery, chalk=0xe9cea1, ochre=0xc78845
  const y=Math.min(1.59,h*.274)
  b.box(0,y,.046,w,.87,.08,0x405958)
  for(const side of [-1,1]){
    b.box(0,y+side*.39,.092,w,.026,.017,ochre)
    b.box(side*(w*.5-.19),h*.5,.093,.184,h,.17,smoked)
    b.box(0,y+side*.91,.092,2.86,.096,.16,0x544738)
  }
  b.box(0,y,.11,2.72,1.77,.13,0x303c3b)
  for(let j=0;j<7;j++)b.box(0,y+.73-.244*j,.18,2.61,.238,.04,shade(0x2d5356,.9+.13*b.rng()))
  for(const s of [-1,1]){
    b.box(s*1.29,y,.204,.067,1.76,.044,ochre)
    b.box(0,y+s*.816,.206,2.59,.045,.042,ochre)
  }
  b.face([[-1,y+.19,.22],[-.69,y+.423,.22],[-.17,y+.546,.22],[.65,y+.201,.22],[-.28,y-.117,.22],[-.81,y-.041,.22]],chalk)
  b.face([[.53,y+.193,.224],[.991,y+.56,.224],[.894,y+.18,.224]],chalk)
  b.face([[.53,y+.193,.224],[1.04,y-.152,.224],[.894,y+.18,.224]],chalk)
  b.tube([-.698,y+.241,.221],[-.698,y+.241,.237],.057,0x273536,.057,7)
  for(let j=0;j<8;j++){
    const x=j*.26-1.04
    b.beam([x,y-.38-(j%2)*.106,.218],[x+.26,y-.38-((j+1)%2)*.106,.218],.042,ochre)
  }
}
