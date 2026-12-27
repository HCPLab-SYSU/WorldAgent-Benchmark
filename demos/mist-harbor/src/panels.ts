// The reader, event ledger and current state share a chapter but have
// independent scroll positions. Opening the ledger never moves the prose.
export function bindPanels(remember:()=>void,restore:()=>void){
  const root=document.getElementById('novel')!
  const tabs=Array.from(root.querySelectorAll<HTMLButtonElement>('[role=tab]'))
  const panel=(tab:HTMLButtonElement)=>document.getElementById(tab.getAttribute('aria-controls')!)!
  function select(index:number,focus=false){
    remember()
    for(const [i,tab] of tabs.entries()){
      tab.tabIndex=i===index?0:-1
      tab.setAttribute('aria-selected',String(i===index))
      panel(tab).hidden=i!==index
    }
    restore()
    if(focus)tabs[index].focus()
    if(tabs[index].id==='tabLog')revealEvent()
  }
  for(const [i,tab] of tabs.entries()){
    tab.onclick=()=>select(i)
    tab.onkeydown=e=>{
      const to:Record<string,number>={
        ArrowLeft:(i+tabs.length-1)%tabs.length, ArrowRight:(i+1)%tabs.length,
        Home:0,End:tabs.length-1,
      }
      if(!Object.hasOwn(to,e.key))return
      e.preventDefault()
      e.stopPropagation()
      select(to[e.key],true)
    }
  }
  return {reading:()=>!panel(tabs[0]).hidden,story:()=>select(0),reveal:revealEvent}
}

export function revealEvent(){
  const list=document.getElementById('event-list')!
  if(list.hidden||!list.clientHeight)return
  const current=list.querySelector<HTMLButtonElement>('[aria-current=true]')
  if(!current)return
  const rect=current.getBoundingClientRect(), viewport=list.getBoundingClientRect()
  if(rect.top<viewport.top||rect.bottom>viewport.bottom)
    list.scrollTop+=rect.top-viewport.top-(viewport.height-rect.height)/2
}
