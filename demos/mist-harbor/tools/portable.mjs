import { readFile, writeFile, readdir } from 'node:fs/promises'
import { fileURLToPath } from 'node:url'
import { join } from 'node:path'

const base=fileURLToPath(new URL('../dist/',import.meta.url))
const load=(p,encoding='utf8')=>readFile(join(base,p),encoding)
const html=await load('index.html')
const script=html.match(/<script[^>]+src="([^"]+)"[^>]*><\/script>/)
const css=html.match(/<link[^>]+rel="stylesheet"[^>]+href="([^"]+)"[^>]*>/)
if (!script || !css) throw new Error('找不到打包的脚本或样式')
const blocks=[]
for(const file of await readdir(join(base,'models'))) {
  if (!file.endsWith('.glb')) continue
  blocks.push('<script type="application/octet-stream" id="asset-'+file.slice(0,-4)+'">'+await load('models/'+file,'base64')+'</script>')
}
for(const name of ['town','island']) {
  blocks.push('<script type="application/octet-stream" id="map-'+name+'">data:image/jpeg;base64,'+await load('maps/'+name+'.jpg','base64')+'</script>')
}
const code=(await load(script[1])).replace(/<\/script/gi,'<\\/script')
const style=await load(css[1])
const page=html.replace(script[0],'').replace(css[0],()=>'<style>'+style+'</style>')
  .replace('</body>',()=>blocks.join('\n')+'\n<script type="module">'+code+'</script>\n</body>')
await writeFile(join(base,'Mist-Harbor.html'),page)
const reading='Mist-Harbor.html?mode=read'
await writeFile(join(base,'Reading.html'),`<!doctype html><html lang="en"><meta charset="utf-8">
<title>Read Mist Harbor · WorldAgent</title>
<script>
  const target = new URL('${reading}', location.href)
  const lang = new URLSearchParams(location.search).get('lang')
  if (lang === 'en' || lang === 'zh') target.searchParams.set('lang', lang)
  location.replace(target.href)
</script>
<noscript><meta http-equiv="refresh" content="0;url=${reading}"></noscript>
<a href="${reading}">Read Mist Harbor</a></html>`)
const launcher=await readFile(new URL('./Mist-Harbor-CPU.cmd',import.meta.url),'utf8')
await writeFile(join(base,'Mist-Harbor-CPU.cmd'),launcher.replace(/\r?\n/g,'\r\n'))
console.log('独立放映页', (Buffer.byteLength(page)/1048576).toFixed(1),'MiB')
