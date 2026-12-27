import type {Place} from '../commons/places'
export interface Opening {x:number;size:number;top:number;kind:'window'|'door'|'stained'}
type Side=0|1|2|3
export const wallColors:Record<Place,[number,number,number]>={
  hall:[0x40616a,0x59352d,7],study:[0x476558,0x522e29,4],butler:[0x647078,0x4f3631,6],
  kitchen:[0xd9ac7c,0x643926,6],dining:[0x9f3738,0x562a26,5],corridor:[0x477279,0x532a22,4],
  writer:[0x344566,0x543126,7],doctor:[0x91afa3,0x553a2f,4],merchant:[0xa05944,0x572a28,5],
  maid:[0xe9c293,0x765140,6],vestibule:[0x657a77,0x4f3132,4],west:[0x7c6247,0x522f22,6],
  east:[0x5c7973,0x56352a,4],rear:[0xd1a780,0x593526,6],generator:[0x817564,0x474446,13],
  shed:[0x855632,0x46271f,10],courtyard:[0,0,0],gate:[0,0,0],glass:[0x5c7669,0x334340,4]
}
const door=(x=0,size=1.94,top=2.8):Opening=>({x,size,top,kind:'door'})
const win=(x=0,size=1.92,top=3.37):Opening=>({x,size,top,kind:'window'})
const rose=(x=0,size=1.92,top=3.4):Opening=>({x,size,top,kind:'stained'})
const two=[win(-2.9),win(2.9)],straight=[door()]
// 洞口沿世界坐标正方向量取。共墙两面共用相同的净宽与门楣高度。
export const hallRoof = 7.03
const hallSide = (x:number)=>door(x,2.14,3.05)
export const holes:Partial<Record<Place,Partial<Record<Side,Opening[]>>>>={
 hall:{0:[rose(-3.55,2.18,5.35),door(0,2.4,3.2),rose(3.55,2.18,5.35)],1:[door(0,2.14,3.05)],2:[door(0,2.62,3.17)],3:[door(0,2.14,3.05)]},
 study:{0:two,1:[door(2)],2:[door(1.5)],3:[win()]},
 butler:{0:[door(1.5)],1:[door(-1.5)],2:[win(-2.9),door(),win(2.9)],3:[win()]},
 west:{0:[rose(0,1.68)],1:[hallSide(-2)],2:[win(0,1.5)],3:[door(-2),door(2.5)]},
 kitchen:{0:two,1:[door(2)],2:[door(-3.2)],3:[door(2)]},
 dining:{0:[door(-3.2)],1:[door(2)],2:[door(-3.2)],3:[door(2)]},
 corridor:{0:[door(-3.2)],1:[door()],2:[door(-3.2)],3:[door()]},
 doctor:{0:[door(-3.2)],1:[rose(-1.27)],2:[door(-3.2)],3:[door()]},
 maid:{0:[door(-3.2)],1:[rose(-1.27)],2:[door(-3.2)],3:[door()]},
 writer:{0:[door(-3.2)],1:straight,2:two,3:straight},
 merchant:{0:[door(-3.5)],2:two,3:straight,1:[win()]},
 east:{0:[win(0,1.55)],1:[0,8,12,17.5,24.5,32].map(x=>door(x-15)),2:[win(0,1.6)],3:[hallSide(-15),door(-7),door(2.5),door(17),win(-3),win(7),win(12)]},
 rear:{0:[win(0,1.54)],1:[-3,3,9,15,21,25].map(x=>win(x-11)),2:straight,3:[door(-11),door(-3),door(1)]},
 vestibule:{0:[door(0,2.62,3.17)],1:straight,2:[win(-3.8),door(0,2.64,3.2),win(3.8)],3:[rose(0)]},
 glass:{0:straight,1:[win(-1.57,2.28),win(1.57,2.28)],2:straight,3:[win(-1.57,2.28),win(1.57,2.28)]},
 generator:{0:straight,2:two,3:[win()]},shed:{0:[win(-1.7,1.35,2.6)],1:[door(0,1.9,2.45)]}
}

