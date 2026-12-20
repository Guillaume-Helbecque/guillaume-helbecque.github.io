---
layout: page
title: ANR/FNR UltraBO
description: Ultra-scale Computing for solving Big Optimization Problems
img:
importance: 1
category: "international"
related_publications: true

fundings: "Agence nationale de la recherche (ANR)"

pi:
  - "Nouredine Melab – Université de Lille"
  - "Grégoire Danoy – Université du Luxembourg"

partners:
  - "Université de Lille"
  - "Université du Luxembourg"

abstract: >
  According to Top500 modern supercomputers are increasingly large (millions of cores), heterogeneous (CPU-GPU, ...), and less reliable (MTBF < 1h) making their programming more complex. The development of parallel algorithms for these ultra-scale supercomputers is in its infancy especially in combinatorial optimization. Our objective is to investigate the MPI+X and PGAS-based approaches for the exascale-aware design and implementation of hybrid algorithms combining exact methods (e.g., B&B) and metaheuristics (e.g., Evolutionary Algorithms) for solving challenging optimization problems. We will address in a holistic (uncommon) way three roadblocks on the road to exascale: locality-aware ultra-scalability, CPU-GPU heterogeneity and checkpointing-based fault tolerance. Our application challenge is to solve to optimality very hard benchmark instances (e.g., Flow-shop ones unsolved for over 30 years). For the validation, various-scale supercomputers will be used, ranging from petascale platforms, to be used for debugging, including Jean Zay (France), UL HPC (Luxembourg), SILECS/Grid’5000 (CPER CornelIA, 2021-2027), and MesoNet (PIA Equipex+, 2021-2027) to exascale supercomputers, to be used for real production, including the first supercomputers of Top500 (e.g., Frontier via our Georgia Tech partner) as well as the two EuroHPC coming ones.

begin_date: "2023"
end_date: "2026"
duration: "40 mois"
---

<div class="project-information">

  <h2>Informations générales</h2>

  <table class="table">
    <tbody>
      <tr>
        <th>Nom court</th>
        <td>{{ page.nom_court }}</td>
      </tr>
      <tr>
        <th>Nom long</th>
        <td>{{ page.nom_long }}</td>
      </tr>
      <tr>
        <th>Financement</th>
        <td>{{ page.financement }}</td>
      </tr>
      <tr>
        <th>PI</th>
        <td>
          <ul>
            {% for personne in page.pi %}
              <li>{{ personne }}</li>
            {% endfor %}
          </ul>
        </td>
      </tr>
      <tr>
        <th>Partenaires</th>
        <td>
          <ul>
            {% for partenaire in page.partenaires %}
              <li>{{ partenaire }}</li>
            {% endfor %}
          </ul>
        </td>
      </tr>
      <tr>
        <th>Date de début</th>
        <td>{{ page.date_debut | date: "%d/%m/%Y" }}</td>
      </tr>
      <tr>
        <th>Date de fin</th>
        <td>{{ page.date_fin | date: "%d/%m/%Y" }}</td>
      </tr>
      <tr>
        <th>Durée</th>
        <td>{{ page.duree }}</td>
      </tr>
    </tbody>
  </table>

  <h2>Résumé scientifique</h2>

  <p>{{ page.resume }}</p>

</div>

<hr>

{{ content }}
