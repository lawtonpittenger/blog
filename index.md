---
layout: page
permalink: /
---

<p class="prompt">whoami</p>

<h1>Lawton Pittenger</h1>
<p>Lead Network Security Go-to-Market Specialist Solutions Architect at AWS.</p>

<p>I help organizations around the world secure their networks on AWS, and I help shape the AWS services they rely on to do it. As the technical lead for network security go-to-market, I work side by side with customers, partners and the service teams behind AWS Network Firewall, Route 53 Resolver DNS Firewall, AWS WAF, AWS Shield, AWS Firewall Manager and AWS Network Security Manager. I also make sure what we learn reaches everyone else, through the demos AWS teams use worldwide, training for the field and for customers, and blog posts, workshops and re:Invent talks that help anyone build a more secure network.</p>

{% if site.posts.size > 0 %}
<p class="prompt">ls blog/ | head -5</p>

<ul class="entry-list">
  {% for post in site.posts limit: 5 %}
  <li>
    <span class="entry-date">{{ post.date | date: "%Y-%m-%d" }}</span>
    <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
  </li>
  {% endfor %}
</ul>
<p><a href="{{ '/blog/' | relative_url }}">all posts</a> · <a href="{{ '/work/' | relative_url }}">work</a> · <a href="{{ '/about/' | relative_url }}">about me</a></p>
{% else %}
<p class="prompt">ls work/ | head -5</p>

{% assign latest = site.work | sort: "date" | reverse %}
<ul class="entry-list">
  {% for item in latest limit: 5 %}
  <li>
    <span class="entry-date">{{ item.date | date: "%Y-%m" }}</span>
    <a href="{{ item.url | relative_url }}">{{ item.title }}</a>
    {% if item.type %}<span class="entry-tag">{{ item.type }}</span>{% endif %}
  </li>
  {% endfor %}
</ul>
<p><a href="{{ '/work/' | relative_url }}">all work</a> · <a href="{{ '/about/' | relative_url }}">about me</a></p>
{% endif %}

<p class="prompt">links</p>

<ul>
  <li><a href="https://www.linkedin.com/in/lawtonpittenger/">linkedin.com/in/lawtonpittenger</a></li>
  <li><a href="https://github.com/{{ site.author.github }}">github.com/{{ site.author.github }}</a></li>
</ul>
