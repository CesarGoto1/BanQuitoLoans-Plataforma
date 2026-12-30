#!/bin/sh
# Crea las bases de datos de BanQuitoLoans en el Postgres local (solo la primera vez que arranca el volumen).
# En la nube estas bases viven en Azure Database for PostgreSQL y este contenedor no se usa.
set -u
S=/docker-entrypoint-initdb.d/sql

crear() { psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d postgres -c "CREATE DATABASE \"$1\""; }
cargar() { # bd esquema archivo
  echo ">> $3 -> $1 (${2:-public})"
  if [ -n "$2" ]; then
    psql -U "$POSTGRES_USER" -d "$1" -c "CREATE SCHEMA IF NOT EXISTS \"$2\"" >/dev/null
    PGOPTIONS="-c search_path=\"$2\",public" psql -q -U "$POSTGRES_USER" -d "$1" -f "$S/$3"
  else
    psql -q -U "$POSTGRES_USER" -d "$1" -f "$S/$3"
  fi
}

crear dbParametrizacionIdentidad
crear dbOriginacionCartera
crear dbCobranza
crear dbContabilidad
crear dbPasivos

cargar dbParametrizacionIdentidad "" 10_param_identidad.sql
cargar dbParametrizacionIdentidad "" 11_identidad_buro_prueba.sql
cargar dbParametrizacionIdentidad "" 12_identidad_poblacion.sql
cargar dbOriginacionCartera "" 20_originacion.sql
cargar dbOriginacionCartera originacionCartera 21_cartera.sql
cargar dbOriginacionCartera "" 22_cartera_datos.sql
cargar dbOriginacionCartera riesgo 23_riesgo.sql
cargar dbOriginacionCartera "" 24_escenario_debito.sql
cargar dbCobranza "" 30_recaudacion.sql
cargar dbCobranza salud 31_salud.sql
cargar dbContabilidad "" 40_contabilidad.sql
cargar dbContabilidad "" 41_contabilidad_datos.sql
cargar dbPasivos "" 50_pasivos.sql
cargar dbPasivos "" 51_pasivos_datos.sql
cargar dbPasivos "" 52_pasivos_escenario.sql
cargar dbPasivos "" 53_pasivos_buro_prueba.sql
cargar dbPasivos "" 54_pasivos_poblacion.sql
