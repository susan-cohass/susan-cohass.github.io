document.querySelectorAll('[data-tabs]').forEach(group => {
  const tabs = [...group.querySelectorAll('[role="tab"]')];
  function select(tab, focus = false) {
    tabs.forEach(item => {
      const active = item === tab;
      item.setAttribute('aria-selected', String(active));
      item.tabIndex = active ? 0 : -1;
      document.getElementById(item.getAttribute('aria-controls')).hidden = !active;
    });
    if (focus) tab.focus();
  }
  function fromHash() { select(tabs.find(tab => tab.hash === location.hash) || tabs[0]); }
  group.classList.add('enhanced');
  tabs.forEach((tab, index) => {
    tab.addEventListener('click', event => { event.preventDefault(); history.replaceState(null, '', tab.hash); select(tab); });
    tab.addEventListener('keydown', event => {
      let next = index;
      if (event.key === 'ArrowRight') next = (index + 1) % tabs.length;
      else if (event.key === 'ArrowLeft') next = (index + tabs.length - 1) % tabs.length;
      else if (event.key === 'Home') next = 0;
      else if (event.key === 'End') next = tabs.length - 1;
      else return;
      event.preventDefault(); history.replaceState(null, '', tabs[next].hash); select(tabs[next], true);
    });
  });
  window.addEventListener('hashchange', fromHash); fromHash();
});
