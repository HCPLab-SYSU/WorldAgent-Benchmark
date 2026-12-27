/**
 * Usage: node tools/chart.mjs [output-directory], defaults to astra/.work/chart.
 * Builds a print and a scalable chart from the same topography and recorded
 * crossings as the player. No tiles, remote fonts, image sources or case input.
 */
import { mkdir, writeFile } from 'node:fs/promises'
import { resolve, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { chromium } from 'playwright-core'
import { cells, plans, berths, mounts, village } from '../src/atlas.ts'
import { path } from '../src/route.ts'
import { rim, reefCentres, bankDistance } from '../src/terrain/channel.ts'
import { ground, workingEdge } from '../src/terrain/height.ts'
import { stages } from '../src/waterfront/landings.ts'
import { sampleBundle } from './sample.mjs'

const film = sampleBundle()
const graph = new Map(film.world.edges.map(e => [e.id, e]))
const names = new Map(film.world.cells.map(c => [c.id, c.name]))
const xz = ([x,,z]) => [x,z]
const loc = id => xz(mounts[id] ?? cells[id])
const asLine = e => path(e.id,e.a,e.b).map(xz)
const dirs = { left:-104, top:-88, width:224, height:150 }
const {left:L, top:T, width:W, height:H} = dirs
const X=L+W, Z=T+H
const paper='#f6eed9', tan='#dec99f', ink='#273d37', teal='#1c5056'
const ochre='#a37840', orange='#ffc060', red='#ad3d26', blue='#19466b'
const pi=Math.PI, tau=pi*2
let seed=8913
function unit(){ seed=seed*16807%2147483647; return seed/2147483647 }
const r=(a,b)=>a+(b-a)*unit(), pick=list=>list[Math.floor(unit()*list.length)]
const fmt=n=>Math.round(n*100)/100
const xy=([x,y])=>fmt(x)+' '+fmt(y)
const line=ps=>'M'+ps.map(xy).join('L')
const polygon=ps=>line(ps)+'Z'
const svg=[]
const add = s => svg.push(s)
const start = (s='')=>add('<g '+s+'>')
const end = ()=>add('</g>')
const move=(x,y,a=0)=>start(`transform="translate(${fmt(x)} ${fmt(y)}) rotate(${fmt(a)})"`)
function mark(d,fill='none',stroke='none',width=.1,attrs=''){
  add(`<path d="${d}" fill="${fill}" stroke="${stroke}" stroke-width="${width}" ${attrs}/>`)
}
const box=(x,y,w,h,col,stroke='none',sw=.1,att='')=>add(`<rect x="${fmt(x)}" y="${fmt(y)}" width="${fmt(w)}" height="${fmt(h)}" fill="${col}" stroke="${stroke}" stroke-width="${sw}" ${att}/>`)
const circle=(x,y,r,col='none',stroke='none',sw=.1,att='')=>add(`<circle cx="${fmt(x)}" cy="${fmt(y)}" r="${fmt(r)}" fill="${col}" stroke="${stroke}" stroke-width="${sw}" ${att}/>`)
function text(x,y,message,size,color=ink,attrs='',style=''){
  add(`<text x="${x}" y="${y}" font-size="${size}" fill="${color}" ${attrs} style="${style}">${message}</text>`)
}
const alpha=o=>'opacity="'+o+'"'
const roman='class="roman"'
const spaced=n=>'letter-spacing:'+n+'px'
const halo=(c,w=.62)=>`stroke:${c};stroke-width:${w}px;paint-order:stroke fill;stroke-linejoin:round;`
const title=(x,y,s,n=2.42)=>text(x,y,s,n,ink,'',halo(paper,.69)+spaced(.13))
const sound=(x,y,s,n=2.28)=>text(x,y,s,n,paper,'',halo('#26565a',.58)+spaced(.34))
const cuts=polygon(rim)
const at = (x,z,name,scale=1,rot=0,op=1) => add(`<use href="#${name}" opacity="${op}" transform="translate(${fmt(x)} ${fmt(z)}) rotate(${fmt(rot)}) scale(${fmt(scale)})"/>`)
const closed=(s)=>'<path d="'+s+'"/>'
add(`<svg xmlns="http://www.w3.org/2000/svg" width="3480" height="2580" viewBox="-108 -92 232 172" stroke-linejoin="round" stroke-linecap="round" text-anchor="middle">
<title>雾港 · 旧盐港双闸转运图（工区局部）</title>
<desc>旧盐港在西，来水渠从北侧进入西闸。避难艇经过内侧泊道与东闸，转向东南侧的医院。医护沿南崖高栈道步行。</desc>
<style>
text {font-family:"Source Han Serif SC","Noto Serif SC","STSong","SimSun",serif;font-weight:700}
.roman {font-family:Georgia,"Times New Roman",serif;font-weight:normal}
.code {font-family:Consolas,"Courier New",monospace;font-weight:normal}
</style>
<defs>
 <clipPath id="shore">${closed(cuts)}</clipPath>
 <clipPath id="window"><rect x="${L}" y="${T}" width="${W}" height="${H}"/></clipPath>
 <linearGradient id="deep" x2="1" y2="1">
  <stop stop-color="#24636c"/><stop offset=".5" stop-color="#245862"/><stop offset="1" stop-color="#103641"/>
 </linearGradient>
 <radialGradient id="patch"><stop stop-color="#f8efd6"/><stop offset=".5" stop-color="#f1e4c5" stop-opacity=".99"/><stop offset="1" stop-color="#f4e7c7" stop-opacity="0"/></radialGradient>
 <linearGradient id="marble" x1="0" x2="0.72" y1="0" y2="1"><stop stop-color="#faf2de"/><stop offset=".6" stop-color="#f0e2bc"/><stop offset="1" stop-color="#d7bf8f"/></linearGradient>
 <pattern id="etch" width=".51" height=".51" patternUnits="userSpaceOnUse" patternTransform="rotate(35)"><path d="M0 .23H.51" stroke="#394a39" stroke-width=".089" opacity=".44"/></pattern>
 <pattern id="grid" width="20" height="20" patternUnits="userSpaceOnUse"><path d="M20 0H0V20" fill="none" stroke="#c7dfc9" stroke-width=".09"/><path d="M.42 10H0M10 0V.42M9.6 10H10.4M10 9.6V10.4" stroke="#dbdfc6" stroke-width=".12"/></pattern>
 <filter id="fibre" x="0" y="0" width="100%" height="100%" color-interpolation-filters="sRGB"><feTurbulence baseFrequency="3.08" type="fractalNoise" numOctaves="3" stitchTiles="stitch"/><feColorMatrix type="saturate" values="0"/></filter>
 <g id="pine">
  <path d="M-.37 .17L.19 .12L.9 .39L.68 .45L1.11 .63L.42 .59L.48 .7L-.15 .4Z" fill="#403c2b" opacity=".33"/>
  <path d="M0 .48V-.65" stroke="#514933" stroke-width=".12"/>
  <path d="M.01-1.02L-.24-.53L-.12-.56L-.42-.13L-.26-.19L-.6 .26L-.22 .17L.05 .24L.24 .2L.48 .27L.35-.01L.47 .02L.15-.54L.26-.49Z" fill="#415840" stroke="#304939" stroke-width=".072"/>
  <path d="M0-.98L-.21-.55L-.08-.57L-.39-.16L-.2-.25L-.53 .2L-.13 .04L-.04-.11L-.12-.09L.03-.48L-.03-.44Z" fill="#9caa7d"/>
  <path d="M.04-.75L.19-.48L.08-.55M-.12-.14L.27-.03L.12-.25" stroke="#233e32" stroke-width=".04" fill="none"/>
 </g>
 <g id="foam"><path d="M-1.6 .19Q-1.21 .23-1.11 .04Q-.9 .27-.42 .1Q-.11-.04 0-.44Q.08-.01.5 .08T1.26 .01" fill="none" stroke="#e0efda" stroke-width=".093"/><path d="M-.2 .37Q.33 .58 1.32 .29" stroke="#bccfbc" stroke-width=".074" fill="none"/></g>
 <g id="rock"><path d="M-1.16 .32L-.6-.64L.43-.75L1.02-.11L.76 .51L-.36 .84Z" stroke="#2b443e" stroke-width=".086" fill="#706d58"/>
  <path d="M-1.13 .3L-.61-.59L.39-.72L.67-.24L-.33 .06L-.44 .52Z" fill="#ada281"/>
  <path d="M-.96 .16L-.48-.51L.27-.63L-.04-.31L-.52-.24Z" fill="#e1cda8"/>
  <path d="M-.29 .73L-.01 .24L1-.07L.7 .49Z" fill="#545645"/></g>
</defs>`)
box(-108,-92,232,172,'url(#marble)')
start('clip-path="url(#window)"')
box(L,T,W,H,'url(#deep)')

// The engraved washes show distance to the shore. No depth soundings are inferred.
for (const [radius,color] of [[17,'#28616b'],[12,'#2c6c73'],[8.1,'#377b7d'],[5.3,'#428883'],[3.35,'#56968b'],[2.25,'#71aa96'],[1.21,'#98b59d'],[.62,'#d4d1a4']]) {
  mark(cuts,'none',color,radius*2,alpha(.79))
}
const wash = relief(bankDistance)
for (const radius of [.41,1.22,2.24,3.34,5.32,8.13,12.06,17.1,23,31.6]){
  const d=wash(radius)
  mark(d,'none','#b4d5c1',.103,radius>6?'stroke-dasharray="1.4 .68" opacity=".36"':alpha(.58))
}
for (const r0 of reefCentres){
  const {x,z,radius}=r0
  for (let k=4;k>=0;--k) circle(x,z,radius*(1.12+k*.58),'#88bdad','none',.08,alpha(.109))
  circle(x,z,radius*1.77,'none',paper,.1,'stroke-dasharray=".24 .27" opacity=".52"')
  for(let k=0;k<21;k++){
    const a=r(0,tau), rr=Math.sqrt(unit())*radius
    at(x+Math.sin(a)*rr,z+Math.cos(a)*rr*.84,'rock',r(.21,.53)*radius,-21+r(-20,20))
  }
}
box(L,T,W,H,'url(#grid)','none',.1,alpha(.42))
for(const [a,b] of [[97,-58],[-18,-59]]) {
  for(let i=0;i<32;i++){
    const c=i*tau/32
    mark(line([[a,b],[a+250*Math.cos(c),b+250*Math.sin(c)]]),'none',paper,.075,alpha(i%4?.13:.245))
  }
  for(const rr of [28,54,86])circle(a,b,rr,'none',paper,.069,alpha(.23))
}
for(let i=0;i<1080;i++){
  const x=r(L,X),z=r(T,Z)
  if(bankDistance(x,z)<1)continue
  const w=r(.4,3.5), d=r(-.09,.07)
  mark(line([[x,z],[x+w*.27,z+d],[x+w,z+d*.6]]),'none',pick(['#c9dac3','#dfefe2','#092e37']),r(.035,.102),alpha(.25))
  if(i%7===0)at(x,z,'foam',r(.44,1.22),r(-11,13),.48)
}

// Marching contours on a downsampled copy of the actual terrain. Join segments by
// crossed grid edge. A low border outside the plate closes all height polygons.
function relief(sample){
  const pitch=.58, cols=Math.ceil(W/pitch)+6, rows=Math.ceil(H/pitch)+6
  const xx=i=>L+(i%cols-2)*pitch, zz=i=>T+(Math.floor(i/cols)-2)*pitch
  const samples=Float32Array.from({length:cols*rows},(_,i)=>
    i%cols===0 || i%cols===cols-1 || i<cols || i>=cols*(rows-1) ? -20 :sample(xx(i),zz(i)))
  return level=>{
    const adjacency=new Map(), nodes=new Map()
    function cross(i,j){
      const key=Math.min(i,j)*2+(Math.abs(i-j)===1?0:1)
      if(!nodes.has(key)){
        const t=(level-samples[i])/(samples[j]-samples[i])
        nodes.set(key,xy([xx(i)*(1-t)+xx(j)*t,zz(i)*(1-t)+zz(j)*t]))
        adjacency.set(key,[])
      }
      return key
    }
    for(let j=0;j<rows-1;j++)for(let i=j*cols;i<(j+1)*cols-1;i++){
      const a=[i,i+1,i+cols+1,i+cols]
      const edges=[]
      for(let k=0;k<4;k++){
        const b=a[k],c=a[(k+1)%4]
        if((samples[b]>level)!==(samples[c]>level))edges.push(cross(b,c))
      }
      for(let k=0;k<edges.length;k+=2){
        const a=edges[k],b=edges[k+1]
        adjacency.get(a).push(b)
        adjacency.get(b).push(a)
      }
    }
    let d=''
    for(const start of adjacency.keys()){
      let id=start,ps=[]
      while(adjacency.has(id)){
        const [a,b]=adjacency.get(id)
        ps.push(nodes.get(id))
        adjacency.delete(id)
        id=adjacency.has(a)?a:b
      }
      if(ps.length>5)d+='M'+ps.join('L')+'Z'
    }
    return d
  }
}
const contour=relief(ground)
mark(cuts,'#dfcca2',ink,.48)
start('clip-path="url(#shore)"')
for(const [h,c] of [[2.5,'#d6caa2'],[5,'#cbc49c'],[7.5,'#bcbc90'],[10,'#adb180'],[15,'#9da77a'],[20,'#939f75'],[25,'#879272'],[30,'#8e9778'],[35,'#a09f7c'],[40,'#aba37e'],[45,'#bbb08e'],[50,'#c8b794'],[60,'#d1c39d'],[70,'#dfd8bb']]){
  const d=contour(h)
  if (d)mark(d,c,'#756d50',h%10===0?.136:.071,'fill-rule="evenodd" stroke-opacity=".68"')
}
for(let h=3.75;h<36;h+=2.5){
  const d=contour(h)
  if(d)mark(d,'none','#fff3bf',.074,alpha(.49))
}

// Broken relief hachures follow the local gradient. Darker lines group along
// the lee of the headlands. Keep the unprinted flats around houses and gates.
const hatches=Array(5).fill('')
for(let i=0;i<41500;i++){
  const x=r(L,X),z=r(T,Z)
  if (bankDistance(x,z)>-.31) continue
  const h=ground(x,z)
  if(h<3.9)continue
  const dx=ground(x+.55,z)-ground(x-.55,z),dz=ground(x,z+.55)-ground(x,z-.55)
  const m=Math.hypot(dx,dz)
  if(m<.29) continue
  const side=(-dx*.52-dz*.85)/m, level=Math.min(1,Math.max(0,m*.45))
  const weight=level*(.57+side*.39)
  if (unit()>weight+.14)continue
  const k=Math.min(4,Math.floor(weight*5)+1)
  const length=r(.39,1.66)*Math.min(1.56,.52+.35*m)
  const v=dx*length/m,w=dz*length/m
  const whisker=(u,v)=>xy([x+u,z+v])
  const x0=whisker(0,0)
  hatches[k]+='M'+x0+'Q'+whisker(v*.57+r(-.087,.087),w*.53+r(-.087,.087))+' '+whisker(v,w)
}
hatches.forEach((d,i)=>{if(d)mark(d,'none',i===1?'#f8ebbd':'#32463f',.063+.017*i,alpha(i===1?.45:.11+.095*i))})
const tracks=[...graph.values()].filter(e=>e.form!=='border').map(e=>[e.id,asLine(e)])
const buildings=[
 ...village, [-41,37.77,9.65,4.92,0],[-15.8,31.2,4.83,3.96,0],[25.55,31.81,6.67,4.89,0],
 ...Object.values(plans).map(([x,,z,w,d])=>[x,z,w,d,0]),
]
const clear=(x,z)=>ground(x,z)>4 && bankDistance(x,z)<-1.25 && workingEdge(x,z)>1.4
const grove=[]
for(let i=0;i<770;i++){
  const x=r(L,77),z=r(T,Z)
  if(x< -54&&z< -36||!clear(x,z))continue
  const c=Math.sin(.15*x+.01*z)+Math.sin(.18*z-.08*x)+Math.cos(.15*x+.11*z)
  if(c<.075 || ground(x,z)>34) continue
  const n=Math.floor(r(4,16))
  const canopy=r(.84,1.73)
  for(let i=0;i<n;i++){
    const u=x+r(-3.2,3.2),v=z+r(-2.85,2.85)
    if(clear(u,v))grove.push([u,v,canopy*r(.71,1.36)])
  }
}
grove.sort((a,b)=>a[1]-b[1]).forEach(([x,z,s])=>at(x,z,'pine',s,r(-9,8),.87))
for(let i=0;i<2850;i++){
  const x=r(L,89),z=r(T,Z)
  if (bankDistance(x,z)<-2||bankDistance(x,z)>.51||Math.abs(z)<9&&x>-62&&x<42||z<35&&x>54&&z>11)continue
  at(x,z,'rock',r(.34,1.8),r(-42,21),.72)
}
end()
mark(cuts,'none','#27433e',.28)
for(const [id,ps] of tracks){
  const d=line(ps)
  mark(d,'none','#5c573f',1.14)
  mark(d,'none','#e7d6ae',.85)
  mark(d,'none','#977d55',.15,'stroke-dasharray=".59 .38"')
}
for(const e of graph.values()){
  if(e.form!=='border'||!['c45','c46','c47','c48','c49','c50','c51','c52','c53','c54'].includes(e.id))continue
  const p=asLine(e)
  mark(line(p),'none','#d9dfa8',.14,'opacity=".53" stroke-dasharray=".26 .63"')
  for (const [x,z] of [p[0],p.at(-1)]) circle(x,z,.29,'#bdd9b9')
}

function house(x,z,w,d,yaw=0,c=pick(['#ae6443','#835447','#9e5137','#705140','#ad7452','#5a6c65'])){
  move(x,z,-180/pi*yaw)
  box(-w/2+.63,-d/2+.68,w+.3,d+.2,'#524b37','none',.1,alpha(.41))
  box(-w/2-.08,-d/2-.08,w+.16,d+.16,c,'#433c31',.18)
  const over=w>d
  const a=over?w:d, b=over?d:w
  if(!over)move(0,0,90)
  mark(polygon([[-a/2,-b/2],[a/2,-b/2],[a/2-.26*b,0],[-a/2+.22*b,0]]),'#fed389','none',.1,alpha(.53))
  mark(polygon([[-a/2,b/2],[a/2,b/2],[a/2-.26*b,0],[-a/2+.22*b,0]]),'url(#etch)')
  mark(polygon([[a/2,-b/2],[a/2,b/2],[a/2-.26*b,0]]),'#392e26','none',.1,alpha(.39))
  for(let i=-a/2+b*.32;i<a/2-b*.29;i+=.41){
    mark(line([[i,-b*.46],[i,b*.48]]),'none',ink,.047,alpha(.57))
  }
  mark(line([[-a/2+.22*b,0],[a/2-.26*b,0]]),'none','#493629',.24)
  mark(line([[-a/2+.22*b,-.09],[a/2-.26*b,-.09]]),'none','#e2bc83',.1)
  if(a>4.3)box(a*.187,-b*.31,.6,.72,ink,tan,.11)
  if(!over)end()
  end()
}
for (const b of buildings.slice(0,-4))house(...b)
for(const [x,,z,w,d] of [plans.radio,plans.shelter])house(x,z,w,d)
const [cx,,cz,cw,cd]=plans.clinic
box(54.2,21.1,14.6,11.3,'#eadab5','#92724b',.14)
box(54.8,21.76,12.9,9.67,'none','#ba9d6a',.099)
for(let i=0;i<3;i++){
  house(cx+(i-1)*cw/3,cz,cw/3-.12,cd,0,i===1?'#f4e4c1':'#985039')
}
const [px,,pz,pw,pd]=plans.pumpHall
for(let i=0;i<3;i++){
  house(px+(i-1)*pw/3,pz,pw/3-.09,pd,0,i===1?'#ac704c':'#536863')
  circle(px+(i-1)*pw/3,pz,1.23,'#384642','#e9cb95',.17)
  circle(px+(i-1)*pw/3,pz,.61,'#a48f6d','#4b422d',.13)
}
for(const id of ['tide_monitor','tide_service','stair_rest']){
  const [x,z]=loc(id)
  box(x-1.5,z-1.34,3,2.68,'#cab17c','#866742',.19)
  circle(x,z,.46,ink)
}
function planks(x1,z1,x2,z2){
  const d=Math.hypot(x1-x2,z1-z2),angle=Math.atan2(z2-z1,x2-x1)
  move(x1,z1,angle*180/pi)
  box(0,-.975,d,1.95,'#773e29',ink,.15)
  box(0,-.75,d,1.5,'#b99464')
  for(let i=.118;i<d;i+=.337)mark('M'+fmt(i)+' -.81v1.62','none','#7f6540',.069)
  for(let i=.16;i<d;i+=1.41)for(const k of [-1,1])circle(i,.958*k,.15,ink,tan,.045)
  end()
}
for(const [id,ps] of tracks){
  if(['c11','c12','c19','c13','c20','c15','c17','c14','c55'].includes(id)){
    const start=id==='c11'?2:1
    for(let i=start;i<ps.length;i++)planks(...ps[i-1],...ps[i])
  }
}
function dock(x,z,w,h,ang=0) {
  move(x,z,ang)
  box(-w/2,-h/2,w,h,'#a17c54','#2e362f',.21)
  for(let i=.29;i<w;i+=.37)mark(`M${fmt(i-w/2)} ${-h/2}v${h}`,'none','#5e402e',.08)
  for(let i=.57;i<w;i+=2.17){
    box(i-w/2-.12,-h/2-.13,.27,h+.26,'#e8c994','#694d32',.05)
    circle(i-w/2,-h/2,.37,ink,'#bca475',.095)
  }
  end()
}
for(const {x,z,yaw,left,right,depth} of Object.values(stages)){
  const u=(left+right)/2, v=depth/2
  const dx=u*Math.cos(yaw)+v*Math.sin(yaw), dz=-u*Math.sin(yaw)+v*Math.cos(yaw)
  dock(x+dx,z+dz,right-left,depth,-180*yaw/pi)
}
function masonry(a,b,w){
  const len=Math.hypot(b[0]-a[0],b[1]-a[1])
  move(...a,Math.atan2(b[1]-a[1],b[0]-a[0])*180/pi)
  box(0,-w,len,w,'#aaa388','#4e5140',.134)
  box(0,-w*.32,len,w*.32,'#5e6558')
  for(let i=.18;i<len;i+=r(.92,1.57)){
    box(i,-w+.09,.091,w-.14,'#4c5044')
    if(i+.33<len)box(i+.102,-w+.087,.221,w*.57,'#dcceab')
  }
  end()
}
for (const [a,b] of [[[1.5,-7.8],[31,-7.8]],[[31,7.8],[1.5,7.8]],
  [[37,-7.8],[42,-8.9]],[[41.3,10.1],[37,7.8]],[[1.5,7.8],[-5.8,8.8]],
  [[-32,-18.5],[-32,-7.8]],[[-20,-7.8],[-20,-18.5]]]){
  masonry(a,b,1.43)
}
for (const [x,z] of [[2.2,-7.8],[13,-7.8],[17.59,-7.8],[26.89,-7.8],
                   [29.14,7.8],[22,7.8],[9.6,7.8],[3,7.8]]){
  box(x-.4,z-.45,.8,.9,'#666451',ink,.1)
}
function gate(id,angle,w){
  const [x,z]=loc(id)
  move(x,z,angle)
  for(const k of [-1,1]){
    const a=k*(w+1.89)
    box(-2.94,a-1.89,5.88,3.79,'#74634a',ink,.24)
    box(-2.48,a-1.42,4.96,2.84,'#e7cf94',ink,.15)
    box(-2.18,a-1.11,4.36,2.22,'url(#etch)')
    for(const xx of [-1.44,1.44])circle(xx,a,.6,ink,'#d7b97c',.13)
  }
  box(-.59,-w,1.18,w*2,'#3d4037',ink,.12)
  for(let y=-w+.12;y<w-.47;y+=.84){
    mark(line([[-.48,y],[.48,y+.69]]),'none','#ead6ae',.235)
  }
  for(const k of [-1,1])mark(line([[.59*k,-w],[.59*k,w]]),'none',paper,.14)
  end()
}
gate('west_gate',90,6)
gate('east_gate',0,7.8)
const [bx,bz]=loc('hospital_dock_signal')
for(const [rs,c] of [[2.62,'#4f493a'],[2.31,'#ccaa6e'],[1.93,'#f3ddac'],[1.59,'#67381f'],[1.02,'#f9eec9'],[.49,red]])circle(bx,bz,rs,c,ink,.1)
for(let i=0;i<20;i++){
  const x=bx+Math.cos(i*pi/10)*2.15,z=bz+Math.sin(i*pi/10)*2.15
  circle(x,z,.12,ink)
}

function pointer(ps,color=ink){
  const d=line(ps)
  mark(d,'none',paper,.36,alpha(.8))
  mark(d,'none',color,.142)
  circle(...ps[0],.377,color,paper,.14)
}
function route(key,ps,colour,width,pattern,outline){
  const d=line(ps)
  start(`id="${key}"`)
  mark(d,'none',outline,width+.62)
  mark(d,'none',colour,width,pattern?'stroke-dasharray="'+pattern+'"':'')
  end()
}
function arrow(point,angle,colour,outline,scale=1) {
  move(...point,angle)
  start('transform="scale('+scale+')"')
  mark('M1.84 0L-1.48-1.13L-.84 0L-1.48 1.13Z',colour,outline,.183)
  end();end()
}
function along(ps,t){
  const lengths=ps.slice(1).map(([x,y],i)=>Math.hypot(x-ps[i][0],y-ps[i][1]))
  let d=lengths.reduce((n,x)=>n+x,0)*t
  for(let i=0;i<lengths.length;i++){
    const len=lengths[i]
    if(len>0&&(d<=len||i===lengths.length-1)){
      const [x,y]=ps[i], dx=ps[i+1][0]-x,dy=ps[i+1][1]-y
      return [[x+dx*d/len,y+dy*d/len],Math.atan2(dy,dx)*180/pi]
    }
    d-=len
  }
}
const tracksFor=(target,filter=()=>true)=>film.trace.events.flatMap(e=>e.movements)
  .filter(m=>m.target_id===target&&filter(m))
  .map(m=>m.path.flatMap((id,i)=>path(id,m.cells[i],m.cells[i+1]).map(xz)))
const sails=tracksFor('evac_boat')
const walker=tracksFor('medic',m=>m.from_cell==='wharf'||m.to_cell==='hospital_court').flat()
const delivery=tracksFor('skipper',m=>m.transit.includes('medicine_box')).flat()
if(sails.length!==2||!walker.length||!delivery.length)throw new Error('缺少雾港样本移动记录')

// The same vessel at two instants. Its solid footprint is the recorded berth
// of departure. The dashed outline at the second quay is the final mooring.
const hull='M-5.18-1.15Q-5.02-1.81-4.18-1.81L2.13-1.82Q3.63-1.83 5.34 0Q3.63 1.83 2.13 1.82L-4.18 1.81Q-5.02 1.81-5.18 1.15Z'
const arrival=xz(berths.hospital_dock)
move(...arrival,90)
mark(hull,'#194b51',orange,.27,'stroke-dasharray=".55 .37"')
end()
const stage=stages.hospital_dock
const loading=[arrival[0]-1.79,stage.z]
const rampEnd=[arrival[0]-4.32,stage.z]
planks(...loading,...rampEnd)
for (const [i,ps] of sails.entries()){
  route('sail'+i,ps,orange,.84,'','#233b3a')
  for(const u of i===0?[.137,.336,.61,.906]:[.37,.755])arrow(...along(ps,u),orange,'#203737',1.24)
}
route('foot',walker,red,.724,'1.53 .76',paper)
for(const u of [.12,.29,.48,.74,.915])arrow(...along(walker,u),red,paper,.96)
mark(line([loading,rampEnd,delivery[0]]),'none',blue,.56)
route('case',delivery,blue,.749,'',paper)
for(const u of [.23,.6])arrow(...along(delivery,u),blue,paper,.97)
for(const [point,c] of [[walker[0],red],[delivery[0],blue],[delivery.at(-1),blue],[walker.at(-1),red],[sails[0].at(-1),orange],[sails[1].at(-1),orange]]){
  circle(...point,1.09,paper,ink,.203)
  circle(...point,.76,c)
}
const [sx,sz]=xz(berths.wharf)
move(sx,sz)
mark(hull,'#dfb372',ink,.24)
box(-4.52,-1.37,4.63,2.74,'#855433',ink,.11)
for(let n=0;n<10;n++)box(-4.39+.368*n,-1.33,.07,2.66,'#b88559')
box(-2.41,-1.15,.96,.87,paper,ink,.08)
mark('M-1.932-1.08v.72M-2.28-.71h.69','none',red,.21)
box(-3.76,-1.29,.48,2.58,'#3c4b46')
box(-.61,-1.19,3.37,2.38,paper,ink,.19)
box(-.34,-1.04,2.73,2.08,red)
box(.02,-1,.22,2,paper)
circle(.77,-.42,.36,ink)
box(2.54,-.72,.35,1.44,ink)
circle(3.87,0,.19,ink)
for(const s of [-1,1])for(const i of [-2.96,1.65])box(i,s*1.77-.19,.79,.38,ink)
end()
circle(...loc('cargo_hoist'),.87,'#856441',ink,.12)
mark(line([loc('cargo_hoist'),[sx-1.72,sz+1.15]]),'none',ink,.31)


// Lettering is kept separate from the relief and trace, so the map can
// be re-typeset without redrawing the shoreline or changing the routes.
function legendAt(x,y,code,name,note){
  move(x,y)
  const plate='M-12.1-5.93H12.1L13.3-4.73V3.32L12.1 4.52H-12.1L-13.3 3.32V-4.73Z'
  mark(plate,'#f1e4c5',ink,.17)
  mark(plate,'none',ochre,.083,'transform="translate(0 -.06) scale(.965 .917)"')
  for (const x of [-11.9,11.9])circle(x,-.68,.235,ochre)
  text(-3.91,-.89,name,3.17)
  text(4.19,-1.06,code,2.31,red,'class="code"')
  text(0,2.44,note,1.96,'#644a34')
  end()
}
pointer([loc('west_gate'),[-20.5,-18.5],[-9.8,-18.5],[-9.8,-22]])
legendAt(-9.8,-26.4,'c30','西闸','闭闸只截北侧来水')
pointer([[mounts.east_gate[0],-4.1],[34,-12.8],[29.6,-16.8]])
legendAt(29.6,-21.3,'c08','东闸','通往外湾的唯一闸口')
function call(id,to,where,size=2.48,words=null,sea=false){
  const p=loc(id)
  pointer([p,...to])
  if (sea)sound(...where,words??names.get(id),size)
  else title(...where,words??names.get(id),size)
}
sound(-14.8,-57,'来 水 湾',3.37)
text(-14.8,-53.07,'UPPER  INLET',1.41,'#d6e1cd',roman,spaced(.255))
sound(87,-18.49,'外  湾',4.49)
text(87,-14.14,'OUTER  BAY',1.75,'#c5dfcb',roman,spaced(.41))
sound(10,-2.7,'闸 室',2.75)
sound(-31.4,.27,'内侧泊道',2.41)
text(-34.21,3.43,'c05',1.946,paper,'class="code"',halo('#1c5557',.41))
text(-17.24,.73,'c06',1.946,paper,'class="code"',halo('#1c5557',.41))
sound(-25.86,-39.45,'来水渠',2.26)
const branch=asLine(graph.get('c30'))
for(const t of [.061,.24])arrow(...along(branch,t),'#d9ebd3','#295255',.77)
call('pump_control',[[-57,-23.2],[-75,-23.2]],[-67.54,-25.01],2.52,'双泵房与共控室')
call('tide_monitor',[[-34.5,-28.85],[-42.62,-33.79]],[-47.6,-34.93],2.24)
call('control',[[-75.1,13.21],[-87.2,13.21]],[-81.97,11.74],2.39)
call('wharf',[[-56.73,9.66],[-65.52,2.58],[-80.46,2.58]],[-73.23,.84],2.72)
call('shelter',[[-36.14,27.6],[-29.08,27.6]],[-32.41,26.12],2.31)
call('dry_store',[[-36.7,40.54],[-34.14,43.6],[-25.4,43.6]],[-29.6,46.75],2.25)
call('cliff_path',[[7.45,23.7],[20.5,23.7]],[14.02,27.03],2.7,'沿岸高栈道')
call('north_walk',[[39.7,26.61],[32.15,26.61]],[36.5,29.87],2.25)
call('hospital_dock_signal',[[63.4,9.42],[70.45,9.42]],[66.4,8.14],2.21,'引航灯',true)
call('hospital_court',[[53.7,31],[45.2,31]],[49.7,34.34],2.35)
pointer([[stage.x,21.5],[86.75,18.5],[101.44,18.5]])
sound(94,17.16,names.get('hospital_dock'),2.75)
pointer([arrival,[86.75,27],[101.44,27]])
sound(94,25.63,'靠泊 · 放跳板',2.15)
sound(94,30.41,'船工携药上岸',2.15)
call('hospital_cabinet',[[63.5,49.59],[55.55,49.59]],[58.97,53.3],2.66,'医院药柜')
call('pharmacy_entry',[[71.4,32.28],[83.8,32.28]],[85.15,35.76],2.27,'药房门厅',true)
call('channel_buoy',[[102.51,-2.51],[109.5,-2.51]],[106,1.07],2.04,'近岸浮标',true)
call('outer_bay',[[58.14,-6.55],[65.79,-6.55]],[62.34,-7.98],2.17,'外湾报码',true)
move(-90,40)
title(0,0,'旧盐港',3.24)
text(0,3.1,'S A L T P O R T',1.32,ink,roman,halo(paper,.27))
end()
move(37,-45)
move(0,0,43)
title(0,0,'分 水 长 堤',2.84)
end();end()

// Sixteen-point wind rose, with its north point keyed to atlas −Z.
move(96,-58)
for(const radius of [9.95,10.51,12.32,13.29,13.66])circle(0,0,radius,'none',paper,.105,alpha(.86))
for(let k=0;k<120;k++){
  move(0,0,k*3)
  mark('M0-13.29V'+(k%5?-12.78:-12.34),'none',paper,k%5?.056:.128,alpha(.94))
  end()
}
for(let i=0;i<16;i++){
  const a=i*tau/16
  const len=i%2?6.44:i%4?10.39:13.59
  move(0,0,a*180/pi)
  const w=i%2?.55:i%4?.9:1.26
  mark(polygon([[0,-len],[-w,-2.17],[0,0]]),i===0?'#eb8860':'#f2dea4',paper,.091)
  mark(polygon([[0,-len],[w,-2.17],[0,0]]),'#17424b',paper,.102)
  end()
}
circle(0,0,2.46,teal,paper,.132)
circle(0,0,1.61,'none',paper,.114)
circle(0,0,.54,paper)
for(const [name,x,y] of [['N',0,-15.06],['S',0,17.04],['E',16.04,1],['W',-16.04,1]]) text(x,y,name,3.2,paper,roman)
end()

// The title cartouche occupies the unused western hill, outside the route.
const ox=-78.5,oz=-62.5
add(`<ellipse cx="${ox}" cy="${oz}" rx="30" ry="30.5" fill="url(#patch)"/>`)
move(ox,oz)
text(0,-14.19,'A R K   ·   0 0 3',1.784,ink,roman)
mark('M-16-14.78H-7.1M7.1-14.78H16','none',ochre,.162)
text(.95,-3.25,'雾 港',10.29,ink,'',spaced(1.39))
text(.5,1.13,'MIST HARBOR',2.21,ink,roman,spaced(.934))
mark('M-17 4.65H-2.34M2.34 4.65H17','none',ink,.132)
mark('M0 3.65L1.55 4.65L0 5.65L-1.55 4.65Z',red)
text(.07,10.31,'旧盐港双闸转运图',2.872,ink,'',spaced(.451))
text(0,14.36,'工区局部  ·  航道与步道',1.87,'#655235')
end()
end()
for(const [k,w,c] of [[0,.46,ink],[.5,.1,ink],[1.35,.17,ink],[2.34,.05,ochre]])box(L-k,T-k,W+2*k,H+2*k,'none',c,w)
for(let i=0;i<W;i+=2){
  for(const a of [T-1.3,Z+.5]){
    box(L+i,a,2,.8,(i/2)%2?paper:ink)
  }
}
for(let i=0;i<H;i+=2){
  for(const a of [L-1.3,X+.5]){
    box(a,T+i,.8,2,(i/2)%2?paper:ink)
  }
}
for (const x of [L,X])for(const z of [T,Z]){
  circle(x,z,1.36,ink,paper,.16)
  circle(x,z,.72,paper)
  circle(x,z,.3,red)
}
const yb=71.16
move(-97,yb)
text(.05,1,'图  例',2.75,ink)
mark('M6-2.17V2.18','none',ochre,.142)
end()
for(const [x,c,outline,pattern,name] of [
  [-86.75,orange,ink,'','避难艇航线'],
  [-56.7,red,paper,'1.42 .76','医护步行'],
  [-30.8,blue,paper,'','船工携药入柜'],
  [-.1,'#9a7a51',ink,'','岸上支路'],
]){
  if(name==='岸上支路'){
    const d=line([[x,yb],[x+9.66,yb]])
    mark(d,'none',ink,.95)
    mark(d,'none','#ddc799',.67)
    mark(d,'none','#96714b',.196,'stroke-dasharray=".55 .37"')
  } else {
    route('key'+x,[[x,yb],[x+9.66,yb]],c,.77,pattern,outline)
    arrow([x+6.42,yb],0,c,outline,.94)
  }
  text(x+11.21,yb+.99,name,2.44,ink,'text-anchor="start"')
}
move(24.87,yb)
mark('M0 0H9.67','none',teal,.258,'stroke-dasharray=".3 .59"')
text(11.53,1,'支航道',2.44,ink,'text-anchor="start"')
end()
move(49.6,yb)
text(0,-.02,'西闸关闭时',2.138,ink,'text-anchor="start"')
text(0,3.08,'c05 与 c06 仍可通行',1.88,ink,'text-anchor="start"')
end()
move(80.91,yb)
for(let i=0;i<6;i++)box(i*5,-.28,5,1.1,i%2?paper:ink,ink,.133)
for(const i of [0,1,2,4,6]){
  text(i*5,-1.04,i*5,1.913,ink,roman)
}
text(15,3.65,'展示距离（米）',1.77,ink)
end()
add('<rect x="-108" y="-92" width="232" height="172" filter="url(#fibre)" opacity=".145" style="mix-blend-mode:multiply"/>')
add('</svg>')
const dir=resolve(process.argv[2] ?? fileURLToPath(new URL('../.work/chart/',import.meta.url)))
await mkdir(dir,{recursive:true})
const source=svg.join('\n')
await writeFile(join(dir,'Saltport-Chart.svg'),source)
const browser=await chromium.launch(process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH} : {channel:'chrome'})
try{
  const page=await browser.newPage({viewport:{width:3480,height:2580},deviceScaleFactor:1})
  await page.setContent('<style>body{margin:0}svg{display:block}</style>'+source)
  await page.evaluate(async()=>{await document.fonts.ready})
  await page.screenshot({path:join(dir,'Saltport-Chart.png')})
  if (process.env.CHART_PROOF){
    await page.setViewportSize({width:1624,height:1204})
    await page.addStyleTag({content:'svg{width:1624px;height:1204px}'})
    await page.screenshot({path:process.env.CHART_PROOF})
  }
}finally{await browser.close()}
console.log('Saltport-Chart •',dir)
