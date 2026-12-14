# Chinook : relance automatisée des clients inactifs

Projet de data engineering et en analyse, sur la base fictive
[Chinook](https://github.com/lerocha/chinook-database) (une boutique de musique en ligne).

**Objectif** : repérer les clients qui risquent de partir à partir de leurs
achats, puis préparer une campagne d'e-mails personnalisés pour chaque segment.

## Pipeline

1. **Ingestion** : copie des tables SQLite dans DuckDB (schéma `raw`) 
2. **Modélisation** : modèle en étoile (schéma `mart`) 
3. **Indicateurs** : chiffre d'affaires, panier moyen, évolution 
4. **Segmentation** : récence, fréquence, montant 
5. **Campagne** : e-mails personnalisés par segment (mode test) 
6. **Rapport** : tableau de bord HTML 

## Stack

R 4.3 · DuckDB · SQL · renv

## Lancer le projet

```r
renv::restore()   # installe les packages aux versions du renv.lock

Rscript R/01_ingestion.R   # crée data/chinook.duckdb
