// Repeat geometry is integral to the pattern. A 512-pixel tile spans at least four motifs.
const many=(n,fn)=>Array.from({length:n},(_,i)=>fn(i)).join('')
const radial=(n,x,y,fn)=>many(n,i=>`<g transform="translate(${x},${y}) rotate(${360*i/n})">${fn(i)}</g>`)
const disc=(r,c,s='none',w=0)=>`<circle r="${r}" fill="${c}" stroke="${s}" stroke-width="${w}"/>`
const line=(x,y,w,h,c)=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" fill="${c}"/>`
const dot=(x,y,r,c)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${c}"/>`
const ground=(c)=>line(0,0,512,512,c)
const mirror=(shape)=>shape+'<g transform="scale(-1,1)">'+shape+'</g>'
const path=(d,f,s='none',w=1)=>`<path d="${d}" fill="${f}" stroke="${s}" stroke-width="${w}"/>`
const stroke=(d,c,w=1)=>path(d,'none',c,w)
const center=(content)=>`<g transform="translate(256 256)">${content}</g>`
const band=(a,b,c,d,id='rim')=>`<linearGradient id="${id}" x1="0%" y1="0%" x2="100%" y2="100%"><stop stop-color="${a}" offset=".02"/><stop stop-color="${b}" offset=".36"/><stop stop-color="${c}" offset=".7"/><stop stop-color="${d}" offset="1"/></linearGradient>`
const fill='url(#rim)'
export const canvas=(body)=>Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1536" height="1536" viewBox="0 0 512 512">${body}</svg>`)
export const gold=band('#754221','#e9ca81','#91542c','#ffe4a1')
export function jacquard(i){
 const [base,ink,light,shade]=[
 ['#416a62','#617c6e','#8c9070','#264946'],
 ['#923d37','#af5a39','#c18955','#733035'],
 ['#e5c696','#c69d6d','#f6deae','#ad774a'],
 ['#294758','#385964','#848875','#283646']
 ][i]
 const botanicals=[
 mirror(stroke('M0 29 C1 12 22 3 18 -11 C16 -19 8 -19 8 -8 C13 -9 14 -4 13 0 C10 6 2 12 0 21',ink,2.3)
  +path('M 1 -13 C3 -24 11 -32 15 -28 C19 -21 5 -16 1 -4Z',ink)
  +path('M1 13 Q-1 3 7 -1 Q7 7 1 13M0 3 Q-1 -6 5 -10 Q7 -3 0 3',light)
  +path('M12 15 C17 10 15 -3 28 -3 Q38 4 24 14 Q33 10 34 14 Q35 19 24 19 Q14 18 10 28 C8 15 28 17 26 4 C19 4 23 16 12 15',ink)
  +stroke('M0 33 Q6 20 17 24 Q24 25 22 32 Q19 36 16 32',light,1.3)
  +dot(4,25,1.7,light))
  +path('M0 -25 Q-11 -34 0 -46 Q11 -34 0 -25',light)
  +stroke('M0 -35 V31',ink,1.2)+dot(0,35,3.1,light),
 mirror(path('M0 34 C6 7 33 28 33 8 C22 15 20 5 7 20 Q18 4 29 5 Q21 -11 1 17',ink)
    +stroke('M0 21 Q14 6 17 11 Q20 15 11 17',light,1.4)
    +path('M0 11 C-3 -19 22 -1 22 -25 C36 -4 15 0 0 11',ink,light)
    +path('M0 -4 Q1 -19 16 -23 Q13 -10 0 -4',light)+dot(12,28,1.75,light))
    +path('M0 -18 Q-13 -26 0 -40 Q13 -26 0 -18',ink,light)+dot(0,1,2.7,light),
 radial(6,0,0,()=>path('M0 -7 C-4 -10 -10 -21 0 -29 C10 -21 4 -10 0 -7',ink,light,.86)
  +path('M0 -9 Q-5 -14 0 -20 Q5 -14 0 -9',light)
  +dot(0,-34,1.9,ink))+disc(4,light,shade,1.4),
 mirror(path('M0 15 Q3 -9 37 -7 Q38 -18 32 -20 C26 -26 20 -13 18 -28 Q14 -36 8 -26 C6 -15 4 -25 0 -10Z',ink,light,1.1)
   +many(6,j=>stroke('M0 16 Q4 -9 '+(5+j*5)+' '+(-20+j*1.7),light,.76))+stroke('M0 25 Q7 2 24 4 Q30 7 27 11 Q24 15 20 13',ink,3))
   +stroke('M0 34 Q-5 30 0 -9',light,2)+dot(0,33,2.4,light)
 ]
 const petal=botanicals[i]
 const cell=i===2?64:85.33333333333333
 let body=ground(base)
 const n=i===2?8:6
 for(let row=-1;row<=n+1;row++)for(let col=-1;col<=n+1;col++){
    const x=(col+.5*(row&1))*cell,y=row*cell
    body+=`<g transform="translate(${x},${y}) scale(${cell/96})">`+
      mirror(stroke('M0 48 C6 33 48 27 48 0 C48 -27 6 -33 0 -48',ink,1.31)+stroke('M0 46 C11 30 44 27 44 0 C44 -27 11 -30 0 -46',light,.48))
      +petal+dot(0,48,1.62,light)+dot(48,0,1.94,light)+'</g>'
 }
 return canvas(body)
}
export function porcelain(){
 const dark='#233036',iv='#ffe8bc',faint='#9d7242'
 let lines=radial(60,0,0,k=>line(k%5?-.83:-2,-216,k%5?1.66:4,k%5?10:17,dark))
 lines+=radial(12,0,0,k=>{
   const num=['XII','I','II','III','IV','V','VI','VII','VIII','IX','X','XI'][k]
   return `<text x="0" y="-149" font-family="Georgia,Times New Roman,serif" font-weight="600" font-size="46" text-anchor="middle" fill="${dark}">${num}</text>`})
 let motif=radial(12,0,0,()=>mirror(path('M0 -22 C3 -46 29 -76 18 -92 C5 -104 13 -84 4 -81 C0 -105 15 -121 0 -129',faint)
   +stroke('M1 -116 Q23 -113 21 -98',faint,2))+dot(0,-129,2.4,faint))
 let body=gold+ground('#492e20')+center(disc(255,fill)+disc(248,dark)+disc(244,fill)+disc(229,'#754f3b')+disc(225,iv)
   +disc(216,'none',dark,1.52)+disc(202,'none',faint,1.32)+disc(138,'none',dark,2.22)+disc(134,'none',faint,1.46)
   +lines+motif+disc(42,iv,faint,2)+disc(33,fill)+disc(30,iv)+disc(14,dark)+disc(7,fill))
 return canvas(body)
}
export function binding(){
 let body=ground('#221718')+'<linearGradient id="g"><stop offset="0" stop-color="#000" stop-opacity=".6"/><stop offset=".17" stop-color="#af9c80" stop-opacity=".36"/><stop offset=".41" stop-color="#fff" stop-opacity=".09"/><stop offset=".941" stop-color="#260e04" stop-opacity=".36"/></linearGradient>'
 const cs=['#8a3528','#624534','#324134','#68432a','#5b3031','#a46442','#435966','#692a2e','#8d5740','#4e3329','#725032','#343848']
 const l='#e3bd79'
 for(let j=0;j<12;j++){
  const c=cs[j],x=j*512/12,w=512/12-1.1,y=[14,31,18,42,35,18,21,31,17,6,31,19][j]
  body+=`<g transform="translate(${x} ${y}) scale(${w/40} ${(512-y)/500})">`
   +line(0,0,40,500,c)+line(2,0,2,500,'#b57d58')+line(36,0,2,500,'#2f1c1b')
  for (const k of [9,37,147,193,372,433,480]) body+=line(0,k,40,5,'#24191b')+line(2,k-5,36,2,l)+line(4,k-9,32,1,l)
  body+=line(4,44,32,99,'#2a2121')
  for (const k of [50,132])body+=line(6,k,28,3,l)
  for (const k of [71,83,92,111])body+=line(8+j%3,k,24-j%5,4,l)
  for(const k of [229,284,336,400])body+=path(`M20 ${k-19} l9 19 -9 18 -9 -18z`,'none',l,1.4)+dot(20,k,4,l)
  body+=line(3,490,34,3,l)+line(0,1,40,496,'url(#g)')+'</g>'
 }
 return canvas(body)
}
export function parquetPattern(){
  let body=''
  const s=128
  for(let y=0;y<=4;y++)for(let x=0;x<=4;x++){
    body+=`<g transform="translate(${x*s} ${y*s})">`+
      path('M-35 -64 L35 -64 64 -35 64 35 35 64 -35 64 -64 35 -64 -35Z','#eee8de','#392e29',2.2)+
      path('M-34 -61 L34 -61 61 -34 61 34 34 61 -34 61 -61 34 -61 -34Z','none','#a78451',1)+
      dot(0,0,3,'#b59461')+'</g>'
  }
  return canvas(ground('#172129')+body)
}
export function rosette(){
 let body=gold+ground('#222331')
 const dark='#172731',white='#f4e8cf',jade='#205b5c',ochre='#bd873d'
 let shape=disc(255,fill)+disc(247,dark)+disc(240,ochre)+disc(236,dark)+radial(64,0,0,()=>path('M-8 -229 L0 -236 L8 -229 L0 -221Z',white)+dot(0,-212,2.4,ochre))
 shape+=disc(207,fill)+disc(204,white)+disc(192,dark)+disc(189,jade)+
 radial(16,0,0,i=>path('M0 0 L-37 -186 L0 -172 L37 -186Z',i%2?dark:jade,ochre,1.52)
  +mirror(path('M0 -84 Q8 -123 26 -148 Q19 -111 0 -84',i%2?ochre:white)+path('M28 -143 Q13 -159 21 -171 Q34 -162 28 -143',i%2?ochre:white)+dot(16,-168,3.6,ochre)+dot(5,-133,2.4,white))
  +path('M0 -154 C-12 -163 -15 -175 0 -188 C15 -175 12 -163 0 -154',white,ochre,1))+disc(137,fill)+disc(133,dark)+radial(32,0,0,i=>dot(12,-121,2.61,ochre))
 shape+=radial(16,0,0,i=>path('M0 -37 L-25 -68 L0 -128 L25 -68Z',i%2?white:ochre,dark,2.45)+path('M0 -126 L0 -39 L21 -69Z',i%2?jade:'#865329'))
 shape+=disc(47,fill)+disc(38,dark)+radial(8,0,0,i=>path('M0 -6 Q-12 -18 0 -33 Q12 -18 0 -6',i%2?white:ochre))+disc(7,ochre)
 return canvas(body+center(shape))
}


export function glass(panel=false){
 const lead='#172c33',linecol='#cc9f57',mint='#589389',iv='#fbde97',dark='#23435b',blue='#26567a',teal='#116061',lilac='#9aa6b4',cream='#e3d9ac'
 const glass=(shape,c,w=4)=>path(shape,c,lead,w)
 const stems=panel?mirror(
   glass('M0 477 C-7 415 4 325 103 233 Q131 205 181 203 C130 190 128 166 147 124 C-16 123 -35 404 0 477Z',mint)
   +glass('M0 442 C3 356 61 280 148 256 C200 236 201 139 132 145 Q166 205 70 237 Q20 268 0 442Z',teal)
   +glass('M0 448 C61 366 128 365 163 305 C187 268 194 263 208 263 Q160 235 134 261 C151 351 45 289 0 448Z',mint)
   +glass('M0 426 Q69 357 136 362 Q167 361 196 319 Q201 417 109 403 Q52 391 0 426',teal)
   +glass('M0 453 C83 388 137 452 185 403 Q174 497 73 452 Q34 435 0 457',dark)
   +stroke('M8 425 Q56 361 137 381 Q168 382 187 342',linecol,2.1)
   +glass('M177 167 Q154 148 142 165 Q164 185 177 167Z',iv,3)
   +glass('M0 257 C5 170 68 141 69 95 Q48 48 91 28 Q148 89 66 133 Q19 177 0 257Z',blue)
   +glass('M56 107 C57 47 149 93 187 48 Q198 132 130 130 Q124 87 56 107Z',lilac)
   +glass('M0 210 C18 107 133 158 168 73 C95 65 57 82 54 115 Q6 139 0 210Z',teal))
   +glass('M0 42 Q-56 92 0 176 Q56 92 0 42Z',iv)
   +glass('M0 185 Q-44 260 0 443 Q44 260 0 185Z',teal)
   +stroke('M0 202V434',linecol,2.2):''
 const fleur=mirror(
  glass('M0 34 Q12 -53 89 -48 Q105 -16 59 4 Q46 27 0 34Z',cream,3)
  +glass('M0 34 Q77 -4 115 21 Q68 80 0 34Z',iv,3)
  +glass('M0 34 Q5 -28 29 -66 Q77 -58 48 -12 Q39 25 0 34Z','#ffc863',3)
  +stroke('M0 34 Q41 18 67 -21M0 34 Q19 10 36 -49M0 34 Q53 17 89 28',linecol,2.21))
  +glass('M0 34 Q-44 -30 0 -91 Q44 -30 0 34Z',iv,3.1)
  +glass('M0 35 Q-16 -6 0 -56 Q16 -6 0 35Z',cream,2.45)
  +glass('M0 40 Q-28 38 0 16 Q28 38 0 40Z','#ec9528',3)
 const border=mirror(
    line(197,0,58,512,dark)+line(201,0,4,512,lead)+line(219,0,2.5,512,linecol)+
    many(6,i=>`<g transform="translate(226 ${i*91})">`+glass('M0 0 L-21 48 0 91 21 48Z',teal,3)+glass('M0 27 L-12 48 0 69 12 48Z',i%2?iv:lilac,3)+'</g>'))
 const cell=panel?stems+
   `<g transform="translate(0 245)">${fleur}</g>`+
   `<g transform="translate(130 302) scale(.43) rotate(34)">${fleur}</g>`+
   `<g transform="translate(-130 302) scale(.43) rotate(-34)">${fleur}</g>`: 
   `<g transform="translate(0 256)">`+disc(193,teal,lead,5)+
   radial(12,0,0,i=>glass('M0 -20 Q-66 -93 0 -186 Q66 -93 0 -20Z',i%2?lilac:iv)
    +glass('M0 -35 Q-47 -93 0 -160 Q47 -93 0 -35Z',i%2?blue:mint)
    +glass('M0 -48 Q-27 -88 0 -133 Q27 -88 0 -48Z',i%2?cream:iv))
    +disc(53,dark,lead,6)+disc(45,iv,lead,6)+disc(23,'#ba553b',lead,3)+'</g>'
 let body=ground(blue)+many(12,i=>stroke(`M-510 ${i*91}l980 -556M-510 ${i*91-530}l980 556`,lead,2.4))
 body+='<g transform="translate(256 0)">'+border+cell+many(2,i=>line(-252,4+i*488,504,16,iv)+line(-252,8+i*488,504,8,lead))+'</g>'
 return canvas(body)
}

export function lace(){
 const c='#f9e8ca'
 let content=radial(48,0,0,i=>stroke('M0 -32 C-7 -62 7 -80 0 -125 C-9 -175 11 -175 0 -210',c,2)
    +stroke('M0 -161 Q-19 -186 0 -204 Q19 -186 0 -161',c,2)+dot(0,-186,4,c)+dot(0,-213,3,c)+dot(0,-65,3,c))
 content+=radial(16,0,0,i=>stroke('M0 -27 Q-40 -88 0 -148 Q40 -88 0 -27 M0 -44 Q-32 -89 0 -135 Q32 -89 0 -44',c,2.8)
 +path('M0 -61 Q-22 -93 0 -124 Q22 -93 0 -61',c)
 +stroke('M0 -182 Q-66 -251 0 -243 Q66 -251 0 -182 M0 -197 Q-49 -244 0 -236 Q49 -244 0 -197',c,3.1)
 +dot(0,-221,8,c))
 for(const r of [12,19,23,29,61,121,135,139,147,151,159,165,177,199,206,214,218])content+=disc(r,'none',c,2.2)
 content+=disc(9,c)
 return canvas(ground('#513729')+center(content))
}

export function panelStamp(){
 const c='#fff',grain='#797979',dark='#080808'
 let relief=ground('#676767')
 for(const [offset,strokeWidth,col] of [[4,5,c],[10,6,dark],[18,8,c],[27,3,grain],[36,5,dark],[42,6,c],[51,6,dark]]){
  relief+=`<rect fill="none" x="${offset}" y="${offset}" width="${512-offset*2}" height="${512-offset*2}" stroke="${col}" stroke-width="${strokeWidth}"/>`
 }
 relief+=center(radial(4,0,0,()=>mirror(
   path('M0 -6 C-6 -51 76 -53 48 -111 C80 -70 54 -46 35 -38 Q0 -22 0 -6',c)+
   path('M4 -55 C26 -65 9 -122 42 -147 Q9 -148 3 -115Z',c)+
   stroke('M45 -122 Q97 -179 74 -194 Q20 -203 25 -175 Q31 -153 49 -176',c,4)+
   stroke('M25 -115 C19 -78 83 -112 58 -67 C48 -49 84 -39 70 -73',c,3.8)
  )+path('M0 -75 Q-22 -115 0 -184 Q22 -115 0 -75',c)+
  path('M0 -90 Q-7 -115 0 -153 Q7 -115 0 -90',grain)+
  stroke('M-178 -126 Q-108 -107 -113 -178 L-174 -177 Z',c,7.8)+dot(-161,-159,8,c)
 )+disc(29,grain,c,3.5)+radial(8,0,0,()=>dot(0,-15,5,c))+disc(7,c))
 return canvas(relief)
}
