import { icon } from './icons.ts'
import { tr } from './locale.ts'

/** Keep the same film command, playback time and reader settings as the 3 key. */
export function bindWalkControls(){
  const bar = document.querySelector<HTMLElement>('.walk-actions')!
  const film = document.createElement('button')
  film.type = 'button'
  film.id = 'walkFilm'
  const label = tr('返回电影', 'Back to film')
  film.title = label + ' (3)'
  film.ariaKeyShortcuts = '3'
  film.innerHTML = icon('left')
  film.append(label)
  film.onclick = () => document.getElementById('mode')?.click()
  bar.prepend(film, document.getElementById('walkResume')!)

  const menu = document.createElement('span')
  menu.textContent = tr('菜单', 'Menu')
  document.getElementById('walkOptions')!.append(menu)
}
