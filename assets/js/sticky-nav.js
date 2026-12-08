(() => {
  const header = document.querySelector('.kh-site-nav');
  if (!header || !('ResizeObserver' in window)) return;

  new ResizeObserver(() => {
    const height = Math.ceil(header.getBoundingClientRect().height);
    document.documentElement.style.setProperty('--site-header-height', `${height}px`);
  }).observe(header);
})();
