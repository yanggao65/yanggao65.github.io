---
layout: default
title: "Awards & Honors"
description: "Selected research awards and honors received by Yang Gao."
header:
  image: yang-gao-share.jpg
  image_alt: Yang Gao
permalink: /awards/
classes: redesign-preview
author_profile: false
sitemap: true
---

<main class="kh-awards" id="main-content" tabindex="-1">
  <header class="kh-page-header">
    <h1 class="kh-page-title">Selected Awards &amp; Honors</h1>
  </header>

  {% assign year_groups = site.data.honors | group_by: 'year' %}
  {% for group in year_groups %}
  <section class="kh-awards__group" aria-labelledby="honors-{{ group.name | slugify }}">
    <h2 class="kh-awards__year" id="honors-{{ group.name | slugify }}">{{ group.name | escape | replace: '-', '&ndash;' }}</h2>
    <ul class="kh-awards__list" role="list">
      {% for honor in group.items %}
      <li class="kh-awards__item{% if honor.featured %} kh-awards__item--featured{% endif %}"{% if honor.id %} id="{{ honor.id | escape }}"{% endif %}>
        <h3 class="kh-awards__title">
          {% if honor.url %}
          <a href="{{ honor.url | escape }}">{{ honor.title | escape }}</a>
          {% else %}
          {{ honor.title | escape }}
          {% endif %}
          {% if honor.track %}<em>{{ honor.track | escape }}</em>{% endif %}
        </h3>
        {% if honor.organization %}<p class="kh-awards__context">{{ honor.organization | escape }}</p>{% endif %}
        {% if honor.paper_id %}
          {% for topic in site.data.research %}
            {% assign associated = topic.papers | where: 'id', honor.paper_id | first %}
            {% if associated %}
              <p class="kh-awards__context"><a href="{{ '/' | relative_url }}#{{ associated.id | escape }}">{{ associated.title | escape }}</a></p>
              {% break %}
            {% endif %}
          {% endfor %}
        {% endif %}
      </li>
      {% endfor %}
    </ul>
  </section>
  {% endfor %}
</main>
