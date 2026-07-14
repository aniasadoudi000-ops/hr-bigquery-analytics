# HR Attrition Analytics — BigQuery

Projet d'analyse SQL sur BigQuery, sur le dataset IBM HR Attrition (1470 employes).

## Objectif

Explorer les facteurs associes au turnover via des requetes SQL avancees (window functions), avec une attention explicite au cout et a la performance des requetes sur BigQuery.

## Stack

- BigQuery (GCP) — entrepot de donnees, execution SQL
- bq CLI — chargement et interrogation

## Architecture

sql/
  01_attrition_by_role.sql              -> RANK() OVER PARTITION BY : classement des metiers par effectif au sein de chaque departement
  02_attrition_by_income_quartile.sql   -> CTE + NTILE(4) OVER : taux d'attrition par quartile de salaire

## Resultats cles

- Le taux d'attrition le plus eleve se trouve chez les Sales Representative (39.76%), tres au-dessus de la moyenne generale.
- L'attrition n'est pas correlee au salaire de facon lineaire : elle explose specifiquement dans le quartile de salaire le plus bas (29.35%), puis se stabilise autour de 10-14% dans les trois autres quartiles.

## Bonnes pratiques appliquees

- Verification systematique du volume de donnees scanne via --dry_run avant execution (maitrise du cout BigQuery, facture au volume scanne)
- Dataset cree en region EU (residence des donnees)
- Usage de CTE plutot que de sous-requetes imbriquees pour la lisibilite

## Reproduire le projet

bq mk --dataset --location=EU VOTRE_PROJET:hr_attrition
bq load --source_format=CSV --autodetect --skip_leading_rows=1 VOTRE_PROJET:hr_attrition.raw_attrition chemin/vers/WA_Fn-UseC_-HR-Employee-Attrition.csv
bq query --use_legacy_sql=false < sql/01_attrition_by_role.sql
bq query --use_legacy_sql=false < sql/02_attrition_by_income_quartile.sql
