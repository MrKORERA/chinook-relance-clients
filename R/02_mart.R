# 02_mart.R
# Construit les tables du schéma "mart" à partir des fichiers sql/mart/*.sql
# (un fichier = une table du même nom). À lancer après 01_ingestion.R.

library(DBI)

chemin_duckdb <- "data/chinook.duckdb"
con <- dbConnect(duckdb::duckdb(), dbdir = chemin_duckdb)

invisible(dbExecute(con, "CREATE SCHEMA IF NOT EXISTS mart"))

fichiers <- list.files("sql/mart", pattern = "\\.sql$", full.names = TRUE)

for (f in fichiers) {
  table   <- tools::file_path_sans_ext(basename(f))   # "fct_ventes"
  requete <- paste(readLines(f, encoding = "UTF-8", warn = FALSE), collapse = "\n")
  dbExecute(con, sprintf("CREATE OR REPLACE TABLE mart.%s AS\n%s", table, requete))
  n <- dbGetQuery(con, sprintf("SELECT count(*) AS n FROM mart.%s", table))$n
  message(sprintf("mart.%-15s %6d lignes", table, n))
}

# Contrôle de cohérence : le total des lignes de vente doit être égal
# au total des factures. Sinon, la jointure a perdu ou dupliqué des lignes.
controle <- dbGetQuery(con, "
  SELECT
    (SELECT sum(montant) FROM mart.fct_ventes) AS total_ventes,
    (SELECT sum(Total)   FROM raw.Invoice)     AS total_factures
")
print(controle)
stopifnot(isTRUE(all.equal(controle$total_ventes, controle$total_factures)))
message("Contrôle OK : total des ventes = total des factures")

dbDisconnect(con, shutdown = TRUE)