---
layout: page
permalink: /publications/
title: Publications
description:
nav: true
nav_order: 3
---

<!-- _pages/publications.md -->

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<div class="publication-controls">
  <label for="publication-group">Group publications by:</label>

  <select id="publication-group" class="form-select">
    <option value="year">Year</option>
    <option value="type">Publication type</option>
  </select>
</div>

<div id="publications-year" class="publications">
  {% bibliography %}
</div>

<div id="publications-type" class="publications" style="display: none;">
  {% bibliography --group_by type %}
</div>

<script>
document.addEventListener("DOMContentLoaded", function () {
  const selector = document.getElementById("publication-group");
  const yearView = document.getElementById("publications-year");
  const typeView = document.getElementById("publications-type");

  selector.addEventListener("change", function () {
    const isType = selector.value === "type";

    yearView.style.display = isType ? "none" : "block";
    typeView.style.display = isType ? "block" : "none";
  });
});
</script>
