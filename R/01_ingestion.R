# 01_ingestion.R
# Copie les tables de la base SQLite Chinook dans DuckDB (schéma "raw").
# À lancer depuis la racine du projet : Rscript R/01_ingestion.R

library(DBI)

chemin_sqlite <- "data/chinook.sqlite"
chemin_duckdb <- "data/chinook.duckdb"

con <- dbConnect(duckdb::duckdb(), dbdir = chemin_duckdb)

# Extension DuckDB qui permet de lire un fichier SQLite directement
invisible(dbExecute(con, "INSTALL sqlite; LOAD sqlite;"))
invisible(dbExecute(con, sprintf(
  "ATTACH '%s' AS src (TYPE sqlite, READ_ONLY)", chemin_sqlite
)))
invisible(dbExecute(con, "CREATE SCHEMA IF NOT EXISTS raw"))

# Liste des tables de la source
tables <- dbGetQuery(con, "
  SELECT table_name
  FROM information_schema.tables
  WHERE table_catalog = 'src'
  ORDER BY table_name
")$table_name

# Copie de chaque table + contrôle du nombre de lignes
for (t in tables) {
  dbExecute(con, sprintf("CREATE OR REPLACE TABLE raw.%s AS SELECT * FROM src.%s", t, t))
  n <- dbGetQuery(con, sprintf("SELECT count(*) AS n FROM raw.%s", t))$n
  message(sprintf("raw.%-15s %6d lignes", t, n))
}

invisible(dbExecute(con, "DETACH src"))
dbDisconnect(con, shutdown = TRUE)