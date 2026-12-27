/** Offline albedo preparation. No inference or network calls in this file. */
import sharp from 'sharp'
import path from 'node:path'
import fs from 'node:fs/promises'
import {fileURLToPath} from 'node:url'
import {binding, glass, jacquard, lace, panelStamp, parquetPattern, porcelain, rosette} from './engraving.mjs'
process.chdir(path.dirname(fileURLToPath(import.meta.url)))
const collection = JSON.parse(await fs.readFile('collection.json','utf8'))
const cache = process.env.EBONY_TEXTURES || '.cache'
const destination = process.env.EBONY_ATLAS || '../../../game/art/finish'
const size=496
await fs.mkdir(destination,{recursive:true})
async function source(name){
 const src=cache+'/'+name+'.jpg'
 return fs.readFile(src)
}
async function raster(img,opts={}){
 let h=sharp(img)
 if(opts.crop){
  const {width,height}=await h.metadata()
  const [x,y,w,d]=opts.crop
  h=h.extract({left:Math.round(width*x),top:Math.round(height*y),width:Math.round(width*w),height:Math.round(height*d)})
 }
 if(opts.turn) h=opts.crop ? sharp(await h.png().toBuffer()).rotate(opts.turn):h.rotate(opts.turn)
 if(opts.blur) h=h.blur(opts.blur)
 return h.resize(size,size,{fit:'fill',kernel:sharp.kernel.lanczos3}).removeAlpha().toColourspace('srgb').raw().toBuffer()
}
const clamp=x=>Math.max(0,Math.min(255,x+.5))
const idx=(x,y)=>3*((x+size)%size+size*((y+size)%size))
function map(bytes,fn){
 for(let y=0;y<size;y++)for(let x=0;x<size;x++){
  const i=idx(x,y)
  let [r,g,b]=fn(bytes[i],bytes[i+1],bytes[i+2],x,y,i)
  bytes[i]=clamp(r); bytes[i+1]=clamp(g); bytes[i+2]=clamp(b)
 }
 return bytes
}
const tone=(img,mul,bias=0)=>map(img,(r,g,b)=>[mul[0]*r+bias,mul[1]*g+bias,mul[2]*b+bias])
const stone=map(await raster(await source('marble_rock_03'),{blur:.73}),(r,g,b)=>{
 const t=128+.247*(r*.23+g*.59+b*.18)
 return [t*1.018,t,t*.98]
})
const base=await raster(await source('plaster_grey_04'))
const veneer=await raster(await source('dark_wood'),{turn:90})
function wash(img,pattern,amount){
 return map(img,(r,g,b,x,y,i)=>{
  const f=1+amount*((pattern[i]+pattern[i+1]+pattern[i+2])/470-1)
  return [f*r,f*g,f*b]
 })
}
let seed=9069
const rand=()=> (seed=(Math.imul(1664525,seed)+1013904223)>>>0)/4294967296
function weather(img,grain,twilled=0){
 return map(img,(r,g,b,x,y,i)=>{
  let a=1+grain*((rand()+rand()-1)*.56+(base[i]-158)/141)+twilled*(x%2===0?-.031:.031)+twilled*(y%2?.044:-.044)
  return [r*a,g*a,b*a]
 })
}
async function carved(){
 const stamp=await raster(panelStamp(),{blur:2.35})
 const bump=(x,y)=>stamp[idx(x,y)]-stamp[idx(x-2,y-3)]
 return map(Buffer.from(veneer),(r,g,b,x,y,i)=>{
  const rim=stamp[i]/255,bevel=bump(x,y)
  const top=Math.max(0,rim-.67)
  const f=.96+rim*.45+bevel*.0048
  const light=bevel*.171+top*25
  return [r*f+light+top*68,g*f+light+top*47,b*f+.86*light+top*28]
 })
}
const tiles=[]
const add=(tile)=>tiles.push(tile)
const motif=async svg=>await raster(svg)
const vintage=async(id,crop,turn=0)=>raster(await source(id),{crop,turn})
// Cream selvedges are mapped within the object. Museum labels and grey studio rims are outside.
const rug0=await vintage('172571',[.058,.047,.883,.924],90)
add(tone(rug0,[1.19,1.19,1.14],4))
const rug1=await vintage('108857',[.078,.055,.852,.804])
const ramp=(k,l,h)=>{
 const t=Math.max(0,Math.min(1,(k-l)/(h-l)))
 return t*t*(3.-2.*t)
}
const dye=(a,b,t)=>a.map((c,i)=>c+(b[i]-c)*t)
add(map(rug1,(r,g,b)=>{
 const t=ramp(r-1.19*g,-9,21)
 return dye([r*1.29,g*1.116,b*.966],[b*.54+12,g*.896,r*.813],t)
}))
const rug2=await vintage('154908',[.071,.045,.846,.89],90)
add(map(rug2,(r,g,b)=>dye([r*1.062,g*.88+17,b*.895],[r*.98+56,g+98,b+83],ramp(r-1.33*g,-18,35))))
const rug3=await vintage('130131',[.047,.052,.893,.861],90)
add(tone(rug3,[1.071,.909,.934]))
for(let i=0;i<4;i++)add(weather(wash(await motif(jacquard(i)),base,.25),.073,.47))
add(tone(await raster(await source('herringbone_parquet')),[1.226,1.18,1.119],3))
add(await raster(await source('wooden_floor_01')))
add(tone(Buffer.from(veneer),[1.24,1.37,1.283],8))
add(weather(wash(await motif(binding()),veneer,.26),.124))
add(weather(wash(await motif(parquetPattern()),stone,1.1),.055))
add(map(await raster(await source('white_sandstone_blocks_02')),(r,g,b)=>[r*1.08-47,g*1.117-45,b*1.21-45]))
add(weather(await motif(lace()),.13))
add(weather(await motif(glass(false)),.31))
for(const item of collection.slice(4)){
 let pic=await raster(await source(item.id))
 add(tone(pic,[1.093,1.081,1.059],3))
}
add(weather(wash(await motif(rosette()),stone,.59),.104))
add(await carved())
add(weather(wash(await motif(porcelain()),base,.14),.065))
add(weather(wash(await motif(glass(true)),base,.327),.257))
add(tone(await raster(await source('marble_01')),[1.09,1.18,1.26]))
add(await raster(await source('quatrefoil_jacquard_fabric')))
add(await raster(await source('castle_brick_07')))
add(await raster(await source('fine_grained_wood'),{turn:90}))
if(tiles.length!==40) throw new Error('surface slots changed')
const composites=await Promise.all(tiles.map(async(data,i)=>{
 if(data.length!==size*size*3)throw Error('Unexpected tile size '+i)
 const input=await sharp(data,{raw:{width:size,height:size,channels:3}}).extend({top:8,bottom:8,left:8,right:8,extendWith:'copy'}).png().toBuffer()
 return{input,left:(i%8)*512,top:Math.floor(i/8)*512}
}))
const atlas=sharp({create:{width:4096,height:2560,channels:3,background:'#211813'}}).composite(composites)
const data=await atlas.webp({quality:89,effort:5,smartSubsample:true}).toBuffer()
const name=destination+'/atlas.webp'
await fs.writeFile(name+'.tmp',data)
await fs.rename(name+'.tmp',name)
await sharp(data).resize(1440).toFile(cache+'/proof.png')
console.log('Prepared',name,data.length,'bytes')

