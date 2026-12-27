import sharp from 'sharp'
import path from 'node:path'
import {fileURLToPath} from 'node:url'
import {readFile} from 'node:fs/promises'
import {strict as assert} from 'node:assert'
process.chdir(path.dirname(fileURLToPath(import.meta.url)))
const data=await readFile(path.join(process.env.EBONY_ATLAS || '../../../game/art/finish', 'atlas.webp'))
const {data:pixels,info}=await sharp(data).removeAlpha().raw().toBuffer({resolveWithObject:true})
assert.equal(info.width,4096)
assert.equal(info.height,2560)
assert.equal(info.channels,3)
assert(data.length < 3_000_000, '3 MB web texture budget exceeded')
const index=(x,y)=>(y*info.width+x)*3
let maxBorder=0
for(let tile=0;tile<40;tile++){
  const u=tile%8*512,v=Math.floor(tile/8)*512
  let sum=0, count=0, min=256,max=-1
  for(let i=12;i<500;i++){
    for(const [a,b] of [[index(u+i,v+2),index(u+i,v+8)],[index(u+i,v+509),index(u+i,v+503)],
      [index(u+2,v+i),index(u+8,v+i)],[index(u+509,v+i),index(u+503,v+i)]]){
      for(let j=0;j<3;j++){sum+=Math.abs(pixels[a+j]-pixels[b+j]);count++}
    }
    for(let j=12;j<500;j+=9){
      const k=index(u+i,v+j),val=.3*pixels[k]+.59*pixels[k+1]+.11*pixels[k+2]
      min=Math.min(min,val);max=Math.max(max,val)
    }
  }
  const error=sum/count
  assert(max-min>4,'empty tile '+tile)
  assert(error<16,'edge color leaked at '+tile)
  maxBorder=Math.max(maxBorder,error)
}
console.log('All 40 tiles present, max tile-border RGB MAE',maxBorder.toFixed(3),'of 255. WebP',data.length,'B')

