// Keep source-language records intact in offline tools. In the browser an
// explicit URL takes precedence over the last language chosen on this device.
const key='mist-harbor.language'
function preferred() {
  if(typeof window==='undefined')return 'zh'
  const requested=new URLSearchParams(location.search).get('lang')
  if(requested==='en'||requested==='zh')return requested
  try{return localStorage.getItem(key)==='zh'?'zh':'en'}catch{return 'en'}
}
export const en=preferred()==='en'
export const tr=(zh:string,english:string)=>en?english:zh
export function changeLanguage(url:URL) {
  const next=en?'zh':'en'
  try{localStorage.setItem(key,next)}catch{/* URL works without storage. */}
  url.searchParams.set('lang',next)
  location.replace(url)
}
