import { en } from './locale.ts'

// Stable keys keep the crew, their belongings and animation rigs in sync.
export const castZh={
  dispatcher:'陶青',engineer:'顾衡',boatswain:'方桐',skipper:'贺沧',
  medic:'许砚秋',father:'沈柏川',child:'沈小满',inlet_guard:'段守仁',
} as const
export const cast=en?{
  dispatcher:'Tao Qing',engineer:'Gu Heng',boatswain:'Fang Tong',skipper:'He Cang',
  medic:'Xu Yanqiu',father:'Shen Baichuan',child:'Shen Xiaoman',inlet_guard:'Duan Shouren',
} as const:castZh
export const guest=en?'Wen Xia':'闻夏'

// Ordered by the 31 shift records in life/townsfolk.ts. Names follow a
// resident through changes of location, profession, camera and story time.
export const neighbours=en?[
  'Hu Rong','Ding Man','Ye Geng','Jin Haisheng',
  'Ruan Lu','Song Zhiyuan','Ji Siqi','Lan Ying',
  'Feng Rui','Tan Jiu','Liao An','Lu Yan','Chen Jianshan',
  'Bao Zhi','Ying Shuping',
  'Zhuo Xin','Liu Yin','Tong Guang',
  'Meng Huaipu','Tang Yu','Huang Wenzhao','Han Qian',
  'Chang Song','Bai Yi','Liao Weixin','Gu Yunkai',
  'Zhou Congjian','Lin Xiaohe','Wen Ji','Wu Qin','He Changsheng',
] as const:[
  '胡荣','丁蔓','叶庚','金海生',
  '阮禄','宋知远','季思齐','蓝瑛',
  '冯芮','谭九','廖安','卢岩','陈见山',
  '包芷','应叔平',
  '卓信','柳荫','童光',
  '孟怀朴','唐榆','黄文照','韩茜',
  '常松','白奕','廖维新','顾云开',
  '周从简','林晓荷','温吉','吴芹','贺长生',
] as const
