---
layout: default
title: "Academic Service"
description: "Yang Gao's editorial, professional, conference, institutional, and reviewing service."
header:
  image: yang-gao-share.jpg
  image_alt: Yang Gao
permalink: /service/
classes: redesign-preview
author_profile: false
sitemap: true
---

<main class="kh-academic kh-service" id="main-content" tabindex="-1">
  <header class="kh-page-header">
    <h1 class="kh-page-title">Academic Service</h1>
  </header>

  {% for category in site.data.service %}
  <section class="kh-academic__section" aria-labelledby="{{ category.id | escape }}">
    <header class="kh-academic__section-header">
      <h2 id="{{ category.id | escape }}">{{ category.title | escape }}</h2>
    </header>
    {% if category.organization %}<p class="kh-academic__context kh-service__organization">{{ category.organization | escape }}</p>{% endif %}
    {% for entry in category.entries %}
    <div class="kh-academic__entry">
      <div class="kh-service__row">
        <h3>{{ entry.role | escape }}{% if entry.unit %}, {{ entry.unit | escape }}{% endif %}</h3>
        {% if entry.start or entry.end %}
        <p class="kh-academic__context kh-service__period">{{ entry.start | escape }}{% if entry.start and entry.end %} &ndash; {% endif %}{{ entry.end | escape }}</p>
        {% endif %}
      </div>
      {% if entry.organization %}
      <p class="kh-academic__context">
        {% if entry.url and entry.link_label == nil %}<a href="{{ entry.url | escape }}">{{ entry.organization | escape }}</a>{% else %}{{ entry.organization | escape }}{% endif %}
      </p>
      {% endif %}
      {% if entry.url and entry.link_label %}<p class="kh-academic__context"><a href="{{ entry.url | escape }}">{{ entry.link_label | escape }}</a></p>{% endif %}
      {% if entry.special_issue %}
      <p class="kh-academic__context">Special issue:
        {% if entry.special_issue_url %}<a href="{{ entry.special_issue_url | escape }}">{{ entry.special_issue | escape }}</a>{% else %}{{ entry.special_issue | escape }}{% endif %}
      </p>
      {% endif %}
      {% if entry.description %}<p class="kh-academic__context">{{ entry.description | escape }}</p>{% endif %}
      {% if entry.activities %}
      <ul class="kh-academic__list kh-service__activities" role="list">
        {% for activity in entry.activities %}
        <li class="kh-service__row">
          <span>{{ activity.name | escape }}</span>
          {% if activity.period %}<span class="kh-academic__context kh-service__period">{{ activity.period | escape }}</span>{% endif %}
        </li>
        {% endfor %}
      </ul>
      {% endif %}
    </div>
    {% endfor %}
    {% for group in category.groups %}
    <div class="kh-academic__entry">
      <h3>{{ group.label | escape }}</h3>
      <ul class="kh-academic__list kh-service__reviews" role="list">
        {% for venue in group.titles %}
          <li>{% if group.italic %}<em>{{ venue | escape }}</em>{% else %}{{ venue | escape }}{% endif %}</li>
        {% endfor %}
      </ul>
    </div>
    {% endfor %}
  </section>
  {% endfor %}
</main>
