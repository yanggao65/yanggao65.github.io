---
layout: default
title: "Doctoral Advising"
description: "Yang Gao's doctoral advising, student placements and research, and dissertation committee service."
header:
  image: yang-gao-share.jpg
  image_alt: Yang Gao
permalink: /students/
classes: redesign-preview
author_profile: false
sitemap: true
---

<main class="kh-academic" id="main-content" tabindex="-1">
  <header class="kh-page-header">
    <h1 class="kh-page-title">Doctoral Advising</h1>
  </header>

  {% for group in site.data.students %}
  <section class="kh-academic__section" aria-labelledby="{{ group.id | escape }}">
    <header class="kh-academic__section-header">
      <h2 id="{{ group.id | escape }}">{{ group.title | escape }}</h2>
    </header>
    {% for student in group.students %}
    <article class="kh-academic__entry kh-student" aria-labelledby="{{ student.id | escape }}">
      <h3 id="{{ student.id | escape }}">{% if student.website %}<a href="{{ student.website | escape }}">{{ student.name | escape }}</a>{% else %}{{ student.name | escape }}{% endif %}</h3>
      <p class="kh-academic__context">{{ student.degree | escape }}{% if student.graduation_year %}, {{ student.institution | escape }}, {{ student.graduation_year }}{% endif %}</p>
      {% unless student.graduation_year %}
      <p class="kh-academic__context">{% if student.school %}{{ student.school | escape }}, {% endif %}{{ student.institution | escape }}</p>
      {% endunless %}
      {% if student.advisor %}<p class="kh-academic__context">Advisor: {{ student.advisor | escape }}</p>{% endif %}
      {% if student.co_advisor %}<p class="kh-academic__context">Co-advised with {{ student.co_advisor | escape }}</p>{% endif %}
      {% if student.placement %}
        {% capture placement %}{{ student.placement.role }}, {{ student.placement.institution }}{% endcapture %}
        {% assign placement_id = student.id | append: '-placement' %}
        {% include academic-note.html id=placement_id label='Placement' text=placement %}
      {% endif %}
      {% for appointment in student.previous_appointments %}
        <p class="kh-academic__context kh-student__appointment">Previously: {{ appointment.role | escape }}, {% if appointment.school %}{{ appointment.school | escape }}, {% endif %}{{ appointment.institution | escape }}.</p>
      {% endfor %}
      {% if student.honor_ids %}
        {% assign student_honors = '' | split: ',' %}
        {% for honor_id in student.honor_ids %}
          {% assign matched_honors = site.data.honors | where: 'id', honor_id %}
          {% assign student_honors = student_honors | concat: matched_honors %}
        {% endfor %}
        {% if student_honors.size > 0 %}
          {% assign student_award_id = student.id | append: '-awards' %}
          {% include academic-note.html id=student_award_id label='Research awards' honors=student_honors %}
        {% endif %}
      {% endif %}
      {% if student.research %}
      <h4>Selected Joint Research</h4>
      <ul class="kh-academic__list kh-student__research" role="list">
        {% for work in student.research %}
        <li>
          {% if work.paper_id %}
            {% include academic-paper-link.html paper_id=work.paper_id citation=true %}
          {% elsif work.url %}
            <a href="{{ work.url | escape }}">{{ work.title | escape }}</a>
          {% else %}
            {{ work.title | escape }}
          {% endif %}
        </li>
        {% endfor %}
      </ul>
      {% endif %}
    </article>
    {% endfor %}
  </section>
  {% endfor %}
</main>
