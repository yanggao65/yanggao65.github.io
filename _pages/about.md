---
permalink: /
layout: default
title: "Yang Gao - Assistant Professor, Gies College of Business"
description: "Yang Gao is an Assistant Professor of Business Administration at the Gies College of Business, University of Illinois Urbana-Champaign. His research focuses on artificial intelligence, misinformation, and digital customer voice."
header:
  image: yang-gao-share.jpg
  image_alt: Yang Gao
classes: redesign-preview
author_profile: false
sitemap: true
redirect_from:
  - /about/
  - /about.html
---

{% assign profile = site.data.profile %}
{% assign topics = site.data.research %}
<main class="kh-preview" id="main-content" tabindex="-1">
  <header class="kh-preview__hero">
    <div class="kh-preview__bio">
      <div class="kh-preview__identity">
        <h1>{{ profile.name | escape }}</h1>
        <p class="kh-preview__role">{{ profile.role | escape }}</p>
        <p class="kh-preview__affiliation"><a href="{{ profile.faculty_url | escape }}">{{ profile.affiliation | escape }}</a></p>
      </div>
      <div class="kh-preview__bio-body">
        <p class="kh-preview__intro">{{ profile.intro | escape }}</p>
        {{ profile.background | markdownify | replace_first: '<p>', '<p class="kh-preview__background">' }}
        <div class="kh-preview__contact">
          <a href="mailto:{{ profile.email | escape }}">Email</a>
          <a href="{{ profile.scholar_url | escape }}">Google Scholar</a>
        </div>
      </div>
    </div>
    <figure class="kh-preview__portrait">
      <img src="{{ '/images/yang-gao-portrait.webp' | relative_url }}" width="480" height="475" fetchpriority="high" alt="{{ profile.name | escape }}">
    </figure>
  </header>

  <section class="kh-preview__research" aria-labelledby="preview-research">
    <header class="kh-preview__research-header">
      <h2 id="preview-research" class="kh-preview__section-title">Research</h2>
      <nav class="kh-preview__topic-links" aria-label="Research topics">
        {% for topic in topics %}<a href="#{{ topic.id | escape }}">{{ topic.title | escape }}</a>{% endfor %}
      </nav>
    </header>




    {% for topic in topics %}
    <section class="kh-preview__topic" aria-labelledby="{{ topic.id | escape }}">
      <header class="kh-preview__topic-header">
        <h3 id="{{ topic.id | escape }}">{{ topic.title | escape }}</h3>
        <p>{{ topic.description | escape }}</p>
      </header>
      {% for paper in topic.papers %}
        {% include academic-paper.html paper=paper %}
      {% endfor %}
    </section>
    {% endfor %}
  </section>
</main>
