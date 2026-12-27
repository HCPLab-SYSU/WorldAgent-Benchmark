(() => {
  const section = document.getElementById('witnesses');
  if (!section) return;
  const stage = section.querySelector('.wc-stage');
  const portraits = [...section.querySelectorAll('.wc-players img')];
  const tabs = [...section.querySelectorAll('.wc-tab')];
  const rose = section.querySelector('.wc-rose');
  const size = tabs.length;
  let selected = 0, rotation = 0, x;
  const offset = delta => (delta + 2 + size) % size - 2;

  function choose(index, focus = false) {
    const next = (index + size) % size;
    rotation += offset(next - selected) * 22.5;
    selected = next;
    rose.style.rotate = rotation + 'deg';
    tabs.forEach((button, n) => {
      const active = n === selected;
      button.setAttribute('aria-selected', String(active));
      button.tabIndex = active ? 0 : -1;
      document.getElementById(button.getAttribute('aria-controls')).hidden = !active;
      portraits[n].dataset.place = offset(n - selected);
    });
    if (focus) tabs[selected].focus({preventScroll:true});
  }
  tabs.forEach((tab, i) => {
    tab.addEventListener('click', () => choose(i));
    tab.addEventListener('keydown', e => {
      const destination = {ArrowRight:i+1, ArrowLeft:i-1, Home:0, End:size-1}[e.key];
      if (destination === undefined) return;
      e.preventDefault();
      choose(destination, true);
    });
  });
  section.querySelector('.wc-next').addEventListener('click', () => choose(selected + 1));
  section.querySelector('.wc-prev').addEventListener('click', () => choose(selected - 1));
  stage.addEventListener('pointerdown', e => {
    if (!e.isPrimary || e.button !== 0) return;
    x = e.clientX;
    stage.setPointerCapture(e.pointerId);
  });
  stage.addEventListener('pointerup', e => {
    if (x == null || !e.isPrimary) return;
    const dx = e.clientX - x;
    const frame = stage.getBoundingClientRect();
    const position = (x - frame.left) / frame.width;
    if (Math.abs(dx) > 32) choose(selected - Math.sign(dx));
    else if (Math.abs(dx) < 8) choose(selected + (position < .35 ? -1 : 1));
    x = null;
  });
  stage.addEventListener('pointercancel', () => { x = null; });
})();
