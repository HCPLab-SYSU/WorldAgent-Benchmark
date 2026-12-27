import { en } from './locale.ts'

// Localize only at the point of display. The camera director uses the
// original shot names to associate inserts with events in the timeline.
const labels:Record<string,string>={
  北渠防洪闸:'North Flood Gate',内港泊道:'Inner Harbor Channel',内港闸前池:'Inner Harbor Forebay',防洪来水渠:'Flood Channel',
  闸室水尺:'Chamber Gauge',随水下降:'Descending in the Lock',船闸全景:'Lock Overview',
  自由观察:'Free camera',全岛巡游:'Island tour',定点观察:'Fixed view',旧盐港:'Old Salt Harbor',雾港:'Mist Harbor',归航:'Homeward',
  渔市码头:'Fish Market Pier',晾网泊位:'Net Dock',鱼市岸街:'Market Quay',渔行街:'Fishmongers’ Row',鱼市大棚:'Fish Market Hall',
  晒网场:'Net Yard',钟楼广场:'Clock Tower Square',坡地民居:'Hillside Homes',北岸船坞:'North Shore Docks',北岸船厂:'North Shore Shipyard',
  北岸盐场:'North Shore Salt Pans',旧水利设施:'Old Waterworks',西坡村:'West Slope Village',双闸工区:'Twin Locks',全岛:'Island',
  正上方俯瞰:'Overhead view',东岬礁脊:'East Cape Reef',东岬医院:'East Cape Hospital',医院病房:'Hospital Ward',东岬松林:'East Cape Pines',
  避难艇:'Evacuation Boat',医护:'Medic',技师:'Engineer',药箱:'Medicine Chest',外湾闸:'Outer Bay Gate',内港闸:'Inner Harbor Gate',共控台:'Pump Console',
  医院药柜:'Hospital Medicine Cabinet',乘客:'Passenger',水手:'Deckhand',船长:'Skipper',调度:'Dispatcher',值守:'Guard',
  内港跳板:'Inner Harbor Gangway',船尾长椅:'Stern Bench',
  引航灯:'Beacon',避难乘客:'Evacuees',封航钟:'Harbor Closure Bell',后甲板:'Aft Deck',内侧泊道:'Inner Berth Channel',
  闸室水道:'Lock Channel',越线:'Crossing',外湾航道:'Outer Bay Channel',合拢:'Closing',双泵房:'Twin Pump House',
  沿岸高栈道:'High Coastal Walk',灯塔坡:'Lighthouse Hill',浮码头栈桥:'Pontoon Walkway',医院药房:'Hospital Pharmacy',
  栈道入口:'Boardwalk Entrance',高栈道:'High Boardwalk',岛上小径:'Island Trail',父女会合:'Father and Daughter Reunited',药箱上岸:'Medicine Ashore',
  废弃海标礁:'Old Beacon Reef',外湾北汊:'North Arm of Outer Bay',外湾支航段:'Outer Bay Branch',外湾转向水面:'Outer Bay Turning Basin',
  守灯人旧屋:'Old Keeper’s Cottage',外海礁脊:'Offshore Reef',闸室:'Lock Chamber',近岸浮标水域:'Inshore Buoys',
  崖侧栈道:'Cliffside Walk',灯塔坡段:'Lighthouse Hill',崖缘灌木:'Clifftop Scrub',沿岸栈道中段:'Coastal Walk Midpoint',
  高栈道入口:'High Boardwalk Entrance',海风松坡:'Windward Pines',港务电台:'Harbor Radio',崖下密林:'Woods Below the Cliff',
  电台前坪:'Radio Station Yard',旧救生仓:'Old Rescue Store',外湾闸内口:'Outer Bay Gate Approach',东泵房:'East Pump House',
  分水长堤:'Dividing Dyke',外湾闸北墙:'Outer Bay Gate North Wall',内港闸来水渠:'Inner Harbor Gate Inlet',医院进港水面:'Hospital Approach',
  医院等候区:'Hospital Waiting Area',医院浮码头:'Hospital Pontoon',内侧转泊水域:'Inner Turning Basin',引航灯下:'Beacon Foot',
  闸室南墙:'South Lock Wall',北侧分水墙:'North Divider',北缘暗礁:'North Rim Shoal',北侧封水墙:'North Barrier',
  医院引桥:'Hospital Approach Bridge',北端断堤:'Broken North Dyke',北海暗礁:'Northern Shoals',外湾:'Outer Bay',东海礁滩:'Eastern Reef Flats',
  外湾浅礁:'Outer Bay Shoals',双泵共控室:'Pump Control Room',外湾避风汊:'Sheltered Inlet',医院近岸航道:'Hospital Channel',
  候船棚:'Waiting Shelter',棚后院:'Shelter Yard',岸侧避风亭:'Shore Shelter',西南断崖:'Southwest Cliff',南侧乱石崖:'South Crags',
  栈道回旋坪:'Boardwalk Landing',棚后补给坪:'Supply Yard',泥沙浅滩:'Mudflats',来水观察台:'Tide Lookout',潮尺检修台:'Tide Gauge Platform',
  来潮蓄水弯:'Tidal Inlet',上游回水湾:'Upstream Backwater',来潮浅礁:'Inlet Shoals',西防波堤:'West Breakwater',内港闸内侧泊道:'Inner Harbor Gate Berth Channel',
  西泵房:'West Pump House',西北礁壁:'Northwest Rock Face',南侧湿崖:'South Sea Cliff',内港码头:'Inner Harbor Pier',
  灯塔南崖:'South Lighthouse Cliff',医院药柜区:'Hospital Medicine Cabinet',药房门厅:'Pharmacy Lobby',药房备用间:'Pharmacy Storeroom',
}
export function place(name:string):string {
  if(!en || !name)return name
  return name.split(' · ').map(part=>Object.hasOwn(labels,part)?labels[part]:part).join(' · ')
}
