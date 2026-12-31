// Theme picker: cycles auto -> light -> dark and remembers the choice.
// "auto" follows the OS (prefers-color-scheme); light/dark set data-theme on
// <html> to override it. Pairs with the theme-token mixins in style.scss and
// the anti-flash inline script in _layouts/default.html.
(function () {
  var root = document.documentElement;
  var btn = document.getElementById('theme-toggle');
  var status = document.getElementById('theme-status');
  if (!btn) return;

  var ORDER = ['auto', 'light', 'dark'];
  var WORD = { auto: 'Auto', light: 'Light', dark: 'Dark' };
  // Monochrome geometric glyphs (Geometric Shapes block) that render reliably
  // as text across fonts: half / hollow / filled circle. Decorative only --
  // the accessible name uses the word via aria-label/title below.
  var GLYPH = { auto: '◐', light: '○', dark: '●' };

  function stored() {
    try {
      var t = localStorage.getItem('theme');
      return (t === 'light' || t === 'dark') ? t : 'auto';
    } catch (e) {
      return 'auto';
    }
  }

  // Kept in memory too, so the toggle still cycles when storage is blocked.
  var active = stored();

  function apply(mode) {
    active = mode;
    if (mode === 'light' || mode === 'dark') {
      root.setAttribute('data-theme', mode);
    } else {
      root.removeAttribute('data-theme');
    }
    try {
      if (mode === 'auto') {
        localStorage.removeItem('theme');
      } else {
        localStorage.setItem('theme', mode);
      }
    } catch (e) {}
    btn.textContent = GLYPH[mode] + ' ' + WORD[mode];
    btn.setAttribute('aria-label', 'Color theme: ' + WORD[mode] + ' (click to change)');
    btn.title = 'Color theme: ' + WORD[mode];
  }

  apply(active);

  btn.addEventListener('click', function () {
    var next = ORDER[(ORDER.indexOf(active) + 1) % ORDER.length];
    apply(next);
    // Only on click: apply() also runs on page load, which must stay silent.
    if (status) status.textContent = 'Theme set to ' + WORD[next];
  });
})();
