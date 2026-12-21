---
layout: page
permalink: /repositories/
title: Software
description: "A collection of software projects, tools, and research-oriented implementations that I develop and maintain or contribute to, particularly in the fields of high-performance computing, parallel programming, and combinatorial optimization."
nav: false
---

{% if site.data.repositories.my_repos %}
## Maintainer

<div class="repositories d-flex flex-wrap flex-md-row flex-column justify-content-between align-items-center">
  {% for repo in site.data.repositories.my_repos %}
    {% include repository/repo.liquid repository=repo %}
  {% endfor %}
</div>
{% endif %}

{% if site.data.repositories.contributor_repos %}
## Contributor

<div class="repositories d-flex flex-wrap flex-md-row flex-column justify-content-between align-items-center">
  {% for repo in site.data.repositories.contributor_repos %}
    {% include repository/repo.liquid repository=repo %}
  {% endfor %}
</div>
{% endif %}
