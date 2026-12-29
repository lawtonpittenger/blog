---
layout: page
title: Blog
permalink: /blog/
---

{% if site.posts.size > 0 %}
<ul class="entry-list">
  {% for post in site.posts %}
  <li>
    <span class="entry-date">{{ post.date | date: "%Y-%m-%d" }}</span>
    <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
    {% for tag in post.tags %}<span class="entry-tag">{{ tag }}</span>{% endfor %}
  </li>
  {% endfor %}
</ul>
{% else %}
<p class="empty-note">No posts yet. The first one is coming soon.</p>
{% endif %}
