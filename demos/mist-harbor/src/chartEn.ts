import {site} from './site.ts'
import type {XZ} from './atlas.ts'
import {footpaths} from './walk.ts'

const cache=new Map<string,string>()

// Use the same plate coordinates as the click handler, including the margin
// outside the neatline. The original 1800 x 1272 print is at 75% scale.
export function chartEn(id:'island'|'town'):string {
  const prior=cache.get(id)
  if(prior)return prior
  const town=id==='town'
  const [ox,oy,k]=town?[1843.82051282,728.135198135,3.4428904429]:[1847.2205525918,810.9887424416,1.5646385335]
  const fmt=(n:number)=>Math.round(n*10)/10
  const x=(a:number)=>fmt(ox+k*a),y=(b:number)=>fmt(oy+k*b)
  const line=(p:XZ[])=>'M'+p.map(([a,b])=>x(a)+','+y(b)).join('L')
  const polygon=(p:XZ[])=>line(p)+'Z'
  const land=[site.coast,...site.islets].map(polygon).join('')
  const paper='#f4e6c5',ink='#213e40'
  let svg=`<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1272" viewBox="0 0 2400 1696" stroke-linejoin="round" stroke-linecap="round">
  <defs>
  <clipPath id="frame"><rect x="43" y="43" width="2314" height="1477"/></clipPath>
  <clipPath id="land"><path d="${land}"/></clipPath>
  <pattern id="grid" width="150" height="150" patternUnits="userSpaceOnUse"><path d="M150 0H0V150M65 75h20M75 65v20" fill="none" stroke="#bdd4cb" opacity=".28" stroke-width="2"/></pattern>
  <pattern id="crop" width="9" height="9" patternTransform="rotate(32)" patternUnits="userSpaceOnUse"><path d="M0 1h9" stroke="#665130" stroke-width="2" opacity=".34"/></pattern>
  <linearGradient id="sea" x1="0" x2="1" y1="0" y2="1"><stop stop-color="#204958"/><stop offset="1" stop-color="#0b303f"/></linearGradient>
  <radialGradient id="hill"><stop stop-color="#788c62"/><stop offset="1" stop-color="#9eaf7e" stop-opacity="0"/></radialGradient>
  </defs><rect width="2400" height="1696" fill="${paper}"/>
  <rect x="35" y="35" width="2330" height="1493" fill="none" stroke="${ink}" stroke-width="7" stroke-dasharray="27 15"/>
  <g clip-path="url(#frame)"><rect width="2400" height="1696" fill="url(#sea)"/>`
  function path(d:string,fill:string,stroke='none',w=1,extra=''){
    svg+=`<path d="${d}" fill="${fill}" stroke="${stroke}" stroke-width="${w}" ${extra}/>`
  }
  const text=(a:number,b:number,s:string,size:number,color=ink,halo='',anchor='middle')=>{
    svg+=`<text x="${a}" y="${b}" font-family="Georgia,serif" font-size="${size}" font-weight="bold" text-anchor="${anchor}" fill="${color}" ${halo?'stroke="'+halo+'" stroke-width="8" paint-order="stroke"':''}>${s}</text>`
  }
  for(const [i,tint] of ['#215563','#296874','#398289','#609b98','#a4c3ac'].entries())path(land,'none',tint,[206,146,94,54,22][i])
  svg+='<rect width="2400" height="1696" fill="url(#grid)"/>'
  path(land,'#dbcea5',ink,3)
  svg+='<g clip-path="url(#land)">'
  for(const [a,b,r] of [[-834,-207,253],[-693,-294,221],[-216,-313,201],[-879,48,210],[-558,297,191],[-54,195,133]]){
    svg+=`<circle cx="${x(a)}" cy="${y(b)}" r="${r*k}" fill="url(#hill)"/>`
  }
  // Contour strokes from the island height grid. Intersections along cell
  // edges are shared so the contour lines remain continuous across the plate.
  const h=site.heights
  const stride=town?1:2
  let contours=''
  for(let j=0;j<h.rows-stride;j+=stride)for(let i=0;i<h.cols-stride;i+=stride){
    const a=h.x+i*h.step,b=h.z+j*h.step,d=h.step*stride
    if(x(a)>2357||x(a+d)<43||y(b)>1520||y(b+d)<43)continue
    const m=j*h.cols+i,n=m+stride*h.cols
    const v=[h.samples[m],h.samples[m+stride],h.samples[n+stride],h.samples[n]]
    const step=town?100:200
    for(let z=step;z<=Math.max(...v);z+=step){
      if(z<=Math.min(...v))continue
      const corners=[[a,b],[a+d,b],[a+d,b+d],[a,b+d]]
      let first=true
      for(let u=0;u<4;u++){
        const t=(u+1)%4
        if((v[u]<z)===(v[t]<z))continue
        const f=(z-v[u])/(v[t]-v[u])
        const [px,py]=corners[u]
        contours+=(first?'M':'L')+x(px+(corners[t][0]-px)*f)+','+y(py+(corners[t][1]-py)*f)
        first=!first
      }
    }
  }
  path(contours,'none','#6b704c',1.5,'opacity=".38"')
  for(const [i,p] of site.fields.entries())path(polygon(p.polygon),['#cbb477','#a7ad72','#b7bf90'][i%3],'#a1946a')
  path(site.fields.map(p=>polygon(p.polygon)).join(''),'url(#crop)')
  path(site.gardens.map(polygon).join(''),'#94a56e','#66774f')
  path(site.salterns.map(polygon).join(''),'#9ebeb9','#f8edd5',3)
  path(site.streams.map(line).join(''),'none','#528786',3)
  for(const p of site.squares)path(polygon(p.polygon),'#e9d6ae')
  svg+='</g>'
  for(const q of site.quays)path(polygon(q.polygon),'#b79465','#6a5741',1.5)
  for(const edge of [true,false])for(const r of site.roads)
    path(line(r.points),'none',edge?'#ad9568':'#fff3d2',fmt(r.width*k+(edge?3:0)))
  for(const p of Object.values(footpaths))
    path(line(p.map(([u,,v])=>[u,v])),'none','#975d34',town?4:2,'stroke-dasharray="6 4"')
  for(const p of site.buildings)path(polygon(p.polygon),['works','shed','store'].includes(p.kind)?'#63645d':'#ac5d42','#653d31',1.3)
  for(const [a,b,r] of site.trees)svg+=`<circle cx="${x(a)}" cy="${y(b)}" r="${r*k*.45}" fill="#647954"/>`
  for(const p of site.boats){
    svg+=`<ellipse cx="${x(p.x)}" cy="${y(p.z)}" rx="${p.length*k*.45}" ry="${p.beam*k*.43}" transform="rotate(${fmt(p.yaw*180/Math.PI)} ${x(p.x)} ${y(p.z)})" fill="#ecd4a7" stroke="#4e534a" stroke-width="2"/>`
  }
  const labels:[number,number,string,number?][]=town?[
    [-314,-115,'North Shipyard'],[-203,-156,'Salt Pans'],[-81,-112,'Old Powerhouse'],
    [-455,1,'Well Lane'],[-380,98,'Ferry Pier'],[-318,152,'Chapel'],[-238,161,'Clock Square'],
    [-236,78,'Fish Market'],[-133,119,'School'],[-55,-26,'Pump House'],[-49,53,'Radio Station'],
    [61,59,'East Cape Hospital'],[16,25,'High Walk',29],[-364,197,'Water Tower'],
    [-19,-53,'North Flood Gate',28]
  ]:[
    [-966,-193,'West Light'],[-673,-278,'Wind Ridge'],[-661,164,'West Slope Village'],
    [-716,58,'West Terraces',33],[-601,367,'Lookout',32],[-321,-109,'North Shipyard'],
    [-192,-163,'Salt Pans'],[-240,160,'Old Salt Harbor',46],[-239,96,'Fish Market',31],
    [-39,-20,'Twin Locks',32],[58,65,'East Cape Hospital',32],[111,-143,'Signal Station',31]
  ]
  for(const [a,b,label,size] of labels)text(x(a),y(b),label,size??36,ink,paper)
  if(town)for(const [at,num,color] of [[0,'1','#a34b32'],[34,'2','#236660']] as const){
    svg+='<circle cx="'+x(at)+'" cy="'+y(0)+'" r="22" fill="'+color+'" stroke="'+paper+'" stroke-width="3"/>'
    text(x(at),y(0)+10,num,32,paper)
  }
  text(x(-237),y(2),'Inner Harbor',town?48:33,paper,'#164552')
  text(x(town?104:155),y(-10),'Outer Bay',town?44:35,paper,'#164552')
  if(!town)text(1500,1365,'Tidewatch Strait',42,paper,'#164552')
  svg+='<g transform="translate(2150 205)"><circle r="98" fill="#173d49" stroke="#e6c58c" stroke-width="3"/><circle r="81" fill="none" stroke="#e6c58c" stroke-dasharray="2 8" stroke-width="8"/>'
  for(let i=0;i<8;i++){
    const q=i%2?51:85
    svg+=`<g transform="rotate(${45*i})"><path d="M0 0L-14 -13L0 -${q}Z" fill="#f8e4bd"/><path d="M0 0L14 -13L0 -${q}Z" fill="#ad8953"/></g>`
  }
  text(0,-112,'N',38,paper,'#153643')
  svg+='</g></g>'
  text(66,1608,town?'Old Salt Harbor':'Mist Harbor',48,ink,'','start')
  text(68,1654,town?'TOWN PLAN   /   02':'ISLAND CHART   /   01',24,ink,'','start')
  for(const [i,[c,label]] of [['#ac5d42','Homes'],['#63645d','Workshops'],['#94a56e','Fields'],['#b79465','Quays']].entries()){
    const a=560+i*306
    path(`M${a} 1591h49v27h-49Z`,c,ink,2)
    text(a+66,1616,label,34,ink,'','start')
  }
  const metres=town?100:250
  for(let i=0;i<4;i++)svg+=`<rect x="${1875+i*metres*k/4}" y="1610" width="${metres*k/4}" height="16" fill="${i%2?paper:ink}" stroke="${ink}" stroke-width="2"/>`
  text(1875,1594,'0',30)
  text(1875+metres*k,1594,metres+' m',30)
  const url='data:image/svg+xml;charset=utf-8,'+encodeURIComponent(svg+'</svg>')
  cache.set(id,url)
  return url
}
