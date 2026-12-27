// English ships in the HTML so the first paint and the interactive UI agree.
// Translate text nodes individually to retain inline icons and key hints.
const chinese:Record<string,string>={
  'Mist Harbor':'雾港',
  'Mist Harbor 3D replay. Drag to orbit, right-drag to pan, scroll to zoom.':'雾港三维回放，左键环绕，右键平移，滚轮缩放',
  'Tidewatch Strait':'望潮海峡',
  'Old Salt Harbor':'旧盐港',
  'Cast':'人物志',
  'When the harbor bell rang, Shen Xiaoman still clung to her father’s sleeve.':'封航钟响时，沈小满还攥着父亲的袖口。',
  'Fog rolled in from the Outer Bay. The last boat waited for the tide to fall.':'雾从外湾涌来，最后一艘船在等潮水落下。',
  'Read':'阅读故事',
  'Watch in 3D':'进入 3D 放映',
  'Reload':'重新加载',
  'Four chapters':'全四章',
  'Harbor chronicles':'海港纪事',
  'Camera mode':'相机模式',
  'Playback tools':'放映工具',
  'Copy link to this moment':'复制此刻链接',
  'Load replay':'载入轨迹',
  'Harbor map':'港区地图',
  'Hide story':'收起小说',
  'Graphics':'画质与性能',
  'Controls':'操作说明',
  'Full screen':'全屏',
  'More tools':'更多工具',
  'Views':'观察机位',
  'All views':'全部观察点',
  'Jump to chapter':'跳转章节',
  'World time':'世界时间',
  'Restart':'回到开头',
  'Previous event':'上一事件',
  'Play':'播放',
  'Next event':'下一事件',
  'Reverse':'倒放',
  'Event list':'事件列表',
  'Sound':'声音',
  'Volume':'音量',
  'Playback speed':'播放速度',
  'Close sidebar':'关闭侧栏',
  'Mist Harbor story':'雾港故事',
  'Chapter list':'章节目录',
  'Contents':'目录',
  'Reading settings':'阅读设置',
  'Previous':'上一章',
  'Chapters':'章节',
  'Next':'下一章',
  'Current state':'查看当前状态',
  'Select entity':'选择实体',
  'Reading panels':'阅读内容',
  'Story':'正文',
  'Events':'事件',
  'State':'状态',
  'Choose a destination':'选择落脚点',
  'Path blocked':'前方受阻',
  'Island map':'雾港海图',
  'Explore menu':'游玩菜单',
  'Drag to walk':'拖动控制旅人',
  'Close book':'合上书页',
  'Book navigation':'阅读导航',
  'Close explore menu':'关闭游玩菜单',
  'Explore Mist Harbor':'雾港漫游',
  'Space':'空格',
  'Read story':'阅读小说',
  'Back to film':'返回电影',
  'WASD walk · Shift run · Drag to look':'WASD 行走　Shift 跑步　拖动环视',
  'Tap location to travel · T greet · H hide UI':'点击地名换地点　T 招呼　H 隐藏界面',
  'Left to walk · Right to look · Pinch to zoom':'左手移动，右手环视，双指缩放',
  'Tap the place name to travel':'轻点地名切换落脚点',
  'Resume exploring':'继续漫游',
  'Close':'关闭',
  'THE LAST BOAT':'MIST HARBOR',
}

export function showChineseUi(){
  document.title='雾港 · WorldAgent'
  const nodes=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT)
  for(let node=nodes.nextNode();node;node=nodes.nextNode()){
    if(node.parentElement?.tagName==='SCRIPT')continue
    const value=node.nodeValue??''
    const key=value.trim()
    if(Object.hasOwn(chinese,key))node.nodeValue=value.replace(key,chinese[key])
  }
  for(const el of document.querySelectorAll('[aria-label],[title],[data-label]')){
    for(const attr of ['aria-label','title','data-label']){
      const value=el.getAttribute(attr)
      if(!value)continue
      const key=value.replace(/ \([^)]+\)$/,'')
      if(Object.hasOwn(chinese,key))el.setAttribute(attr,value.replace(key,chinese[key]).replace('(Space)','(空格)'))
    }
  }
}
