export type Vec=[number,number,number]
export type LightKind='bulb'|'window'|'fire'|'post'|'flame'
export interface Emitter{ p:Vec;kind:LightKind;radius:number; glow:number }
export type ElementType='shell'|'wall'|'floor'|'objects'|'roof'|'high'|'glass'|'outside'|'land'|'tree'|'fan'|'door'|'prop'
export interface Part {room:string;kind:ElementType; side:number;vertices:number;indexCount:number; lights:Emitter[];anchor:Vec;slug?:string;angle?:number }
export interface EstateData {parts:Part[];trees:[number,number,number,number][]}

