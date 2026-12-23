---
layout: page
permalink: /courses-taught/
title: Courses taught
description: Overview of my teaching activities across academic programs and disciplines.
nav: false

display_categories: ["Databases", "Programming", "Software Development Projects", "HPC", "Mathematics", "Data Science"]
display_formations: ["BUT", "Licence", "Master"]
---

<div class="teachings projects">
  <div class="teaching-controls mb-3">
    <label for="teaching-order">Group courses by:</label>

    <select id="teaching-order" class="form-select">
      <option value="formation" selected>Formation</option>
      <option value="category">Category</option>
    </select>

  </div>

  <div id="view-category" hidden>
    {% for category in page.display_categories %}
      {% assign items = site.teachings | where: "category", category %}
      {% if items.size > 0 %}
        <h2 class="category">{{ category }}</h2>
        {% include teachings_cards.liquid projects=items %}
      {% endif %}
    {% endfor %}
  </div>

  <div id="view-formation">
    {% for formation in page.display_formations %}
      {% assign items = site.teachings | where_exp: "item", "item.formation contains formation" %}
      {% if items.size > 0 %}
        <h2 class="category">{{ formation }}</h2>
        {% include teachings_cards.liquid projects=items %}
      {% endif %}
    {% endfor %}
  </div>
</div>

<style>
.teaching-title { font-size: 1.1rem; margin-bottom: 0.5rem; }
.teaching-tag {
  display: inline-block;
  padding: 0.1rem 0.5rem;
  margin-right: 0.25rem;
  border: 1px solid var(--tag-color);
  border-radius: 0.35rem;
  background-color: color-mix(in srgb, var(--tag-color) 15%, transparent);
  color: var(--tag-color);
  font-size: 0.8rem;
  font-weight: 600;
}
.teaching-tag-year { --tag-color: #6c757d; }
.teaching-tag-but { --tag-color: #e67e22; }
.teaching-tag-licence { --tag-color: #2980b9; }
.teaching-tag-master { --tag-color: #27ae60; }
.teaching-tag-other { --tag-color: #8e44ad; }
</style>

<script>
document.addEventListener("DOMContentLoaded", function () {
  const selector = document.getElementById("teaching-order");
  const categoryView = document.getElementById("view-category");
  const formationView = document.getElementById("view-formation");

  selector.addEventListener("change", function () {
    const isFormation = selector.value === "formation";

    categoryView.hidden = isFormation;
    formationView.hidden = !isFormation;
  });
});
</script>
