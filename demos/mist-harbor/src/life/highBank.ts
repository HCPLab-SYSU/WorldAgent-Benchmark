import type { Scene } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import { gorse, reeds } from '../terrain/botany.ts'

// 沿 76 号房屋后墙取局部坐标。石墙立在檐沟与切坡之间，墙背逐段退入岩土。
// 各段共用砌层标高，只有压顶石随上街的路拱升降。
const ledges = [
  [-3.39,-2.89,18.12,-5.28],[-2.89,-1.61,18.46,-5.7],
  [-1.61,-.63,18.82,-5.5],[-.63,1.94,19.19,-5.32],
  [1.94,2.88,18.82,-5.19],[2.88,3.86,18.46,-5.09],[3.86,4.56,18.12,-5.09],
]

function retainingWall(b:Batch) {
  const bottom=10.94, face=-4.56, mortar=0x514b43, cap=.206
  const slate=[0x887965,0x827865,0x746f61,0x756659,0x928575,0x77766b]
  for(const [left,right,top,back] of ledges) {
    b.box((left+right)/2,(bottom+top-.048)/2,(back+face)/2,
      right-left,top-bottom-.048,face-back,mortar)
    const n=Math.ceil((right-left)/.98)
    for(let j=0;j<n;j++) {
      const w=(right-left)/n
      b.box(left+(j+.5)*w,top-cap/2,(back+face+.164)/2,w-.015,cap,
        face+.182-back,shade(0xa59a80,.92+.13*b.rng()))
    }
  }
  // 下部石脚较厚。石料顶沿凿出不等宽的斜边，缝内可见后面的灰浆。
  const crest=Math.max(...ledges.map(row=>row[2]))-cap
  for(let y=bottom;y<crest;) {
    const span=ledges.filter(([,,top])=>top-cap>y)
    const course=Math.min(...span.map(row=>row[2]-cap))
    const step=.318+.104*b.rng()
    const top=course-y<step+.23?course:y+step
    const end=span[span.length-1][1]
    for(let x=span[0][0];x<end;) {
      const seam=x+.49+.61*b.rng(),stop=end-seam<.375?end:seam
      const l=x+.009,r=stop-.009, z=face+.057+.062*b.rng()+.009*(19-y)
      const dye=shade(slate[Math.floor(b.rng()*slate.length)],.84+.019*(y-bottom))
      const low=shade(dye,.8),light=shade(dye,1.15)
      const a:XYZ=[l,y+.007,z],d:XYZ=[r,y+.007,z]
      const p:XYZ=[l,top-.025-.04*b.rng(),z],q:XYZ=[r,top-.021-.047*b.rng(),z]
      const u:XYZ=[l+.018,top,z-.037],v:XYZ=[r-.018,top,z-.037]
      b.face([a,d,q,p],[low,low,dye,dye])
      b.face([p,q,v,u],light)
      b.face([u,v,[r,top,face],[l,top,face]],dye)
      for(const [i,j,k] of [[a,p,u],[d,q,v]]) {
        b.face([i,j,k,[i[0],top,face],[i[0],y,face]],low)
      }
      x=stop
    }
    y=top
  }
}

// 藤蔓从压顶石的后缘翻出；叶片共用茎节，叶脊向外折，梢端渐细。
function ivy(b:Batch,x:number,y:number,length:number) {
  const green=b.rng()<.5?0x557844:0x618156
  const shoots=3+Math.floor(b.rng()*4)
  for(let j=0;j<shoots;j++) {
    const offset=(j/(shoots-1)-.5)*.54
    const drop=length*(.53+.5*b.rng()-.86*Math.abs(offset))
    const phase=b.rng()*6.28, steps=Math.ceil(drop/.112)
    let prev:XYZ=[x+offset,y-.061,-4.94]
    for(let i=-3;i<=steps;i++) {
      const t=i/steps
      const stem:XYZ=i<0?[x+offset,y+.066,-4.315+i*.151]:
        [x+offset*(1+t)+.078*Math.sin(phase+6*t),y+.035-drop*t,-4.32+.026*Math.cos(phase+9*t)]
      const [u,h,v]=stem
      b.face([prev,stem,[u+.018,h,v],[prev[0]+.018,prev[1],prev[2]]],0x514e2f)
      for(const side of [-1,1]) {
        const r=(.092+.081*b.rng())*(1-.42*Math.max(0,t))
        const tone=shade(green,(i<0?1.18:.89)+.27*b.rng())
        const leaf=(a:number,d:number,s:number):XYZ=>[u+r*side*a,h+r*(i<0?s:d),v+r*(i<0?-d:s)]
        const mid=leaf(.55,-.28,.42),tip=leaf(1,-.64-b.rng()*.56,.32)
        for(const sign of [-1,1]) {
          const edge=leaf(.51+.32*sign,-.35+.49*sign,.18)
          b.face([stem,mid,edge],[0x304531,tone,tone])
          b.face([edge,mid,tip],[tone,shade(tone,1.12),tone])
        }
      }
      prev=stem
    }
  }
}

export function highBank(scene:Scene) {
  const p=site.buildings[76], b=new Batch(4176)
  const c=Math.cos(p.yaw),s=Math.sin(p.yaw)
  const soil=(u:number,v:number)=>terrainHeight(p.x+c*u-s*v,p.z+s*u+c*v)
  b.at(p.x,0,p.z,-p.yaw,()=>{
    // 石阶两侧的金雀花丛。主根及每一丛侧枝分别落在实测坡面上。
    function patch(u:number,v:number,size:number) {
      gorse(b,[u,soil(u,v)-.05*size,v],size,soil)
      for(let i=0;i<5;i++) {
        const angle=2.4*i+b.rng()*.38,r=size*(.73+.46*b.rng())
        const x=u+r*Math.cos(angle),z=v+r*Math.sin(angle)
        reeds(b,[x,soil(x,z),z],.13+.19*b.rng(),soil)
      }
    }
    patch(-12.64,-4.75,.69)
    patch(-11.95,-4.42,1.02)
    patch(-11.48,-3.66,.57)
    patch(-11.04,-4.9,.83)
    patch(-10.52,-4.68,.43)
    patch(-9.5,-3.9,.51)
    patch(-8.5,-5.55,.36)
    retainingWall(b)
    ivy(b,-2.29,ledges[1][2],1.34)
    ivy(b,-.31,ledges[3][2],2.43)
    ivy(b,.17,ledges[3][2],1.29)
    ivy(b,1.53,ledges[3][2],.83)
    ivy(b,2.44,ledges[4][2],2.13)
    patch(5.91,-3.83,.48)
    patch(6.46,-3.38,.7)
    patch(7.22,-3.41,.42)
    patch(8.66,-2.39,.79)
    patch(9.41,-2.28,.59)
    patch(9.13,-1.55,.47)
  })
  scene.add(b.mesh('Surveyed rock and harbour terraces · upper stair bank'))
}
