---
layout: page
title: Work
permalink: /work/
---

<p>Public work from my time at AWS: blog posts, workshops and talks, guides, and open-source sample code.</p>

{% assign sections = "aws-blog|AWS blogs;workshop,talk,training|Workshops, talks and training;guide|Guides;sample-code|Sample code" | split: ";" %}
{% assign all = site.work | sort: "date" | reverse %}
{% for s in sections %}
  {% assign parts = s | split: "|" %}
  {% assign types = parts[0] | split: "," %}
<h2>{{ parts[1] }}</h2>
<ul class="entry-list">
  {% for item in all %}{% if types contains item.type %}
  <li>
    <span class="entry-date">{{ item.date | date: "%Y-%m" }}</span>
    <a href="{{ item.url | relative_url }}">{{ item.title }}</a>
    <span class="entry-tag">{{ item.type }}</span>
  </li>
  {% endif %}{% endfor %}
</ul>
{% endfor %}
