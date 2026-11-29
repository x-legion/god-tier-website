(() => {
  'use strict';

  const root = document.documentElement;
  const themeButton = document.querySelector('[data-theme-toggle]');

  if (themeButton) {
    const label = themeButton.querySelector('[data-theme-label]');
    const apply = (theme) => {
      root.dataset.theme = theme;
      themeButton.setAttribute('aria-pressed', String(theme === 'dark'));
      if (label) label.textContent = theme === 'dark' ? 'Light' : 'Dark';
      themeButton.setAttribute('aria-label', theme === 'dark' ? 'Switch to light theme' : 'Switch to dark theme');
    };
    apply(root.dataset.theme === 'dark' ? 'dark' : 'light');
    themeButton.addEventListener('click', () => {
      const next = root.dataset.theme === 'dark' ? 'light' : 'dark';
      apply(next);
      try { localStorage.setItem('gtw-theme', next); } catch (_) { /* storage optional */ }
    });
  }

  const copyText = async (text) => {
    if (navigator.clipboard && window.isSecureContext) {
      try {
        await navigator.clipboard.writeText(text);
        return;
      } catch (_) { /* fall through to the selection fallback */ }
    }
    const area = document.createElement('textarea');
    area.value = text;
    area.setAttribute('readonly', '');
    area.style.position = 'fixed';
    area.style.opacity = '0';
    document.body.appendChild(area);
    area.select();
    const ok = document.execCommand('copy');
    area.remove();
    if (!ok) throw new Error('copy failed');
  };

  document.querySelectorAll('[data-copy-target]').forEach((button) => {
    const target = document.getElementById(button.dataset.copyTarget);
    const text = target ? target.textContent.trim() : '';
    const label = button.querySelector('[data-copy-label]');
    const status = button.querySelector('[data-copy-status]');
    let timer;
    button.addEventListener('click', async () => {
      try {
        await copyText(text);
        if (label) label.textContent = 'Copied';
        if (status) status.textContent = 'Command copied to clipboard.';
      } catch (_) {
        if (label) label.textContent = 'Copy failed';
        if (status) status.textContent = 'Copy failed. Command selected; press Ctrl+C or ⌘C.';
        if (target) {
          const range = document.createRange();
          range.selectNodeContents(target);
          const selection = window.getSelection();
          selection.removeAllRanges();
          selection.addRange(range);
        }
      }
      clearTimeout(timer);
      timer = setTimeout(() => { if (label) label.textContent = 'Copy'; }, 1800);
    });
  });

  const revealItems = Array.from(document.querySelectorAll('[data-reveal]'));
  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (revealItems.length) root.classList.add('enhanced');
  if (reduced || !('IntersectionObserver' in window)) {
    revealItems.forEach((item) => item.classList.add('is-visible'));
  } else {
    const observer = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        entry.target.classList.add('is-visible');
        observer.unobserve(entry.target);
      });
    }, { threshold: 0.1, rootMargin: '0px 0px -40px 0px' });
    revealItems.forEach((item) => observer.observe(item));
  }

  const search = document.querySelector('[data-example-search]');
  if (search) {
    const items = Array.from(document.querySelectorAll('[data-search-item]'));
    const empty = document.querySelector('[data-empty-state]');
    document.querySelectorAll('[data-clear-search]').forEach((button) => {
      button.addEventListener('click', () => { search.value = ''; filter(); search.focus(); });
    });
    const filter = () => {
      const query = search.value.trim().toLowerCase();
      let shown = 0;
      items.forEach((item) => {
        const haystack = item.dataset.searchItem.toLowerCase();
        const match = !query || haystack.includes(query);
        item.hidden = !match;
        if (match) shown += 1;
      });
      if (empty) empty.hidden = shown !== 0;
    };
    search.addEventListener('input', filter);
    if (clear) clear.addEventListener('click', () => { search.value = ''; filter(); search.focus(); });
    filter();
  }
})();
