import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'

// The visible page can paint while the 3D bundle is still downloading.
const html=await readFile(new URL('../index.html',import.meta.url),'utf8')
assert.match(html,/<html lang="en">/)
assert.match(html,/<title>Mist Harbor · WorldAgent<\/title>/)
assert.match(html,/id="loadingText">Mist Harbor</)
assert.doesNotMatch(html,/\p{Script=Han}/u)

// Exercise the browser branch without starting WebGL or writing user preferences.
globalThis.window={}
let cases=0
for(const mode of ['', 'read', 'walk', 'cinematic', 'free', 'follow', 'event', 'orbit']){
  for(const [requested,saved,expected] of [
    ['',null,true],['','zh',false],['','blocked',true],
    ['zh','en',false],['en','zh',true],['zh','blocked',false],['unknown',null,true],
  ]){
    const params=new URLSearchParams()
    if(mode) params.set('mode',mode)
    if(requested) params.set('lang',requested)
    globalThis.location={search:params.toString()}
    globalThis.localStorage={getItem(){
      if(saved==='blocked')throw new Error('Storage disabled')
      return saved
    }}
    const {en}=await import('../src/locale.ts?test='+cases++)
    assert.equal(en,expected,JSON.stringify({mode,requested,saved}))
  }
}
console.log('English first paint and '+cases+' language checks passed.')
