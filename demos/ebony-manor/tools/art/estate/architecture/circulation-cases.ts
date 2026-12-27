import {Bench,brass,bronze,ebony,gold,half,ivory,mahog,pi,wood,cos,sin,tex} from './workshop'
import {letters} from './circulation-letters'
const pair=[-1,1]

// 侧廊的机械召唤铃。木匣内每间一根拉线，铜铃全部静止，不给案件添加呼叫事件。
export function houseBells(b:Bench,x:number){
  b.group(x,2.091,.098,0,()=>{
    b.box(0,0,.044,1.653,1.361,.107,wood(0xac7b61,1.4,1))
    b.box(0,.002,.101,1.526,1.246,.022,0x183631)
    for(const s of pair){
      b.box(s*.782,0,.135,.087,1.411,.113,mahog)
      b.box(s*.756,0,.192,.016,1.381,.019,brass)
      b.box(0,s*.664,.131,1.751,.083,.142,mahog)
      b.box(0,s*.617,.174,1.671,.018,.092,bronze)
      b.box(0,s*.718,.137,1.789,.025,.167,gold)
      b.box(.404*s,.819,.062,.863,.073,.086,mahog,0,0,-s*.231)
      b.box(.404*s,.858,.082,.894,.019,.095,brass,0,0,-s*.231)
    }
    for(let j=0;j<6;j++){
      const px=(j%3-1)*.486,y=j<3?.293:-.285
      b.box(px,y+.123,.124,.232,.074,.038,mahog)
      for(const d of pair)b.disk(px+d*.091,y+.123,.15,.013,brass,0,8)
      b.ring(px,y+.11,.158,.069,.011,bronze,0,14)
      b.ring(px,y+.11,.158,.047,.01,gold,0,12)
      b.bar([px,y+.111,.157],[px,y+.021,.221],.014,bronze,.014,8)
      b.turn(px,y-.097,.221,[[0,.108],[.019,.105],[.035,.077],[.104,.057],[.127,.026],[.14,.013]],gold,14)
      b.cyl(px,y-.098,.221,.107,.013,bronze,.107,14)
      b.orb(px,y-.107,.221,.022,.026,.022,ebony,7)
      b.box(px,y-.203,.125,.303,.078,.026,ebony)
      b.group(px,y-.203,.141,0,()=>letters(b,['I','II','III','IV','V','VI'][j],0,0,.045,.262))
      b.box(px+.164,y+.183,.123,.008,.221,.009,bronze)
      b.box(px+.112,y+.081,.126,.109,.009,.011,bronze)
    }
  })
}

// 壁柜做成嵌入木护墙的浅柜，顶层存放成叠的浅色布草。
export function linen(b:Bench,x:number){
  b.group(x,1.194,.097,0,()=>{
    b.box(0,.784,.015,1.755,1.603,.056,ebony)
    for(const s of pair){
      b.box(s*.84,.796,.12,.079,1.584,.235,wood())
      b.box(s*.84,.795,.245,.012,1.564,.016,gold)
      b.box(s*.396,.425,.202,.77,.772,.067,wood(0xc29571))
      b.panel(s*.396,.425,.241,.642,.621,tex(39,0xd3ae91))
      b.box(s*.062,.442,.246,.057,.157,.023,bronze)
      b.orb(s*.062,.444,.272,.022,.022,.029,brass,8)
    }
    for(const y of [0,.85,1.194,1.569]){
      b.box(0,y,.132,1.799,.065,.246,mahog)
      b.box(0,y-.019,.256,1.808,.014,.012,bronze)
    }
    for(let j=0;j<6;j++){
      const x=(j%3-1)*.519,y=j<3?.884:1.228
      for(let i=0;i<3+(j%2);i++){
        const w=.447-.014*((j+i)%3),q=y+.035+i*.066
        b.box(x,q,.132,w,.066,.161,i%2?0xd2bc9b:0xefe0c0)
        b.cyl(x,q,.213,.033,w,i%2?0xd2bc9b:0xefe0c0,.033,8,0,half)
        b.box(x-.126,q,.243,.025,.064,.008,0x536963)
      }
    }
  })
}

// 西翼按植物图谱陈列干压叶片，画心用薄面，前框和挂绳保留真实厚度。
export function herbarium(b:Bench,x:number,count:number,variant:number){
  for(let k=0;k<count;k++){
    const i=variant+k
    b.group(x+(k-(count-1)*.5)*.821,2.145,.112,0,()=>{
      b.box(0,0,.016,.703,1.023,.062,mahog)
      b.panel(0,0,.05,.633,.949,0xc3a47c)
      b.panel(0,.016,.052,.523,.799,0xe8d5af)
      for(const d of pair){
        b.box(.327*d,0,.051,.015,.996,.017,gold)
        b.box(0,.487*d,.051,.674,.014,.017,gold)
        b.bar([0,.694,.002],[.224*d,.502,.021],.005,bronze,.005,5)
      }
      b.disk(0,.691,.017,.026,brass,0,9)
      const sway=i%2?-1:1
      for(let j=0;j<8;j++){
        const px=(j-3)*.018*sway,py=-.301+j*.073
        b.bar([px,py,.055],[px+.018*sway,py+.073,.055],.006,0x50572f,.005,5)
        const d=j%2?-1:1
        const len=(.157-.009*j)*(.88+.1*(i%3))
        b.orb(px+d*len*.46,py+.07,.059,len*.66,i%2?.022:.033,.006,
          [0x485531,0x66703e,0x455345][(i+j)%3],7,0,0,d*.651)
      }
      for(let j=0;j<5;j++){
        const u=pi*2*j/5
        b.orb(.09*sway+.042*sin(u),.306+.042*cos(u),.063,.031,.043,.006,
          [0x984332,0xb88229,0x835871][i%3],7,0,0,-u)
      }
      b.disk(.09*sway,.306,.072,.024,0x583224,0,9)
    })
  }
}

// 东翼画廊对面是一幅镶嵌木画，取正立面三段屋身、拱券和飞檐的轮廓。
export function manorRelief(b:Bench){
  b.group(-1.18,2.222,.107,0,()=>{
    b.box(0,0,.023,4.322,1.624,.071,wood(0xa77a63,3,1))
    b.box(0,0,.074,4.109,1.414,.052,0x223d43)
    for(const s of pair){
      for(const [w,h,z,c] of [[4.275,1.564,.076,bronze],[4.114,1.428,.106,brass],[3.973,1.277,.103,bronze]]){
        b.box(s*w*.5,0,z,.029,h,.027,c)
        b.box(0,s*h*.5,z,w+.029,.027,.027,c)
      }
      b.bar([s*1.855,.799,.045],[s*1.361,1.069,.013],.008,bronze)
      b.disk(s*1.361,1.068,.02,.034,gold,0,10)
    }
    for(let i=-2;i<=2;i++){
      const x=i*.677,crown=i===0?.275:i%2?.047:.178,w=i%2?.652:.714
      b.box(x,(crown-.424)/2,.121,w,crown+.424,.034,i%2?0x99734a:0xc7995e)
      b.box(x,crown+.025,.146,w+.072,.063,.035,ivory)
      b.box(x,crown+.104,.122,w,.123,.03,mahog)
      if(!(i%2))for(const s of pair){
        b.box(x+.171*s,crown+.153,.146,.401,.032,.032,brass,0,0,-s*.413)
        b.box(x+.232*s,crown+.214,.125,.047,.152,.026,bronze)
      }
      for(let j=-1;j<=1;j++)for(const y of [-.271,-.055]){
        const v=x+j*.177,arch=i===0&&j===0&&y<-.1
        b.box(v,y,.148,arch?.158:.095,arch?.262:.137,.033,0x201f25)
        b.disk(v,y+.057,.166,arch?.079:.047,ebony,0,12)
        if(!arch)b.box(v,y,.168,.012,.134,.009,gold)
      }
    }
    b.box(0,-.423,.151,3.617,.036,.034,gold)
    letters(b,'EBONY MANOR',-.532,.11,.085,1.446)
  })
}
