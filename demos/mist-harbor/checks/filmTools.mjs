/** Follow the same visible controls a first-time viewer can use. */
export async function clickFilmTool(page,id){
  const direct=page.locator('#'+id)
  if(await direct.isVisible())return direct.click()
  const choose=name=>page.locator('#popover [data-tool="'+name+'"]').click()
  if(id==='events'){
    await page.locator('#chapterMenu').click()
  }else{
    await page.locator('#more').click()
    if(id.startsWith('mode-')){
      await choose('points')
      return page.locator('#popover [data-camera="'+id.slice(5)+'"]').click()
    }
    if(['reset','reverse','prev','next','speed'].includes(id))await choose('playbackTools')
  }
  await choose(id)
}
