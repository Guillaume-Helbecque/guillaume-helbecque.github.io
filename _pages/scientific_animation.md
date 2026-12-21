---
layout: page
permalink: /scientific-animation/
title: Scientific animation
description: My contributions to the research community, including event organization and peer review for journals and conferences.
nav: false
---

{% assign data = site.data.scientific_animation %}

{% if data.organization %}
<h2>Organization of scientific events</h2>
<ul>
  {% assign events = data.organization | sort: "date" | reverse %}
  {% for event in events %}
    {% assign day = event.date | append: "-01" %}
    <li>
      <strong>{{ day | date: "%b %Y" }}</strong>:
      {% if event.url %}<em><a href="{{ event.url }}">{{ event.name }}</a></em>{% else %}<em>{{ event.name }}</em>{% endif %}{% if event.place %}, {{ event.place }}{% endif %} ({{ event.role }})
    </li>
  {% endfor %}
</ul>
{% endif %}

{% if data.journal_reviews %}
<h2>Journal reviews</h2>
<ul>
  {% for item in data.journal_reviews %}
    <em><a href="{{ item.url }}">{{ item.name }}</a></em> ({{ item.publisher }}){% unless forloop.last %},{% endunless %}
  {% endfor %}
</ul>
{% endif %}

{% if data.conference_reviews %}
<h2>Conference reviews</h2>
<ul>
  {% for item in data.conference_reviews %}
    <em><a href="{{ item.url }}">{{ item.name }}</a></em> ({{ item.abbrv }}){% unless forloop.last %},{% endunless %}
  {% endfor %}
</ul>
{% endif %}
