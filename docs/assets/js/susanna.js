const button = document.querySelector('.susanna button');
const panel = document.getElementById('susanna-panel');
function toggle(open) { panel.hidden = !open; button.setAttribute('aria-expanded', String(open)); }
button.addEventListener('click', () => toggle(panel.hidden));
document.querySelectorAll('[data-open-susanna]').forEach(trigger => trigger.addEventListener('click', () => { toggle(true); button.focus(); }));
document.addEventListener('keydown', event => { if (event.key === 'Escape' && !panel.hidden) { toggle(false); button.focus(); } });
document.addEventListener('click', event => { if (!panel.hidden && !event.target.closest('.susanna, [data-open-susanna]')) toggle(false); });
