/** Offline authoring. The executable consumes Godot ArrayMesh streams and never executes TS. */
import {writeFileSync,mkdirSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
import {gzipSync} from 'node:zlib'
import {resolve} from 'node:path'
import {Bench} from './architecture/workshop'
import {hall,gallery} from './architecture/salon'
import {buildRoom} from './architecture/joinery'
import {study,butler} from './architecture/library'
import {doctor,writer,merchant,maid} from './architecture/suites'
import {kitchen,dining} from './architecture/supper'
import {generator,shed,shedHouse,glass} from './architecture/utility'
import {facade} from './architecture/facade'
import {grounds} from './architecture/grounds'
import {landing} from './architecture/landing'
import {rooms,type Place} from './commons/places'
import type {Part} from './commons/spec'

const output=fileURLToPath(new URL('../../../game/art/estate/',import.meta.url))
const work=process.env.EBONY_BUILD_DIR || resolve('scratch')
mkdirSync(output,{recursive:true})
mkdirSync(work,{recursive:true})
const b=new Bench()
const fixtures:Partial<Record<Place,(bench:Bench)=>void>>={hall,study,butler,doctor,writer,merchant,maid,kitchen,dining,generator,shed,glass}
for(const room of rooms.filter(r=>r.h>0)){
  b.group(room.x,0,room.z,0,()=>{
    buildRoom(b,room)
    b.begin(room.id,'objects')
    const fn=fixtures[room.id]
    if(fn)fn(b);else gallery(b,room)
    if(room.id==='shed'){b.begin('shed','shell');shedHouse(b)}
  })
}
facade(b)
landing(b)
const trees=grounds(b)
b.flush()
writeFileSync(resolve(work,'blocks.bin'),Buffer.concat(b.data))
writeFileSync(resolve(work,'parts.json'),JSON.stringify({parts:b.list,trees}))

// Godot uses clockwise front faces. Avoid decoding individual vertices in GDScript.
function stream(p:Part,source:Buffer){
 const n=p.vertices
 const buffer=Buffer.alloc(36*n+4*p.indexCount)
 for(let i=0;i<n;i++){
   source.copy(buffer,12*i,24*i,24*i+12)
   for(let j=0;j<3;j++)buffer.writeFloatLE(source.readInt8(24*i+12+j)/127,12*n+12*i+4*j)
   source.copy(buffer,24*n+4*i,24*i+16,24*i+20)
   for(let j=0;j<2;j++)buffer.writeFloatLE(source.readInt16LE(24*i+20+2*j)/1024,28*n+8*i+4*j)
 }
 for(let k=0;k<p.indexCount;k+=3) {
    const from=n*24+k*4, to=n*36+k*4
    buffer.writeUInt32LE(source.readUInt32LE(from),to)
    buffer.writeUInt32LE(source.readUInt32LE(from+8),to+4)
    buffer.writeUInt32LE(source.readUInt32LE(from+4),to+8)
 }
 return buffer
}
const assets=[]
for(const id of new Set(b.list.map(p=>p.room))){
 const parts:Part[]=[],arrays:Buffer[]=[]
 b.list.forEach((p,i)=>{if(p.room===id){parts.push(p);arrays.push(stream(p,b.data[i]))}})
 const raw=Buffer.concat(arrays)
 const data=gzipSync(raw,{level:7})
 writeFileSync(resolve(output,id+'.bin'),data)
 assets.push({id,parts,size:raw.byteLength})
}
const directory=rooms.map(({id,title,en,cell,x,z,w,d,h})=>({id,title,en,cell,x,z,w,d,h}))
writeFileSync(resolve(output,'manor.json'),JSON.stringify({version:1,directory,assets,trees}))
console.log('Manor',assets.length,'separate resources',b.list.length,'surface batches',b.list.reduce((a,p)=>a+p.indexCount/3,0),'triangles')

