import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'

// 额前留出平面，颧弓向后收。五官、耳朵和头饰共用颈部关节。
const outline = [[0,1],[.48,.94],[.822,.63],[1,.03],[.866,-.58],[.49,-.91],
  [0,-1],[-.49,-.91],[-.866,-.58],[-1,.03],[-.822,.63],[-.48,.94]]
type Section = [height:number, width:number, depth:number, centre:number]

function loop([y,w,d,z]:Section): XYZ[] {
  return outline.map(([a,c])=>[a*w,y,z+c*d])
}

export function portrait(b:Batch, version:number, cap:number, skin:number) {
  const style=version%3, stubble=version%4>=2
  const hair=shade([0x49342b,0x3a302b,0x503d30,0x706056,0x5d4030][version%5],.93+.14*b.rng())
  const band=shade(cap,.76+.09*b.rng())
  const chin=version%2?.052:.059
  const faces:Section[]=[
    [.035,.044,.056,.037],[.066,chin,.077,.041],[.102,.08,.095,.026],
    [.132,.093,.107,.015],[.161,.091,.105,.014],[.204,.092,.108,.011],
  ]
  const rings=faces.map(loop)
  b.face(rings[0],shade(skin,.73))
  for(let k=1;k<rings.length;k++){
    const bottom=rings[k-1], top=rings[k]
    for(let i=0;i<top.length;i++){
      const j=(i+1)%top.length, front=i<2||i>9, side=i===2||i===9
      const crown=!front&&(!side||k===5)
      const base=crown ? hair : stubble&&k===1 ? shade(hair,1.14) : skin
      const high=crown ? hair : shade(base,k===3?1.064:k===4?.923:1)
      const low=crown ? shade(hair,.83) : shade(base,k===2&&stubble?.69:k===3?.98:.93)
      b.face([bottom[i],bottom[j],top[j],top[i]],[low,low,high,high])
    }
  }
  // 眼眶沿颧面折向太阳穴，贴合低头看网时的轮廓。
  const lip=shade(skin,.686)
  const lid=(s:number)=>(x:number,y:number,d=0):XYZ=>[s*x,y,.124-.143*x-.83*Math.max(0,x-.043)+d]
  for(const s of [-1,1]) {
    const point=(x:number,y:number,z:number):XYZ=>[s*x,y,z]
    const eye=lid(s)
    b.face([eye(.012,.164),eye(.033,.167),eye(.051,.165),eye(.062,.159),
      eye(.033,.163),eye(.016,.16)],hair)
    b.face([point(.012,.148,.121),point(.019,.111,.121),point(.01,.111,.14),
      [0,.119,.15],[0,.158,.121]],shade(skin,s>0?.96:1.09))
    b.face([[0,.119,.15],point(.01,.111,.14),point(.019,.111,.121),[0,.106,.124]],lip)
    b.face([point(0,.088,.124),point(.011,.089,.123),point(.027,.091,.1185),
      point(.013,.085,.122),point(0,.084,.124)],0x79493c)
    b.face([point(0,.084,.124),point(.014,.085,.122),point(.009,.08,.12),[0,.079,.121]],shade(skin,.95))
    if(stubble)b.face([[0,.103,.124],point(.021,.099,.122),point(.036,.083,.118),
      point(.014,.093,.123),[0,.094,.126]],hair)
    const ear=[point(.084,.15,.029),point(.103,.153,.019),point(.109,.136,.011),
      point(.098,.102,.025),point(.081,.113,.042)]
    b.face(ear,[skin,shade(skin,1.07),skin,shade(skin,.93),lip])
    b.face([point(.089,.14,.032),point(.101,.143,.022),point(.097,.117,.028)],shade(skin,.73))
    b.face([point(.059,.191,.113),point(.085,.2,.085),point(.091,.129,.046),
      point(.074,.151,.079)],hair)
    b.face([point(.032,.191,.13),point(.062,.17,.1),point(.08,.201,.095)],shade(hair,1.13))
  }

  function cloth(bottom:Section,top:Section,pigment:number,close=false){
    const a=loop(bottom), c=loop(top)
    for(let i=0;i<a.length;i++){
      const j=(i+1)%a.length
      b.face([a[i],a[j],c[j],c[i]],[shade(pigment,.87),shade(pigment,.92),pigment,shade(pigment,1.05)])
    }
    if(close)b.face(c.reverse(),pigment)
  }
  const hem:Section=[.18,.106,.124,.009], fold:Section=[.209,.109,.127,.006]
  const seam:Section=[.217,.11,.128,.005]
  const high:Section=[.242,style===0?.12:.106,.124,style===1?-.021:-.004]
  const top:Section=[style===2?.292:.271,.059,.078,style===1?-.058:-.017]
  b.face(loop(hem),shade(band,.75))
  cloth(hem,fold,band)
  cloth(fold,seam,shade(cap,1.18))
  cloth(seam,high,cap)
  cloth(high,top,cap,true)
  if(style===0) {
    const brim=shade(cap,.71+.08*b.rng())
    for(const s of [-1,1]){
      b.face([[0,.193,.13],[s*.084,.2,.082],[s*.102,.189,.118],
        [s*.062,.182,.18],[0,.182,.194]],brim)
      b.face([[0,.182,.194],[s*.062,.182,.18],[s*.062,.174,.18],[0,.174,.194]],shade(brim,.7))
    }
  }else if(style===1){
    for(const s of [-1,1]){
      b.face([[s*.09,.214,-.073],[s*.02,.236,-.126],[.017,.098,-.121],[s*.089,.109,-.079]],band)
      b.face([[.017,.112,-.119],[s*.055,.13,-.116],[s*.064,.012,-.16],[.021,.041,-.141]],cap)
    }
  }else{
    cloth([.189,.108,.126,.009],[.203,.11,.129,.007],cap)
    cloth([.285,.031,.03,-.02],[.304,.026,.023,-.016],band,true)
  }
  // 两眼排在头部区间的最后，闭眼时只收拢这段眼睑、虹膜和眼白。
  const eyes=b.cursor, brow=shade(hair,.84), iris=0x3b2c27
  for(const s of [-1,1]) {
    const eye=lid(s)
    const outer=.051+.002*(version%3)
    b.face([eye(.014,.144),eye(.032,.15),eye(outer,.146),eye(.039,.139),eye(.023,.14)],
      [lip,lip,lip,shade(skin,.83),skin])
    b.face([eye(.016,.145,.001),eye(.033,.149,.001),eye(outer,.145,.001),eye(.035,.141,.001)],0xd4b693)
    b.face([eye(.026,.148,.002),eye(.038,.148,.002),eye(.038,.142,.002),
      eye(.032,.14,.002),eye(.027,.142,.002)],iris)
    b.face([eye(.013,.145,.003),eye(.029,.152,.003),eye(.043,.151,.003),eye(outer+.004,.145,.003),
      eye(.032,.148,.003)],brow)
  }
  return eyes
}
