(() => {
  const gallery = document.querySelector('[data-photo-gallery]');
  const dialog = document.querySelector('.kh-lightbox');
  if (!gallery || typeof dialog?.showModal !== 'function') return;

  const photos = Array.from(gallery.querySelectorAll('[data-gallery-photo]'));
  if (!photos.length) return;

  const previous = dialog.querySelector('[data-previous]');
  const next = dialog.querySelector('[data-next]');
  const close = dialog.querySelector('[data-close]');
  const count = dialog.querySelector('[data-photo-count]');
  const caption = dialog.querySelector('figcaption');
  const image = document.createElement('img');
  caption.before(image);
  let index = 0;
  let opener = null;

  function showPhoto(newIndex) {
    index = (newIndex + photos.length) % photos.length;
    const photo = photos[index];
    image.alt = photo.querySelector('img').alt;
    image.src = photo.href;
    caption.textContent = photo.parentElement.querySelector('figcaption')?.textContent ?? '';
    caption.hidden = !caption.textContent;
    count.textContent = `${index + 1} / ${photos.length}`;
  }

  photos.forEach((photo, photoIndex) => {
    photo.addEventListener('click', (event) => {
      if (event.defaultPrevented || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      opener = photo;
      showPhoto(photoIndex);
      dialog.showModal();
    });
  });

  previous.disabled = next.disabled = photos.length < 2;
  previous.addEventListener('click', () => showPhoto(index - 1));
  next.addEventListener('click', () => showPhoto(index + 1));
  close.addEventListener('click', () => dialog.close());
  dialog.addEventListener('click', (event) => {
    if (event.target === dialog) dialog.close();
  });
  dialog.addEventListener('keydown', (event) => {
    if (photos.length < 2 || (event.key !== 'ArrowLeft' && event.key !== 'ArrowRight')) return;
    event.preventDefault();
    showPhoto(index + (event.key === 'ArrowLeft' ? -1 : 1));
  });
  dialog.addEventListener('close', () => opener?.focus());
})();
