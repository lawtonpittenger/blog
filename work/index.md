---
layout: page
title: Work
permalink: /work/
---

<p>Talks, workshops, published training content, and open-source work.</p>

{% assign items = site.work | sort: "date" | reverse %}
{% if items.size > 0 %}
<ul class="entry-list">
  {% for item in items %}
  <li>
    <span class="entry-date">{{ item.date | date: "%Y-%m" }}</span>
    <a href="{{ item.url | relative_url }}">{{ item.title }}</a>
    {% if item.type %}<span class="entry-tag">{{ item.type }}</span>{% endif %}
  </li>
  {% endfor %}
</ul>
{% else %}
<p class="empty-note">Coming soon — re:Invent sessions, AWS Summit talks, workshops, and aws-samples repos.</p>
{% endif %}
