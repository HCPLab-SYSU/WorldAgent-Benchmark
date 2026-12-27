import type { Parcel } from '../site.ts'
import { shade } from '../paint.ts'
import { coal, cream, fir, iron, ochre, pitch, smoked, wet } from './masonry.ts'
import { casement, pitches, render, turn, type Courses } from './streets.ts'
import { shipwright } from './dockyard.ts'

function westLight(c:Courses,h:number) {
  const {shell,joinery,hardware}=c
  const granite=0x666159, whitewash=0xc1ad8e
  const gallery=h-4.16
  shell.tube([0,-.02,0],[0,1.574,0],2.822,granite,2.639,14)
  shell.tube([0,1.511,0],[0,gallery-.591,0],2.57,whitewash,1.608,14)
  shell.tube([0,gallery-.609,0],[0,gallery-.08,0],1.626,granite,2.019,14)
  shell.tube([0,gallery-.127,0],[0,gallery+.11,0],2.216,smoked,2.213,14)
  shell.tube([0,gallery+.031,0],[0,gallery+.828,0],1.346,0x563e33,1.338,12)
  // A weathered west light is separate from the track-controlled eastern
  // landing lamp. Its glass catches morning light without casting a beam.
  shell.tube([0,gallery+.804,0],[0,h-1.347,0],1.197,0x6e817d,1.202,12)
  shell.tube([0,h-1.412,0],[0,h-1.183,0],1.493,coal,1.431,12)
  shell.tube([0,h-1.183,0],[0,h-.254,0],1.506,0x5e453c,.251,12)
  shell.tube([0,h-.375,0],[0,h+.112,0],.199,pitch,.072)
  for(let i=0;i<3;i++){
    const y=3.775+i*3.183, r=2.449-i*.242
    joinery.at(0,0,0,-.216+i*2.781,()=>joinery.box(0,y,r,.408,1.052,.163,0x373636))
  }
  joinery.box(0,1.061,2.721,1.009,2.157,.251,0x36332e)
  for(let i=0;i<24;i++) {
    const a=i*Math.PI/12, x=2.036*Math.sin(a), z=2.036*Math.cos(a)
    hardware.tube([x,gallery,z],[x,gallery+1.076,z],.022,coal,.021,5)
    hardware.beam([x,gallery+1.06,z],[2.036*Math.sin(a+.262),gallery+1.06,2.036*Math.cos(a+.262)],.034,iron)
    if (i%2===0) {
      joinery.tube([x*.58,gallery+.792,z*.58],[x*.58,h-1.381,z*.58],.063,iron,.066,5)
      hardware.beam([x*.789,gallery-.918,z*.789],[x,gallery-.09,z],.115,iron)
    }
  }
}

function watch(c:Courses,p:Parcel,water:boolean) {
  const {shell,joinery,hardware}=c
  const h=p.height, base=h*(water?.65:.636)
  const wood=p.name==='望台'
  const width=p.width*.394
  if(!water&&!wood) {
    // The exposed eastern headland has a solid lime-rendered signal hut.
    shell.box(0,base*.49,0,width*1.87,base,width*1.915,0x958570)
    shell.box(0,.348,0,width*2.032,.706,width*2.036,smoked)
    joinery.box(.445,1.082,width*.973,.999,2.164,.094,0x4a4038)
    for(let i=0;i<3;i++) joinery.box(width*.944,1.961+i*1.862,.323,.067,.746,.451,wet)
  } else {
    for(let j=0;j<4;j++) {
      const a=j*Math.PI/2
      shell.at(0,0,0,a,()=>{
        shell.beam([width,0,width],[width*.72,base,width*.72],.294,wood?pitch:iron)
        shell.box(width,.247,width,.586,.54,.586,0x695e50)
        for(const s of [-1,1]) shell.beam([s*width,.231,width],[-s*width*.724,base-.23,width*.724],.081,iron)
      })
    }
    hardware.beam([-width+.312,0,width+.067],[-width*.727+.312,base,width*.727+.067],.061,iron)
    hardware.beam([-width+.827,0,width+.067],[-width*.727+.827,base,width*.727+.067],.061,iron)
    for(let i=0;i<base/.273;i++) {
      const y=i*.273,t=width*(1-.273*y/base)
      hardware.beam([-t+.312,y,t+.067],[-t+.827,y,t+.067],.03,iron)
    }
  }
  const deck=width*2.173
  shell.box(0,base,0,deck,.211,deck,smoked)
  if(water) {
    shell.tube([0,base,0],[0,h-1.011,0],2.188,0x4a5956,2.289,16)
    shell.tube([0,h-1.047,0],[0,h,0],2.477,0x4c3a34,.237,16)
    for (let j=0;j<3;j++) joinery.tube([0,base+.274+j,0],[0,base+.376+j,0],2.326,coal,2.326,16)
  } else {
    shell.box(0,base+.641,0,width*1.568,1.217,width*1.568,wood?fir:0x7e6b54)
    shell.box(0,base+1.713,0,width*1.59,1.146,width*1.59,0x393e40)
    shell.box(0,base+2.249,0,deck,.169,deck,0x4d4038)
    for(let s=0;s<4;s++) joinery.at(0,0,0,s*Math.PI/2,()=>{
      for(let j=-2;j<=2;j++)joinery.box(width*j*.393,base+1.724,width*.795,.039,1.16,.083,pitch)
      joinery.box(0,base+1.015,width*1.014,deck,.064,.063,coal)
      for(const j of [-1,0,1]) joinery.box(j*width,base+.47,width*1.014,.055,.974,.062,coal)
    })
    if (wood) pitches(c,deck,deck,base+2.311,h,0x736050,0x553b34,0)
    else {
      shell.tube([0,base+2.264,0],[0,h,0],.081,iron,.042)
      joinery.beam([-.879,h-.369,0],[.879,h-.369,0],.051,smoked)
      joinery.face([[.128,h-.391,0],[.128,h-.981,0],[1.061,h-.77,.172]],0x7f382d)
    }
  }
}

// 两厅共用通风高窗，窗台嵌入主坡，窗顶是单独出檐的窄脊。
// 四坡顶的端部退到斜脊内，避免窗台或桁架从端坡露出。
function roofMonitor(c:Courses,w:number,h:number,roof:number,auction:boolean) {
  const {shell,joinery,hardware}=c
  const half=w*.5, edge=half+.237, cap=shade(roof,1.132)
  const low=h+.062, high=low+(auction?.436:.273)
  shell.box(0,h-.306,0,w,.736,1.462,0x353d3d)
  shell.box(0,high,0,2*edge+.066,.094,.122,cap)
  for(const s of [-1,1]) {
    shell.face([[-edge,low,s*.981],[edge,low,s*.981],[edge,high,0],[-edge,high,0]],
      [shade(roof,.81),roof,cap,cap])
    shell.face([[s*half,low,-.981],[s*half,low,.981],[s*half,high,0]],0x685648)
    joinery.box(0,low-.053,s*.981,edge*2,.107,.086,shade(roof,.682))
    const bays=auction?7:6
    for(let j=0;j<bays;j++){
      const x=w*(j/bays-.5)+.054, u=x+w/bays-.108, z=s*.742
      const glass=auction?0x9a8668:0x728e8c
      joinery.face([[x,h-.454,z],[u,h-.454,z],[u,h-.024,z],[x,h-.024,z]],
        [shade(glass,.76),glass,glass,shade(glass,.94)])
      for(const t of [1/3,2/3]){
        const v=x+t*(u-x)
        hardware.face([[v-.022,h-.454,z],[v+.022,h-.454,z],[v+.022,h-.024,z+s*.042],[v-.022,h-.024,z+s*.042]],iron)
      }
    }
  }
}

// 拍卖厅开市敲钟，鱼市中柱挂扇贝行徽。两处都避开摊位伸出的雨篷。
function marketMark(c:Courses,eave:number,auction:boolean) {
  const {joinery,hardware}=c
  if(auction) {
    const y=eave-.286, z=4.951
    joinery.box(0,y,4.614,.13,.159,1.039,smoked)
    joinery.beam([0,y-.452,4.25],[0,y-.065,z],.083,iron)
    joinery.tube([0,y-.362,z],[0,y,z],.044,iron)
    joinery.tube([0,y-.677,z],[0,y-.328,z],.264,0x91613b,.136,10)
    joinery.tube([0,y-.761,z],[0,y-.644,z],.342,0xbc8a49,.25,10)
    hardware.tube([0,y-.835,z],[0,y-.75,z],.063,coal)
    hardware.beam([0,y-.821,z],[0,y-1.531,4.354],.03,0x92704d)
    hardware.box(0,y-1.526,4.314,.175,.066,.136,iron)
  } else {
    const y=eave-.647, z=4.577, brass=0xd0a261
    for(const side of [-1,1]) {
      const x=side*.409
      joinery.beam([x,eave-.15,4.27],[x,y,4.462],.065,iron)
    }
    joinery.tube([0,y,4.307],[0,y,z-.042],.664,0x604c37,.678,16)
    joinery.tube([0,y,z-.052],[0,y,z-.018],.645,brass,.647,16)
    joinery.tube([0,y,z-.021],[0,y,z],.595,0x285355,.596,16)
    for(let j=-3;j<=3;j++) {
      const a=j*.341, v=y-.263, r=.674-.017*j*j
      joinery.face([[0,v,z+.011],[r*Math.sin(a-.156),v+r*Math.cos(a-.156),z+.011],
        [(r+.041)*Math.sin(a),v+(r+.041)*Math.cos(a),z+.011],
        [r*Math.sin(a+.156),v+r*Math.cos(a+.156),z+.011]], [brass,0xf3d9a3,0xf8e3b6,0xf6d39a])
    }
    joinery.face([[0,y-.239,z+.014],[-.148,y-.355,z+.014],[.148,y-.355,z+.014]],brass)
  }
}

/** Six clear bays face the water. Stalls and staff occupy the open
 * aisles independently, on the same finished floor as the steel posts. */
function fishHall(c:Courses,p:Parcel) {
  const {shell,joinery,hardware}=c
  const w=p.width-.4, h=p.height
  const auction=p.name==='渔获拍卖厅'
  const eave=h-(auction?2.155:1.969)
  const roof=auction?0x6c4838:0x445153
  const hip=auction?0:1.269
  pitches(c,w+.38,8.973,eave,h-.326,0x7c6955,roof,hip)
  roofMonitor(c,w-hip*2-.983,h,roof,auction)
  marketMark(c,eave,auction)
  for(let j=0;j<7;j++) {
    const x=w*(j/6-.5)
    const apex=(j===0||j===6)?x-Math.sign(x)*hip:x
    shell.beam([x,eave-.061,-4.262],[x,eave-.061,4.262],.143,smoked)
    for(const s of [-1,1]){
      const z=4.25*s
      shell.tube([x,.12,z],[x,eave,z],.086,0x3b4240,.078)
      shell.box(x,.248,z,.356,.491,.366,0x726155)
      joinery.beam([x,eave-.936,z],[x,eave-.059,z-s*.979],.066,iron)
      joinery.beam([x,eave-.066,z],[apex,h-.422,0],.094,pitch)
      joinery.beam([x,eave-.061,z*.721],[apex,h-.596,0],.061,iron)
      for(const side of [-1,1]){
        if(j===0&&side<0 || j===6&&side>0)continue
        joinery.beam([x,eave-.967,z],[x+side*.929,eave-.173,z],.104,iron)
      }
      if(j===0||j===6) {
        joinery.beam([x,1.124,z],[x,1.124,s*1.646],.061,iron)
        joinery.beam([x,0,s*1.646],[x,1.179,s*1.646],.075,iron)
      }
    }
    if (j%2===1) {
      hardware.tube([x,eave,0],[x,eave-.745,0],.013,coal)
      hardware.tube([x,eave-.895,0],[x,eave-.726,0],.243,iron,.052,9)
      hardware.tube([x,eave-.903,0],[x,eave-.862,0],.18,0xecaa5a,.18,9,.68)
    }
  }
  for(const s of [-1,1]){
    shell.box(0,eave-.147,4.25*s,w+.261,.249,.142,fir)
    // Short lengths of waxed canvas at alternating ends block the wind.
    const x=auction ? -w*.301 : w*.308, l=w*.287
    joinery.face([[x-l/2,eave,4.304*s],[x+l/2,eave,4.304*s],[x+l/2,2.639,4.633*s],[x-l/2,2.796,4.618*s]],
      [0x554c41,0x726655,0xa48d68,0x897856])
  }
}

function archivolt(c:Courses,x:number,y:number,r:number,color:number) {
  // Recessed doorway and arch voussoirs. Keep the portal in shadow.
  c.shell.box(x,y/2,.026,2*r,y,.069,0x382e2b)
  for(let j=0;j<9;j++) {
    const a=Math.PI*j/9,b=Math.PI*(j+1)/9
    c.shell.face([[x,y,.071],[x+r*Math.cos(a),y+r*Math.sin(a),.071],[x+r*Math.cos(b),y+r*Math.sin(b),.071]],
      [0x3a3430,0x625a4b,0x645b4c])
    if(j%2===1)c.hardware.beam([x,y,.088],[x+r*Math.cos(a),y+r*Math.sin(a),.088],.042,0x967854)
    c.joinery.face([[x+r*Math.cos(a),y+r*Math.sin(a),.079],[x+r*Math.cos(b),y+r*Math.sin(b),.079],
      [x+(r+.189)*Math.cos(b),y+(r+.189)*Math.sin(b),.092],[x+(r+.189)*Math.cos(a),y+(r+.189)*Math.sin(a),.092]],
      shade(color,.854+.186*c.joinery.rng()))
  }
  c.joinery.box(x,y,.119,r*2,.092,.134,smoked)
  for(const s of [-1,1]) {
    c.joinery.box(x+s*(r+.091),y*.5,.119,.201,y,.272,color)
    c.joinery.box(x+s*(r+.089),y,.12,.315,.126,.327,shade(color,.84))
    c.hardware.box(x+s*.143,y*.487,.092,.053,.126,.086,ochre)
    c.joinery.box(x+s*r*.5,y*.5,.079,r-.025,y-.032,.017,0x4b3830)
    c.hardware.box(x+s*r*.5,y*.327,.094,r-.189,y*.487,.019,0x42322c)
    c.hardware.box(x+s*r*.5,y*.803,.094,r-.195,y*.257,.019,0x353138)
  }
  c.joinery.box(x,-.018,.149,r*2+.512,.198,.536,0x84735e)
}

function portico(c:Courses,z:number,h:number) {
  const {shell,joinery,hardware}=c
  const creamStone=0xbaab91
  shell.box(0,-.578,z+.55,8.65,1.156,1.1,0x706353)
  for(let j=0;j<9;j++) joinery.box((j-4)*.961,-.069,z+.55,.951,.146,1.102,shade(0x958167,.938+.112*joinery.rng()))
  shell.box(0,3.352,z+.488,8.411,.173,1.133,0x91816a)
  shell.box(0,3.456,z+.47,8.685,.083,1.189,creamStone)
  for(const x of [-3.986,-1.326,1.326,3.986]){
    const q=z+.786
    shell.box(x,.29,q,.455,.589,.461,0x887961)
    shell.tube([x,.55,q],[x,3.129,q],.175,creamStone,.137,8)
    joinery.box(x,3.159,q,.476,.225,.457,creamStone)
    joinery.box(x,3.024,q,.374,.074,.363,0x988b6e)
    hardware.tube([x,.531,q],[x,.669,q],.221,0x9b8b70,.203)
    joinery.box(x,3.941,q+.152,.272,1.078,.272,0xa59479)
    joinery.box(x,4.495,q+.146,.345,.082,.341,creamStone)
  }
  joinery.box(0,4.374,z+.933,8.321,.07,.068,iron)
  for(let i=-21;i<=21;i++) hardware.box(i*.187,3.922,z+.933,.019,.885,.023,coal)
  for(const s of [-1,1]) {
    joinery.box(s*3.986,4.374,z+.465,.068,.07,.937,iron)
    for(const v of [.21,.39,.57,.75])hardware.box(s*3.986,3.922,z+v,.023,.885,.023,coal)
    for (let j=0;j<9;j++) {
      const y=.352+j*.736
      joinery.box(9.206*s,y,z+.069,.323+j%2*.237,.697,.139,shade(creamStone,.854))
    }
    // Two smaller banners frame the civic entrance. The wind pulls the
    // lower end of each away from the masonry at a slightly different angle.
    joinery.beam([s*1.741,h,z],[s*2.216,h+.37,z+.75],.039,iron)
    joinery.face([[s*1.836,h+.097,z+.158],[s*2.193,h+.336,z+.709],
      [s*2.22,h-.521,z+.859],[s*1.86,h-.75,z+.349]],s<0?0x774039:0x495452)
  }
}

function chapelEnd(c:Courses,w:number,d:number) {
  const {joinery,hardware}=c
  for(const sign of [-1,1]) turn(c,w*.5*sign,0,0,sign*Math.PI/2,()=>{
    joinery.tube([0,6.969,-.019],[0,6.969,.204],1.059,0x8b7860,1.053,14)
    joinery.tube([0,6.969,.205],[0,6.969,.242],.912,0x353636,.908,14)
    for(let k=0;k<8;k++) {
      const t=k*.7854, x=Math.cos(t), y=Math.sin(t)
      hardware.beam([x*.154,6.969+y*.154,.267],[x*.935,6.969+y*.935,.267],.062,0x927555)
    }
    hardware.tube([0,6.969,.25],[0,6.969,.31],.198,0xa48959,.192)
    for(const s of [-1,1])joinery.beam([0,9.553,.071],[s*d*.5,6.591,.071],.153,0x8f826e)
  })
}

// 四面拱腹搭在钟楼原有角墩上，从海面仍可透过拱洞看见钟身与天空。
function bellArch(c:Courses,h:number) {
  const {shell,joinery}=c
  const spring=h-2.68, lintel=h-1.082, radius=1.393
  for(let i=0;i<10;i++) {
    const a=Math.PI*(i/10-.5), b=a+Math.PI/10
    const x=radius*Math.sin(a), y=spring+radius*Math.cos(a)
    const u=radius*Math.sin(b), v=spring+radius*Math.cos(b)
    for(const z of [1.394,1.862]) {
      shell.face([[x,y,z],[u,v,z],[u,lintel,z],[x,lintel,z]],z<1.5?0x756858:0x968162)
    }
    shell.face([[x,y,1.394],[u,v,1.394],[u,v,1.862],[x,y,1.862]],0x72604e)
    const r=radius+.146
    joinery.face([[x,y,1.862],[u,v,1.862],[r*Math.sin(b),spring+r*Math.cos(b),1.901],
      [r*Math.sin(a),spring+r*Math.cos(a),1.901]],i%3===1?0xc2aa87:0xbca583)
  }
}

/** A copper bell lantern above the civic clock gives the fish market a
 * sight line up to the square. The roof and weather vane are visible at sea. */
function lantern(c:Courses,h:number,z:number) {
  const {shell,joinery,hardware}=c
  const copper=0x44625e, dark=0x2b393b, brass=0xbb8a44
  shell.at(0,h-.3,z,Math.PI/4,()=>{
    shell.tube([0,-.81,0],[0,0,0],2.68,copper,1.21,4)
    shell.tube([0,-.07,0],[0,.109,0],1.36,dark,1.38,4)
  })
  shell.tube([0,h-.194,z],[0,h+.046,z],.947,0xa08c6f,.906,8)
  for(let j=0;j<8;j++){
    const a=j*Math.PI/4
    const x=.787*Math.sin(a),v=z+.787*Math.cos(a)
    shell.tube([x,h,v],[x,h+1.36,v],.089,dark,.067,5)
    joinery.tube([x,h+1.18,v],[x,h+1.35,v],.084,copper,.141,5)
  }
  joinery.tube([0,h+.41,z],[0,h+1.06,z],.465,0x8b6c46,.216)
  joinery.tube([0,h+.34,z],[0,h+.5,z],.535,brass,.37)
  joinery.tube([0,h+.19,z],[0,h+1.47,z],.065,coal)
  shell.tube([0,h+1.315,z],[0,h+1.475,z],1.08,0x253332,1.116)
  shell.tube([0,h+1.475,z],[0,h+1.82,z],1.116,copper,.649)
  shell.tube([0,h+1.82,z],[0,h+2.91,z],.652,0x395452,.096)
  joinery.tube([0,h+2.77,z],[0,h+3.96,z],.056,iron,.034)
  joinery.tube([0,h+2.833,z],[0,h+3.032,z],.139,brass,.112)
  joinery.beam([-.865,h+3.504,z],[.792,h+3.504,z],.052,brass)
  joinery.face([[-1.033,h+3.504,z],[-.613,h+3.693,z],[-.613,h+3.309,z]],brass)
  hardware.face([[.42,h+3.504,z],[.96,h+3.75,z],[.84,h+3.504,z],[.96,h+3.254,z]],brass)
}

/** A limewashed nave and attached square belfry, a two-storey school, or
 * the arcaded council chamber. Each landmark keeps a distinct silhouette. */
function civic(c:Courses,p:Parcel) {
  const {shell,joinery,hardware}=c
  const w=p.width-.284, d=p.depth-.272, h=p.height
  const chapel=p.kind==='church', school=p.kind==='school'
  const eave=chapel?6.656:school?6.03:6.958
  const lime=chapel?0xcabd9e:school?0xb78b66:0xd5c8aa
  pitches(c,w,d,eave,chapel?9.653:school?h:h-1.635,lime,school?0x793e2d:0x674338,school?1.791:0,!chapel)
  for(let j=0;j<4;j++) {
    const width=j%2?d:w
    turn(c,[0,w/2,0,-w/2][j],0,[d/2,0,-d/2,0][j],j*Math.PI/2,()=>{
      render(shell,width,eave,lime)
      const n=j%2?3:school?5:7
      for (let k=0;k<n;k++) {
        const x=width*((k+.5)/n-.5)
        if(chapel) {
          if(j===0&&k<=1) continue
          if(j===1&&k===1) archivolt(c,x,2.734,1.106,0x837661)
          else casement(c,x,2.471,.926,2.813,k===3?.281:0)
          if(k!==0) {
            const u=x-width/(2*n)
            joinery.box(u,2.186,.191,.413,4.372,.48,0x887865)
            joinery.box(u,4.39,.197,.517,.128,.517,smoked)
          }
        } else {
          if(j===0 && (k===(n-1)/2||(!school&&k>1&&k<5))) archivolt(c,x,2.14,.897,cream)
          else casement(c,x,.895,1.166,1.826,0)
          if(!school && j===0 && k===3) {
            casement(c,x,3.578,1.353,2.709,0)
            joinery.box(x,3.907,.084,1.32,.613,.062,0x485553)
            joinery.box(x,3.907,.134,.058,.618,.055,smoked)
          } else casement(c,x,eave-2.351,1.271,1.68,(k+j)%5===1?.187:0)
        }
      }
      if (!chapel) joinery.box(0,3.337,.044,width,.146,.181,0x98836a)
    })
  }
  if (chapel) {
    const x=-w*.334, z=d*.303
    shell.box(x,h*.372,z,3.741,h*.744,3.724,0xa68d70)
    turn(c,x,0,z+1.87,0,()=>{
      archivolt(c,0,2.753,1.047,0x8b7660)
      joinery.box(0,4.266,.102,3.194,.163,.303,0x807562)
      joinery.tube([0,6.069,-.021],[0,6.069,.142],.686,0x625141,.629,12)
      joinery.tube([0,6.069,.143],[0,6.069,.151],.517,0x342f2a,.508,12)
      for(const s of [-1,1]) {
        joinery.box(s*1.631,4.643,.074,.214,9.286,.159,0x8e775f)
        joinery.box(s*1.631,.57,.128,.4,1.128,.257,0x75614e)
      }
    })
    chapelEnd(c,w,d)
    shell.box(x,h-.971,z,4.096,.23,4.125,0x796a5a)
    shell.at(x,0,z,Math.PI/4,()=>shell.tube([0,h-.865,0],[0,h-.226,0],2.848,0x5b4136,.176,4))
    joinery.tube([x,h-.274,z],[x,h+.85,z],.049,iron)
    joinery.box(x,h+.469,z,.642,.07,.061,iron)
    for(let j=0;j<4;j++) turn(c,x,0,z,j*Math.PI/2,()=>{
      shell.box(1.632,h-2.169,1.627,.477,2.574,.471,0x968162)
      joinery.box(0,h-3.437,1.808,3.885,.161,.203,0x75614e)
      bellArch(c,h)
    })
    joinery.tube([x,h-2.646,z],[x,h-1.678,z],.674,0x805f42,.295,10)
    joinery.beam([x,h-1.807,z],[x,h-1.041,z],.091,iron)
    joinery.tube([x,h-2.733,z],[x,h-2.543,z],.769,0xb8894b,.624,10)
    joinery.tube([x,h-2.932,z],[x,h-2.722,z],.088,iron)
    for(const s of [-1,1]) {
      joinery.box(0,.269,s*d/2,w,.539,.146,0x736557)
      joinery.box(0,eave-.306,s*d/2,w,.176,.129,0x988672)
      for(let j=0;j<6;j++) {
        const u=w*((j+1)/7-.5)
        if(s>0&&Math.abs(u-x)<1.87) continue
        joinery.box(u,.477,s*(d/2+.193),.511,.974,.587,0x625a4f)
        joinery.beam([u,4.166,s*(d/2+.336)],[u,4.966,s*d/2],.282,0x867460)
      }
    }
  } else if(!school) {
    // A glazed clock lantern terminates the stairs from the square.
    const z=d*.358
    portico(c,d/2,eave)
    shell.box(0,8.111,z,3.278,3.246,3.573,0x968167)
    joinery.box(0,6.688,z,3.484,.138,3.681,0x9f8c6f)
    joinery.box(0,9.428,z,3.399,.185,3.602,0x735c4a)
    shell.box(0,9.694,z,3.518,.133,3.751,smoked)
    lantern(c,h,z)
    for(const s of [-1,1]){
      joinery.box(s*1.524,8.089,z+1.819,.212,2.66,.18,0xc3af8b)
      joinery.box(s*1.524,9.292,z+1.861,.372,.153,.238,0xd5c6a4)
      for(const x of [w/7*2,w/7*3]){
        joinery.box(s*x,6.444,d/2+.097,1.78,.119,.254,0xdac9a1)
        joinery.box(s*x,2.861,d/2+.097,1.58,.115,.237,0xcbb89c)
        for(const j of [-1,1]){
          joinery.box(s*x+j*.708,5.519,d/2+.043,.13,1.788,.155,0xb4a182)
          joinery.box(s*x+j*.663,1.808,d/2+.043,.13,1.908,.155,0xb4a182)
        }
      }
      shell.box(s*6.108,8.718,-1.046,.64,2.257,.657,0x9a6e56)
      joinery.box(s*6.108,9.799,-1.046,.824,.179,.817,0x5e5147)
    }
    const face=z+1.849
    joinery.tube([0,8.406,z+1.77],[0,8.406,face+.118],.961,0x393534,.922,16)
    joinery.tube([0,8.406,face+.117],[0,8.406,face+.13],.876,0xad7e43,.867,24)
    joinery.tube([0,8.406,face+.131],[0,8.406,face+.152],.823,0xecd8aa,.817,24)
    joinery.beam([-.533,8.096,face+.176],[0,8.406,face+.176],.063,coal)
    joinery.beam([0,8.406,face+.185],[.382,8.943,face+.185],.055,coal)
    for(let i=0;i<12;i++){
      const a=i*Math.PI/6
      hardware.box(.726*Math.cos(a),8.406+.726*Math.sin(a),face+.166,.115,.042,.029,coal,0,0,a)
    }
  } else {
    for(const s of [-1,1]) {
      joinery.box(s*(w/2-.117),eave/2,d/2,.245,eave,.184,0x8a7157)
      joinery.beam([s*1.301,2.619,d/2],[s*1.301,3.219,d/2+.724],.086,smoked)
    }
    joinery.box(0,3.243,d/2+.429,3.694,.125,1.106,0x4a5753,.139)
    joinery.box(0,.016,d/2+.186,3.449,.241,.562,0x807664)
  }
}

/** Named parcels are explicitly authored. Ordinary industry around the dry
 * dock uses the same zinc and timber construction as the more distant sheds. */
export function landmark(c:Courses,p:Parcel) {
  if (p.kind==='works' && p.name) {
    shipwright(c,p)
    return true
  }
  switch(p.kind) {
    case 'light': westLight(c,p.height); break
    case 'tower': watch(c,p,p.name==='山坡水塔'); break
    case 'market': fishHall(c,p); break
    case 'townhall': case 'church': case 'school': civic(c,p); break
    default: return false
  }
  return true
}
