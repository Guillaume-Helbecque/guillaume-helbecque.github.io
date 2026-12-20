#!/bin/sh
cd _bibliography
rm -f papers.bib
for f in articles inproceedings theses; do
  cat "$f.bib" >> papers.bib
  echo >> papers.bib
done
