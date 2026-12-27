/** Offline drawing tools. Coordinates in metres, y up. Primitives are compiled per wall,
 * not materialized as scene nodes. No geometry construction from a user's session. */
import * as T from 'three'
import {RoundedBoxGeometry} from 'three/addons/geometries/RoundedBoxGeometry.js'
import {mergeVertices} from 'three/addons/utils/BufferGeometryUtils.js'
import type {Part, LightKind, Vec, ElementType} from '../commons/spec'
export type {Vec} from '../commons/spec'
export const pi=Math.PI, half=pi/2,TWO=pi*2
export const sin=Math.sin, cos=Math.cos
export const rand=(seed=7349)=>()=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed/4294967296}
export type Finish=number|[number,number,number?,number?]
export const tex=(id:number,tint=0xffffff,u=1,v=1):Finish=>[tint,id,u,v]
export const gold=0xd4a156, bronze=0x946334, brass=0xf5cf83,ebony=0x261920,ink=0x1b1921, ivory=0xf5ddaa, walnut=0x653525, oak=0x995432,mahog=0x482226
export const wood=(c=0xd9ac90,u=1,v=1)=>tex(10,c,u,v)
export const lit=tex(32),frost=tex(33),fire=tex(34),stain=tex(35),snow=tex(36),lantern=tex(37),iron=0x363b46
const v=(p:Vec)=>new T.Vector3(...p)
const cached=new Map<string,T.BufferGeometry>()
function geom(key:string,factory:()=>T.BufferGeometry) {
 let g=cached.get(key);if(!g){g=factory();cached.set(key,g)}return g
}
const unitBox=new T.BoxGeometry(), plane=new T.PlaneGeometry()
const ball=(n:number)=>geom('b'+n,()=>new T.SphereGeometry(1,n,Math.max(4,Math.floor(n*.62))))
const rod=(n:number,ratio:number)=>geom('c'+n+':'+ratio,()=>new T.CylinderGeometry(ratio,1,1,n))
const M=new T.Matrix4(),V=new T.Vector3(),Q=new T.Quaternion(),Z=new T.Vector3(0,1,0)
const N=new T.Matrix3(),Euler=new T.Euler(),scale=new T.Vector3()
const zero:Vec=[0,0,0]
export const pt=(x:number,y:number,z:number):Vec=>[x,y,z]
class Batch {
  raw:number[]=[];idx:number[]=[]
  constructor(public part:Part){}
  write(g:T.BufferGeometry,pose:T.Matrix4,c:Finish) {
    const [col,tile,u=1,w=1]=typeof c==='number'?[c,255]:c
    const p=g.attributes.position,no=g.attributes.normal,t=g.attributes.uv
    const base=this.raw.length/9
    N.getNormalMatrix(pose)
    const tone=(col<<8)+tile
    for(let i=0;i<p.count;i++){
      V.set(p.getX(i),p.getY(i),p.getZ(i)).applyMatrix4(pose)
      this.raw.push(V.x,V.y,V.z)
      V.set(no.getX(i),no.getY(i),no.getZ(i)).applyNormalMatrix(N)
      this.raw.push(V.x,V.y,V.z,tone,t.getX(i)*u,t.getY(i)*w)
    }
    if(g.index)for(let i=0;i<g.index.count;i++)this.idx.push(base+g.index.getX(i))
    else for(let i=0;i<p.count;i++)this.idx.push(base+i)
  }
  pack(){
    const n=this.part.vertices=this.raw.length/9,ni=this.part.indexCount=this.idx.length
    const b=Buffer.alloc(24*n+ni*4)
    const bound=(x:number)=>Math.min(32767,Math.max(-32767,Math.round(x*1024)))
    for(let i=0;i<n;i++){
      const j=i*9,k=i*24,p=this.raw
      for(let l=0;l<3;l++){
        b.writeFloatLE(p[j+l],k+l*4)
        b[k+12+l]=Math.round(p[j+3+l]*127)
      }
      b.writeUInt32BE(p[j+6]>>>0,k+16)
      b.writeInt16LE(bound(p[j+7]),k+20);b.writeInt16LE(bound(p[j+8]),k+22)
    }
    b.set(Buffer.from(new Uint32Array(this.idx).buffer),24*n)
    this.raw=[];this.idx=[]
    return b
  }
}
export class Bench {
  private pose=new T.Matrix4()
  private batch!:Batch
  data:Buffer[]=[]
  list:Part[]=[]
  random=rand()
  get r(){return this.random()}
  get part(){return this.batch.part}
  begin(room:string,kind:ElementType,side=-1){
    this.flush()
    this.batch=new Batch({room,kind,side,vertices:0,indexCount:0,lights:[],anchor:this.locate(0,0,0)})
  }
  replaceable(slug:string,draw:()=>void){
    const {kind,room,side}=this.part
    const pivot=this.locate(0,0,0),front=this.locate(0,0,1)
    this.begin(room,'prop')
    this.part.slug=slug
    this.part.angle=Math.atan2(front[0]-pivot[0],front[2]-pivot[2])
    draw()
    this.begin(room,kind,side)
  }
  onWall(side:number,draw:()=>void){
    const {kind,room,side:was}=this.part
    this.begin(room,'wall',side)
    draw()
    this.begin(room,kind,was)
  }
  flush(){
    if(this.batch?.raw.length){
      this.list.push(this.batch.part)
      this.data.push(this.batch.pack())
    }
  }
  locate(x:number,y:number,z:number):Vec{return V.set(x,y,z).applyMatrix4(this.pose).toArray() as Vec}
  group(x:number,y:number,z:number,ry:number,fn:()=>void,rx=0,rz=0,s=1){
    const old=this.pose
    this.pose=new T.Matrix4().compose(V.set(x,y,z),Q.setFromEuler(Euler.set(rx,ry,rz,'YXZ')),scale.setScalar(s)).premultiply(old)
    fn();this.pose=old
  }
  add(g:T.BufferGeometry,x:number,y:number,z:number,w:number,h:number,d:number,c:Finish,ry=0,rx=0,rz=0){
    M.compose(V.set(x,y,z),Q.setFromEuler(Euler.set(rx,ry,rz,'YXZ')),scale.set(w,h,d)).premultiply(this.pose)
    this.batch.write(g,M,c)
  }
  box(x:number,y:number,z:number,w:number,h:number,d:number,c:Finish,ry=0,rx=0,rz=0){
    this.add(unitBox,x,y,z,w,h,d,c,ry,rx,rz)
  }
  bevel(x:number,y:number,z:number,w:number,h:number,d:number,r:number,c:Finish,ry=0,rx=0,rz=0,steps=1){
    const g=geom([w,h,d,r,steps].join(':'),()=>mergeVertices(new RoundedBoxGeometry(w,h,d,steps,r)))
    this.add(g,x,y,z,1,1,1,c,ry,rx,rz)
  }
  panel(x:number,y:number,z:number,w:number,h:number,c:Finish,ry=0,rx=0,rz=0){this.add(plane,x,y,z,w,h,1,c,ry,rx,rz)}
  tile(x:number,y:number,z:number,w:number,d:number,c:Finish,ry=0){this.panel(x,y,z,w,d,c,ry,-half)}
  orb(x:number,y:number,z:number,u:number,v:number,w:number,c:Finish,n=12,ry=0,rx=0,rz=0){this.add(ball(n),x,y,z,u,v,w,c,ry,rx,rz)}
  cyl(x:number,y:number,z:number,r:number,h:number,c:Finish,top=r,n=16,rx=0,rz=0){
    this.add(rod(n,Math.round(1000*top/r)/1000),x,y,z,r,h,r,c,0,rx,rz)
  }
  bar(a:Vec,b:Vec,r:number,c:Finish,end=r,n=8){
    const vec=v(b).sub(v(a))
    M.compose(v(a).lerp(v(b),.5),Q.setFromUnitVectors(Z,vec.clone().normalize()),scale.set(r,vec.length(),r)).premultiply(this.pose)
    this.batch.write(rod(n,Math.round(end/r*1000)/1000),M,c)
  }
  ring(x:number,y:number,z:number,r:number,width:number,c:Finish,rx=0,segments=32,arc=TWO,rz=0){
    const g=geom('o'+[r,width,segments,arc].join('/'),()=>new T.TorusGeometry(r,width,6,segments,arc))
    this.add(g,x,y,z,1,1,1,c,0,rx,rz)
  }
  disk(x:number,y:number,z:number,r:number,c:Finish,rx=-half,n=48){
    this.add(geom('d'+n,()=>new T.CircleGeometry(1,n)),x,y,z,r,r,1,c,0,rx)
  }
  turn(x:number,y:number,z:number,profile:[number,number][],c:Finish,n=16){
    const g=geom('l'+n+JSON.stringify(profile),()=>new T.LatheGeometry(profile.map(([h,r])=>new T.Vector2(r,h)),n))
    this.add(g,x,y,z,1,1,1,c)
  }
  cable(points:Vec[],width:number,c:Finish,n=10){
    const g=new T.TubeGeometry(new T.CatmullRomCurve3(points.map(v)),n,width,6)
    this.batch.write(g,this.pose,c)
  }
  face(a:Vec,b:Vec,c:Vec,d:Vec,mat:Finish){
    const g=new T.BufferGeometry()
    g.setAttribute('position',new T.Float32BufferAttribute([...a,...b,...c,...d],3))
    g.setAttribute('uv',new T.Float32BufferAttribute([0,0,1,0,1,1,0,1],2))
    g.setIndex([0,1,2,0,2,3]);g.computeVertexNormals()
    this.batch.write(g,this.pose,mat)
  }
  light(kind:LightKind,x:number,y:number,z:number,radius:number,glow=.22){
    this.part.lights.push({p:this.locate(x,y,z),kind,radius,glow})
  }
}

