import {Bench,brass,bronze,ivory,mahog,pi} from './workshop'

// 手绘六格宽、八格高的小型大写体。每对数字是笔画点，空格提笔。
// 文字直接镶在釉板表面，留在本墙的批次中，门扇开启时不跟随拉伸。
const strokes:Record<string,string>={
  A:'003860 1353', B:'00084867654404 4463614000', C:'6758180701105061',
  D:'000838576661504000', E:'68080060 0454', F:'000868 0454',
  G:'67581807011050616434', H:'0008 0464 6068', I:'1018 0020 0828',
  J:'0868 5851401001', K:'0008 0368 2460', L:'080060', M:'0008336860',
  N:'00086068', O:'185867615010010718', P:'00085867655404',
  R:'00085867655404 3460', S:'675818070614546361501001', T:'0868 3830',
  U:'080110506168', V:'083068', W:'0810355068', X:'0860 0068', Y:'083468 3430',
  Z:'08680060'
}
const advance=(c:string)=>c==='I'?2:c===' '?3:6
export function letters(b:Bench,title:string,y:number,z:number,height:number,limit:number){
  const glyphs=Array.from(title)
  const span=glyphs.reduce((n,c)=>n+advance(c)+2.94,-2.94)
  const unit=Math.min(height/8,limit/span)
  let x=-unit*span/2
  for(const letter of glyphs){
    if(letter!==' '){
      for(const line of strokes[letter].split(' ')){
        for(let j=2;j<line.length;j+=2){
          const a=x+Number(line[j-2])*unit,d=y+(Number(line[j-1])-4)*unit
          const e=x+Number(line[j])*unit,f=y+(Number(line[j+1])-4)*unit
          const k=unit*.52/Math.hypot(e-a,f-d),u=(e-a)*k,v=(f-d)*k
          b.face([a+v-u*.45,d-u-v*.45,z],[e+v+u*.45,f-u+v*.45,z],
            [e-v+u*.45,f+u+v*.45,z],[a-v-u*.45,d+u-v*.45,z],ivory)
        }
      }
    }
    x+=(advance(letter)+2.94)*unit
  }
}

export function enamelPlate(b:Bench,title:string,y:number,z:number,width:number,c:number,height=.248){
  b.box(0,y,z,width,height,.062,mahog)
  b.box(0,y,z+.036,width-.027,height-.025,.022,brass)
  b.box(0,y,z+.051,width-.055,height-.049,.014,c)
  letters(b,title,y,z+.061,height*.481,width-.249)
  for(const s of [-1,1]){
    b.box(s*(width/2-.079),y,z+.06,.039,.039,.009,bronze,0,0,pi/4)
    b.box(s*(width/2-.079),y,z+.067,.018,.018,.007,brass,0,0,pi/4)
  }
}
