import type { Scene } from 'three'
import { mounts, plans } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { building } from './sight.ts'
import { cream, fir, floor, iron, ochre, pitch, plaster, shell, smoked, spall } from './masonry.ts'
import { exhaust, leanTo, tileRoof } from './tiles.ts'
import { pendants } from '../weather/interior.ts'
import { pendant } from './lamps.ts'

const pearl=0xc2b196, verdigris=0x435957, umber=0x5c4539

// 门厅与走廊共用同一套青漆木作。室内坐标转向门内，两个窗台之间留给门套。
function porch(b:Batch) {
  casing(b,0,2.295,2.763)
  b.at(0,0,-shell,Math.PI,()=>{
    dado(b,-2.7,-1.148)
    dado(b,1.148,3.42)
    casing(b,0,2.295,2.763)
    for(const s of [-1,1]){
      const u=s*1.349
      b.box(u,1.229,.027,.112,.514,.058,fir)
      for(const y of [1.052,1.406])b.box(u,y,.103,.053,.049,.124,ochre)
      b.tube([u,1.025,.158],[u,1.432,.158],.023,0x997b55,.023,6)
    }
  })
  // 旧石勒脚、檐口、窗楣和一根向海排水的落水管。
  for(const [x,w] of [[-3.526,4.748],[4.926,7.548]]){
    b.box(x,.18,.023,w,.358,.093,0x75695a)
    b.box(x,.377,.057,w,.063,.123,0x96856d)
    b.box(x,3.703,.068,w,.074,.146,0x8a7862)
  }
  for(const x of [-4.31,-2.67,3.835,5.7,7.529]) {
    b.box(x,2.812,.045,1.186,.123,.126,0x9d896f)
    b.box(x,2.897,.069,1.264,.052,.172,pearl)
  }
  for(const x of [-5.736,2.7,8.531]) {
    b.box(x,2.054,.034,.316,3.324,.094,0xaf9c80)
    b.box(x,3.596,.064,.415,.169,.144,0x938068)
  }
  drain(b,-5.427,3.877)
  // 檐沟、斜撑和包铁柱脚。灯具低于雨棚，避开门洞的净宽。
  b.tube([-2.19,2.992,1.246],[2.19,2.992,1.246],.067,verdigris,.067,6)
  for(const s of [-1,1]){
    const u=s*1.8
    b.beam([u,3.263,.014],[u,2.926,1.159],.096,verdigris)
    b.beam([u,2.558,.67],[u,3.17,.105],.065,iron)
    for(const y of [.338,2.506,3.031])b.tube([u,y-.041,.67],[u,y+.041,.67],.093,verdigris,.093,6)
    const x=1.493*s
    b.box(x,2.289,.059,.151,.331,.132,iron)
    b.box(x,2.387,.174,.074,.054,.204,ochre)
    b.tube([x,2.297,.261],[x,2.41,.261],.151,verdigris,.064,8)
    b.tube([x,2.107,.261],[x,2.295,.261],.074,0xdbc18a,.098,8,.23)
    b.tube([x,2.084,.261],[x,2.116,.261],.086,iron,.086,8)
  }
  // 十字牌上缘的折边和四角的固定铆钉。
  b.box(0,4.117,.151,.851,.047,.237,verdigris)
  for(const s of [-1,1])for(const t of [-1,1])b.box(s*.339,3.724+t*.317,.221,.042,.042,.029,ochre)
}

function drain(b:Batch,x:number,h:number){
  b.tube([x,.242,.137],[x,h,.137],.059,verdigris,.059,7)
  b.tube([x,.242,.137],[x,.102,.351],.062,iron,.079,7)
  for(const y of [.536,2.241,h-.223])b.box(x,y,.091,.159,.064,.232,iron)
}

function wardWindows(b:Batch, centres:number[], head:number, height:number){
  b.box(0,height-.201,.05,13.66,.114,.122,0x96846b)
  for(const x of centres) {
    b.box(x,head+.079,.042,1.388,.158,.118,0xa28e73)
    b.box(x,head+.17,.068,1.444,.046,.163,pearl)
  }
  for(const x of [-6.456,6.456])drain(b,x,height)
}

// 护墙板顺着门洞分段，扶手和座椅随所属墙面一起隐去。
function dado(b:Batch, left:number, right:number) {
  const w=right-left, x=(right+left)/2
  b.face([[left,.055,.012],[right,.055,.012],[right,.89,.012],[left,.89,.012]],
    [0x33413f,0x35403c,0x65776e,0x5a6e67])
  b.box(x,.076,.028,w,.137,.054,0x363b36)
  b.box(x,.884,.039,w,.083,.072,verdigris)
  b.box(x,.934,.045,w,.031,.093,0x82715a)
  const n=Math.ceil(w/.64)
  for(let j=1;j<n;j++)b.box(left+j*w/n,.494,.025,.037,.701,.03,0x4b5d56)
}

function casing(b:Batch, x:number, width:number, h:number) {
  for(const s of [-1,1]) {
    const u=x+s*(width/2+.065)
    b.box(u,h/2,.032,.127,h,.092,verdigris)
    b.box(u+s*.048,h/2,.085,.021,h,.024,0x728076)
    b.box(u,.135,.059,.159,.27,.106,0x384542)
  }
  b.box(x,h+.052,.057,width+.281,.125,.102,verdigris)
  b.box(x,h+.134,.081,width+.38,.048,.141,0x747969)
}

function waitingNook(b:Batch) {
  dado(b,-6.56,-3.0585)
  dado(b,-1.4215,-.715)
  dado(b,.715,2.1)
  casing(b,-2.24,1.637,2.329)
  casing(b,0,1.43,2.329)
  // 窄木长椅，铸铁支脚和被磨亮的椅面前沿。
  b.at(-4.84,0,0,0,()=>{
    for(const side of [-1,1]) {
      const x=side*1.045
      b.beam([x,.025,.151],[x,.952,.09],.058,iron)
      b.beam([x,.031,.552],[x,.435,.473],.063,iron)
      b.beam([x,.389,.08],[x,.389,.552],.069,iron)
      b.beam([x,.408,.49],[x,.639,.493],.045,iron)
      b.box(x,.646,.326,.089,.055,.448,fir)
    }
    b.box(0,.34,.247,2.18,.086,.078,pitch)
    for(let j=0;j<3;j++)b.box(0,.453,.21+j*.151,2.344,.064,.143,0x845e42)
    for(let j=0;j<2;j++)b.box(0,.686+j*.169,.158-j*.013,2.307,.145,.053,0x79543f,-.081)
    b.box(0,.472,.584,2.31,.014,.01,0xa57a52)
    b.face([[-1.16,.007,.06],[-1.13,.007,.631],[1.31,.007,.501],[1.11,.007,.059]],
      [0x3e403b,0x726d5b,0x736f60,0x393b35])
  })
  // 软木板仅表现纸张、夹子和折角，不添加文字。
  b.at(-5.091,1.762,0,0,()=>{
    b.box(0,0,.041,1.754,1.056,.097,pitch)
    b.box(0,0,.091,1.649,.954,.02,0x80664e)
    for(const [x,y,w,h,a] of [[-.514,.058,.438,.633,.054],[.006,-.049,.439,.566,-.04],[.517,.144,.35,.42,.086]]) {
      b.box(x,y,.109,w,h,.009,x>0?0xb9ac87:pearl,0,0,a)
      b.box(x,y+h*.48,.123,.077,.047,.023,iron)
      for(let j=0;j<4;j++){
        const v=h*(.262-.129*j)
        b.box(x-v*a,y+v,.117,w*(j===0?.44:.724),j===0?.029:.012,.004,j===0?verdigris:0x897961,0,0,a)
      }
      b.face([[x+w*.319,y-h*.471,.121],[x+w*.459,y-h*.345,.121],[x+w*.316,y-h*.367,.143]],0xd0bd9a)
    }
  })
  b.box(-3.741,1.899,.043,.676,.125,.076,fir)
  for(const u of [-3.931,-3.565]) {
    b.beam([u,1.891,.068],[u,1.952,.218],.038,ochre)
    b.box(u,1.951,.219,.068,.056,.043,ochre)
  }
  b.face([[-4.033,1.141,.092],[-3.821,1.178,.081],[-3.89,1.942,.203],[-3.982,1.931,.199]],
    [0x56443b,0x694b41,0x975e47,0x765241])
  b.face([[-3.987,1.335,.177],[-3.792,1.374,.211],[-3.89,1.942,.205],[-3.959,1.935,.201]],
    [0x684335,0x935744,0x9a6751,0x794c3d])
}

function specimen(b:Batch, x:number, y:number, z:number, index:number) {
  const glass=[0x433d32,0x684322,0x355255,0x70452e,0x958973][index%5]
  const w=.045+.026*b.rng()
  const high=y+.122+.136*b.rng()
  b.tube([x,y,z],[x,high,z],w,glass,w,7)
  b.tube([x,high,z],[x,high+.036,z],w,glass,w*.483,7)
  b.tube([x,high+.034,z],[x,high+.076,z],w*.486,0x88684a,w*.486,6)
  b.tube([x,high+.031,z],[x,high+.048,z],w*.655,glass,w*.656,7)
  const label=y+(high-y)*.489
  const face=z+w+.004
  b.box(x,label,face,w*1.52,.064,.013,index%3?0xb6a37d:0x9d9d80)
  b.box(x,label+.007,face+.008,w*.923,.011,.006,0x6b4e3a)
  b.face([[x-w*.572,high,z+w*.82],[x-w*.63,label+.034,z+w*.82],[x-w*.464,high-.011,z+w*.901]],0xa89980)
}

/** The new delivery occupies a real recess cut between the two assemblies of
 * specimen drawers. Keep all set dressing outside the transfer envelope. */
function receivingDesk(b:Batch, top:number) {
  const hardwood=0x725342
  b.box(0,.076,0,3.826,.152,.786,0x392e2a)
  b.box(0,top/2,0,3.766,top-.151,.784,0x3b312a)
  for(let i=0;i<8;i++) {
    const x=(i-3.5)*.467
    for(let j=0;j<3;j++){
      const y=.245+.235*j
      b.box(x,y,.398,.452,.224,.048,shade(hardwood,.869+.19*b.rng()))
      b.box(x,y,.429,.15,.068,.015,0x91754f)
      b.box(x,y+.01,.438,.125,.037,.008,0xc4b18a)
      b.tube([x-.056,y-.028,.452],[x+.056,y-.028,.452],.016,ochre,.016,6)
    }
  }
  b.box(0,top-.074,.004,3.921,.084,.848,fir)
  b.box(0,top-.024,.002,3.983,.048,.884,0x98755a)
  b.box(0,top-.046,.452,3.932,.016,.012,0xaa886b)

  for(const s of [-1,1]){
    const x=1.293*s
    b.box(x,top+.892,-.321,1.276,1.783,.12,0x353032)
    for(let row=0;row<4;row++) {
      const y=top+row*.425
      b.box(x,y-.02,-.123,1.312,.042,.459,hardwood)
      if (row===1 || row===3) {
        for(let j=0;j<5;j++) specimen(b,x+(j-2)*.223,y+.002,-.046,Math.floor(b.rng()*9))
      } else if(row===2) {
        for(let j=0;j<3;j++) {
          const u=x+(j-1)*.374
          b.tube([u,y,-.107],[u,y+.232,-.107],.113,0x988771,.126,10)
          b.tube([u,y+.228,-.107],[u,y+.278,-.107],.141,0x7b684c,.094,10)
          b.box(u,y+.104,.022,.154,.083,.022,0xb6a886)
          b.box(u,y+.096,.034,.099,.011,.004,0x514139)
          b.tube([u,y+.274,-.107],[u,y+.312,-.107],.031,0x705a42,.041,6)
        }
      } else {
        for(let j=0;j<4;j++) {
          const u=x+(j-1.5)*.298
          b.box(u,y+.178,-.065,.267,.328,.299,j===2?0x695b4a:0x5e544b)
          b.box(u,y+.252,.086,.124,.071,.032,0x958167)
          b.box(u,y+.238,.105,.056,.013,.026,0x40332e)
        }
      }
    }
    for (const u of [s*.631,s*1.929]) {
      b.box(u,top+.84,-.129,.068,1.692,.507,hardwood)
      b.box(u,top+.84,.128,.052,1.682,.036,0x88674e)
      b.box(u,top+.113,.13,.071,.226,.041,0x5b473e)
    }
  }
  // Rolled zinc hood and a narrow inspection lamp above the open bay.
  b.box(0,top+1.721,-.114,4.027,.119,.582,umber)
  b.box(0,top+1.802,-.096,4.151,.058,.659,0x705749)
  b.box(0,top+1.312,-.233,1.249,.834,.19,0x414b43)
  b.box(0,top+.835,-.018,1.277,.082,.635,umber)
  b.box(0,top+.774,.193,1.092,.072,.141,0x4c463b)
  b.tube([-.495,top+.739,.211],[.495,top+.739,.211],.029,0xf8dda5,.029,8,.823)
  b.box(0,top+1.309,-.133,.826,.545,.024,0x938975)
  for(let k=-2;k<=2;k++) {
    b.box(0,top+1.31+k*.073,-.114,.722,.009,.014,smoked)
    b.box(k*.137,top+1.311,-.112,.009,.43,.011,smoked)
  }
  b.box(-.149,top+1.234,-.108,.318,.032,.019,0x6f3530)
  // Open office ledger, carbon copy and pencil sit to one side of the shelf.
  b.at(.973,top,.294,-.163,()=>{
    b.box(.051,.014,0,.483,.028,.258,0x4b3835)
    for(const s of [-1,1]){
      b.box(s*.119+.051,.038,0,.228,.031,.24,0xbeb194,0,0,-s*.045)
      for(let j=0;j<5;j++) b.box(s*.124+.056,.055,j*.033-.079,.124+.055*b.rng(),.003,.005,0x846d4e,0,0,-s*.045)
    }
    b.tube([-.154,.064,.105],[.011,.064,.061],.007,0x6c432c,.007,6)
    b.tube([.011,.064,.061],[.038,.064,.054],.007,ochre,0,6)
  })
  // 深青衬板和三毫米厚的接货毡承托浅色箱体，留出原来的落箱位置。
  b.box(0,top+.398,-.349,1.221,.791,.054,0x30413e)
  b.box(0,top+.0015,.038,1.108,.003,.725,0x48564d)
  b.box(0,top+.003,.368,1.07,.001,.008,0x897553)
  for(const s of [-1,1]){
    b.box(s*.496,top+.748,.212,.039,.074,.09,ochre)
    b.box(s*.306,top+1.57,-.106,.082,.064,.027,0x83674a)
    b.box(s*.621,top+.414,.151,.022,.72,.014,0x9a7653)
    for(const y of [.425,.85,1.275])b.box(s*1.293,top+y-.036,.112,1.221,.021,.024,pitch)
  }
  // 搪瓷盘与卷起的纱布放在账簿对面。断续的浅色边线表现台面磨痕。
  b.at(-1.186,top,.275,.046,()=>{
    b.box(0,.014,0,.593,.025,.259,0x50605d)
    b.box(0,.028,0,.564,.009,.23,0x989988)
    for(const s of [-1,1]){
      b.box(0,.041,.123*s,.593,.036,.016,verdigris)
      b.box(.288*s,.041,0,.017,.036,.243,verdigris)
    }
    for(const x of [-.192,-.063,.066]){
      b.tube([x,.093,-.082],[x,.093,.09],.061,0xb6ac92,.061,9)
      b.tube([x,.093,.09],[x,.093,.094],.024,fir,.024,8)
    }
    b.tube([.197,.031,0],[.197,.128,0],.064,0x836746,.064,8)
    b.tube([.197,.128,0],[.197,.153,0],.07,iron,.07,8)
  })
  for(const x of [-1.76,-.752,.563,1.233]){
    b.face([[x-.143,top-.009,.445],[x+.203,top-.002,.445],[x-.064,top-.001,.445]],0xbd9269)
  }
}

function cot(b:Batch) {
  b.box(0,.442,0,.794,.082,1.881,iron)
  b.box(0,.555,0,.786,.161,1.878,0xab9f88)
  b.box(0,.642,-.221,.803,.062,1.378,0x626d68)
  b.box(0,.696,.677,.526,.155,.303,0xc4b9a3,.141,0,-.061)
  b.box(.381,.539,.013,.071,.295,1.158,0x565e57)
  for(const s of [-1,1]) {
    b.tube([-.39,.789,s*.929],[.39,.789,s*.929],.018,iron)
    for(const x of [-.39,.39]) b.tube([x,0,s*.929],[x,.796,s*.929],.024,iron)
  }
}

/** The ward predates the lower east dispensary. Its shaded second storey
 * and the small return wing step back from the landing. */
export function clinic(scene:Scene) {
  const h=3.943
  const wing=building(scene,'Quay infirmary',plans.clinic,h)
  const [x,y,z]=plans.clinic
  const [cx,cy,cz]=mounts.hospital_cabinet
  wing.staticWork('Receipt and wards',b=>{
    floor(b,14.6,13.6,0x8d8a7b,.997,0,-1.4)
    floor(b,1.4,9,0x827e69,.761,2.3,6.6)
    // Fade the board edges towards the junctions with the plaster.
    for(const s of [-1,1]) {
      b.box(1.046*s,.004,-3.059,.061,.007,7.44,0x4d5f5b)
      b.box(1.16*s,.004,-3.059,.013,.007,7.44,0x776754)
    }
    b.at(cx-x,0,cz-z,Math.PI,()=>receivingDesk(b,cy-y))
    for(const u of [-5.357,-3.147,-.956,1.134,3.216,5.263]) {
      b.at(-6.88,0,u,Math.PI/2,()=>cot(b))
    }
    // Crated linen on an open-backed shelving unit in the smaller wing.
    for(let j=0;j<3;j++) {
      const u=4.238+j*1.084
      for(let i=0;i<3;i++){
        const level=.211+.716*i
        b.box(u,level-.036,5.931,1.084,.074,.663,smoked)
        for(let k=0;k<2;k++) {
          const height=.24+b.rng()*.315
          const px=u+.487*(k-.5)
          b.box(px,level+height/2,5.922,.441,height,.592,k?0x7e6347:0x8a755d)
          b.box(px,level+height/2,5.92,.078,height+.006,.607,0x513d32)
        }
      }
    }
    for(let j=0;j<4;j++) b.box(3.693+j*1.084,1.029,5.627,.062,2.058,.073,pitch)
  })
  wing.screen('Arcade','z',-6.8,b=>b.at(0,0,-6.8,Math.PI,()=>{
    b.at(-1.6,0,0,0,()=>plaster(b,8.6,h,0xb29b7e,[
      [-2.71,.918,1.172,2.74,0],[-1.07,.914,1.172,2.74,.06],[1.6,2.295,0,2.763],[3.596,.53,1.264,2.293,0],
    ],0xaf9f85))
    b.at(5.7,0,0,0,()=>plaster(b,6,h,pearl,[[-1.865,.911,.814,2.767,0],[0,.937,.814,2.767,.082],[1.829,.897,.814,2.767,0]],0xa4987e))
    b.at(0,0,.528,0,()=>leanTo(b,4.311,1.324,3.378,2.997,0x475751))
    for(const s of [-1,1]) {
      b.tube([1.8*s,.166,.67],[1.8*s,3.144,.67],.072,iron,.047)
      b.box(1.8*s,.158,.67,.257,.319,.253,smoked)
      b.beam([1.8*s,2.494,.67],[1.27*s,3.108,.67],.049,iron)
    }
    // A dark enamel pharmacy lozenge, visible from the seaward court.
    b.box(0,3.724,.13,.794,.764,.169,0x2b403c)
    b.box(0,3.724,.228,.426,.115,.035,0xbab79c)
    b.box(0,3.724,.224,.115,.435,.036,0xbab79c)
    b.box(1.492,1.518,.087,.463,.297,.059,verdigris)
    for(const t of [-1,0,1]) b.box(1.492,1.518+t*.055,.121,t===1?.184:.343,.02,.012,0xada48b)
    porch(b)
  }))
  wing.screen('Seaward turn','x',5.9,b=>b.at(5.9,0,-4.5,Math.PI/2,()=>{
    plaster(b,4.6,h,0xab9177,[[-1.119,.847,1.243,2.65,.112],[.974,.852,1.243,2.65,0]])
    spall(b,-.219,.338,.947,.727,0x8f725c)
    b.box(0,.18,.023,4.6,.358,.093,0x75695a)
    b.box(0,.377,.057,4.6,.063,.123,0x96856d)
    b.box(0,3.703,.068,4.6,.074,.146,0x8a7862)
    for(const x of [-1.119,.974])b.box(x,2.728,.042,1.083,.156,.136,0x95806b)
  }),-4.5,4.6)
  wing.screen('Linen delivery','z',-2.2,b=>b.at(6.6,0,-2.2,Math.PI,()=>plaster(b,1.4,3.24,0x937960,[[0,.718,1.45,2.326,0]])),6.6,1.4)
  wing.screen('Store shutters','x',7.3,b=>b.at(7.3,0,2.3,Math.PI/2,()=>{
    plaster(b,9,3.24,0xac967b,[[-2.817,1.27,1.238,2.341,0],[-.685,.89,1.23,2.353,0],[2.153,1.15,1.23,2.361,.153]])
    spall(b,1.104,.303,.648,1.038,0x785f4d)
    for (const dx of [-3.95,.354,4.17]) b.tube([dx,.276,.072],[dx,3.217,.072],.053,smoked)
  }),2.3,9)
  wing.screen('Long ward','x',-8.7,b=>b.at(-8.7,0,0,-Math.PI/2,()=>{
    const windows=[-5.403,-3.218,-1.032,1.189,3.312,5.332]
    plaster(b,13.6,h,pearl,windows.map((dx,i)=>[dx,1.167,.963,2.843,i===4?.192:0]))
    wardWindows(b,windows,2.843,h)
    b.box(0,.182,.024,13.6,.36,.092,0x75695a)
    b.box(0,.38,.056,13.6,.064,.121,0x96856d)
  }))
  wing.screen('Rear','z',6.8,b=>b.at(0,0,6.8,0,()=>{
    b.at(-1.4,0,0,0,()=>plaster(b,14.6,h,0x9f8b74,[[-5.679,.914,1.314,2.547,0],[1.334,1.369,1.379,2.648,0]]))
    b.at(6.6,0,0,0,()=>plaster(b,1.4,3.24,0x928377))
  }))
  wing.screen('Ward corridor','x',-2.7,b=>b.at(-2.7,0,0,-Math.PI/2,()=>{
    plaster(b,13.6,h,0xa19a80,[[-4.209,1.713,0,2.416],[-1.497,1.084,.975,2.4,0],[3.42,1.233,0,2.358]],0x928574,false)
  }))
  wing.screen('Stockroom entries','x',3.42,b=>b.at(3.42,0,0,-Math.PI/2,()=>{
    plaster(b,13.6,h,0x92886f,[[-2.24,1.637,0,2.329],[0,1.43,0,2.329]])
    waitingNook(b)
  }))
  wing.screen('Dispensary screen','z',2.107,b=>b.at(.36,0,2.107,0,()=>{
    plaster(b,6.123,h,0x786a56,[],0xb4a07b)
    b.box(-.36,1.739,-.263,3.866,1.886,.155,0x3e3e38)
  }),.36,6.12)
  wing.screen('Upper walk','y',h-.144,b=>{
    for(const light of pendants.clinic){
      const [u,,v]=light
      const storage=u>3.42, ward=u< -2.7
      const top=storage?3.29:h-.14
      if(!ward)b.beam([storage?3.42:-2.7,top,v],[storage?7.3:5.9,top,v],.103,fir)
      pendant(b,light,top)
    }
    b.at(-5.7,h,0,0,()=>{
      const lights: [number,number,number,number,number][]=[[-1.8,.866,.554,2.209,0],[0,.788,.554,2.241,.545],[1.875,.786,.554,2.217,0]]
      for (const s of [-1,1]){
        b.at(0,0,s*6.8,s===1?0:Math.PI,()=>plaster(b,6,2.799,pearl,lights))
        b.at(s*3,0,0,s*Math.PI/2,()=>plaster(b,13.6,2.799,0xbdab92,[-5.2,-2.64,0,2.596,5.252].map((u,j)=>[u,.88,.646,2.253,j===2?.31:0])))
      }
      b.box(0,.038,-6.868,6.17,.142,.203,0x8d7c6a)
      b.box(-3.067,.038,0,.201,.142,13.68,0x8d7c6a)
      for(const [u] of lights){
        b.box(-u,2.312,-6.845,1.154,.117,.129,0xa48f71)
        for(const s of [-1,1]) {
          b.box(-u+s*.621,1.393,-6.844,.337,1.658,.085,verdigris)
          for(const y of [.721,2.057])b.box(-u+s*.621,y,-6.894,.353,.097,.032,0x66746a)
        }
      }
      for(const v of [-6.456,6.456])b.tube([-3.137,-.016,v],[-3.137,2.746,v],.059,verdigris,.059,7)
      b.box(0,-.065,0,6,.149,13.58,0x6a6355)
      tileRoof(b,6,13.6,2.799,1.519,pearl,0x774638,1.488)
      exhaust(b,-1.122,3.716,2.804,4.721,.699,0xb09778)
    })
    b.at(1.6,0,0,0,()=>tileRoof(b,8.6,13.6,h,1.996,cream,0x684037,.84))
    b.at(6.6,0,2.3,Math.PI/2,()=>leanTo(b,9.368,1.784,3.922,3.26,0x605d56))
    for(const s of [-1,1]) {
      b.face([[5.884,3.191,2.3+s*4.5],[5.884,3.844,2.3+s*4.5],[7.301,3.191,2.3+s*4.5]],0x958670)
    }
  })
  return wing.update
}
