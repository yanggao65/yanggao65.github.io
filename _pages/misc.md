---
layout: default
title: "Ice Cream"
description: "A photo gallery of Ice Cream, Yang Gao's cat."
header:
  image: misc/thumbnails/cat1.jpg
  image_alt: Ice Cream in a quiet moment
permalink: /misc/
classes: redesign-preview
author_profile: false
sitemap: true
---

<main class="kh-misc" id="main-content" tabindex="-1">
  <header class="kh-page-header">
    <h1 class="kh-page-title">Ice Cream (雪糕)</h1>
  </header>

  <section class="kh-misc__gallery" aria-label="Ice Cream photo gallery" data-photo-gallery>
    {% for photo in site.data.gallery %}
    <figure class="kh-misc__photo"{% if photo.position %} style="--photo-position: {{ photo.position | escape }}"{% endif %}>
      <a href="{{ photo.src | relative_url }}" data-gallery-photo>
        <img src="{{ photo.thumbnail | default: photo.src | relative_url }}" width="{{ photo.width }}" height="{{ photo.height }}" alt="{{ photo.alt | escape }}" decoding="async"{% unless forloop.first %} loading="lazy"{% endunless %}>
      </a>
      {% if photo.caption %}<figcaption>{{ photo.caption | escape }}</figcaption>{% endif %}
    </figure>
    {% endfor %}
  </section>

  <dialog class="kh-lightbox" aria-label="Ice Cream photo viewer">
    <div class="kh-lightbox__toolbar">
      <button type="button" aria-label="Previous photo" title="Previous photo" data-previous><i class="fas fa-chevron-left" aria-hidden="true"></i></button>
      <span class="kh-lightbox__count" role="status" data-photo-count></span>
      <button type="button" aria-label="Next photo" title="Next photo" data-next><i class="fas fa-chevron-right" aria-hidden="true"></i></button>
      <button type="button" aria-label="Close viewer" title="Close viewer" data-close autofocus><i class="fas fa-times" aria-hidden="true"></i></button>
    </div>
    <figure class="kh-lightbox__photo">
      <figcaption hidden></figcaption>
    </figure>
  </dialog>
</main>

<script src="{{ '/assets/js/photo-gallery.js' | relative_url }}" defer></script>
