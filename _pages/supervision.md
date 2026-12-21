---
layout: page
permalink: /supervision/
title: Supervision
description: Students I have supervised and co-supervised.
nav: false
---

{% assign doc = site.supervision | where_exp: "d", "d.phd_theses" | first %}
{% include supervision.liquid title="PhD theses" entries=doc.phd_theses %}

{% assign doc = site.supervision | where_exp: "d", "d.master_theses" | first %}
{% include supervision.liquid title="Master theses" entries=doc.master_theses %}

{% assign doc = site.supervision | where_exp: "d", "d.student_projects" | first %}
{% include supervision.liquid title="Student projects" entries=doc.student_projects %}
