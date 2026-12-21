#!/bin/sh
# Carga los parámetros del sistema (PAR-01..PAR-21, sección 3 de la especificación) y los tramos de
# cartera en Parametrización, usando su propia API a través de Kong. Se corre una vez:
#   docker compose run --rm datos-parametros
# Los porcentajes van como fracción (16,77 % -> 0.1677). Los tramos son valores de demostración.
set -u
API="${GATEWAY:-http://kong:8000}"
H='-H Content-Type:application/json -H X-Rol:ANALISTA -H X-Identificacion:1799999901'
DESDE=2026-01-01

param() { # codigo tipo unidad valor nombre
  # shellcheck disable=SC2086
  curl -s -o /dev/null $H -X POST "$API/api/analista/parametros" \
    -d "{\"codigo\":\"$1\",\"nombre\":\"$5\",\"tipo\":\"$2\",\"unidad\":\"$3\"}"
  if [ "$2" = "FECHA" ]; then cuerpo="{\"valorFecha\":\"$4\",\"fechaVigenciaDesde\":\"$DESDE\"}"
  else cuerpo="{\"valorNumerico\":$4,\"fechaVigenciaDesde\":\"$DESDE\"}"; fi
  # shellcheck disable=SC2086
  codigo=$(curl -s -o /dev/null -w '%{http_code}' $H -X POST "$API/api/analista/parametros/$1/valores" -d "$cuerpo")
  echo "  $1 = $4 ($codigo)"
}

tramo() { # codigo desde hasta provision tratamiento
  hasta=$3; [ "$hasta" = "-" ] && hasta=null
  # shellcheck disable=SC2086
  codigo=$(curl -s -o /dev/null -w '%{http_code}' $H -X POST "$API/api/analista/tramos-cartera" \
    -d "{\"codigo\":\"$1\",\"diasDesde\":$2,\"diasHasta\":$hasta,\"porcentajeProvision\":$4,\"tratamientoMora\":\"$5\",\"vigenteDesde\":\"$DESDE\"}")
  echo "  tramo $1 ($codigo)"
}

until curl -s -o /dev/null "$API/api/fecha-negocio"; do sleep 2; done
echo "Parámetros:"
param PAR-01 NUMERICO USD      500     "Monto mínimo del crédito"
param PAR-02 NUMERICO USD      30000   "Monto máximo del crédito"
param PAR-03 NUMERICO MESES    6       "Plazo mínimo"
param PAR-04 NUMERICO MESES    60      "Plazo máximo"
param PAR-05 NUMERICO FRACCION 0.1677  "TEA máxima del segmento de consumo"
param PAR-06 NUMERICO FRACCION 0.1550  "TEA referencial de simulación"
param PAR-07 NUMERICO FRACCION 0.0006  "Factor mensual del seguro de desgravamen"
param PAR-08 NUMERICO FRACCION 0.0050  "Contribución SOLCA"
param PAR-09 NUMERICO FRACCION 0.40    "Límite de cuota total sobre el remanente mensual"
param PAR-10 NUMERICO FACTOR   1.10    "Factor de mora"
param PAR-11 NUMERICO DIAS     360     "Base de cálculo de intereses"
param PAR-12 NUMERICO USD      50      "Valor mínimo de abono extraordinario"
param PAR-14 FECHA    FECHA    2026-10-31 "Fecha de negocio inicial"
param PAR-15 NUMERICO FRAGMENTOS 5     "Fragmentos recuperados por consulta RAG"
param PAR-16 NUMERICO FRACCION 0.50    "Umbral mínimo de similitud RAG"
param PAR-17 NUMERICO PUNTOS   650     "Score mínimo en Buró de Crédito"
param PAR-18 NUMERICO FRACCION 0.30    "Límite de cuota sobre Saldo Promedio Mensual"
param PAR-19 NUMERICO FRACCION 0.10    "Porcentaje mínimo de mora para Refinanciamiento"
param PAR-20 NUMERICO MESES    3       "Periodo máximo de gracia parcial en Reestructuración"
param PAR-21 NUMERICO MINUTOS  60      "Intervalo de reintento de cobro en Pasivos"

echo "Tramos de cartera (PAR-13):"
# Códigos alineados con los que usa Reportes (AL_DIA, MORA_1, MORA_2); día 31 sube al 25 %, día 91 cuentas de orden, 181 castigo.
tramo AL_DIA     0   0   0.01 DEVENGA
tramo MORA_1     1   30  0.05 DEVENGA
tramo MORA_1B    31  90  0.25 DEVENGA
tramo MORA_2     91  180 0.60 CUENTAS_ORDEN
tramo CASTIGADA  181 -   1.00 CASTIGO
echo "Listo (201 = creado; 409 = ya existía)."
