#!/bin/sh
# Registra (o actualiza) en Kong los servicios y rutas de BanQuitoLoans.
# Es idempotente: usa PUT por nombre, así que se puede correr cuantas veces se quiera.
# Todo lo que se cree aquí se ve y se edita luego en Kong Manager (http://localhost:8002).
#
# Variables (con valores por defecto para docker compose local):
#   KONG_ADMIN             URL del Admin API de Kong
#   URL_<SERVICIO>         URL del backend de cada microservicio (en la nube: la URL interna del contenedor)
#   CORS_ORIGENES          orígenes permitidos para el frontend, separados por coma
set -eu

ADMIN="${KONG_ADMIN:-http://kong:8001}"

echo "Esperando el Admin API de Kong en $ADMIN ..."
until curl -sf "$ADMIN/status" >/dev/null; do sleep 2; done

servicio() { # nombre url
  curl -sf -X PUT "$ADMIN/services/$1" \
    --data-urlencode "url=$2" \
    -d connect_timeout=10000 -d read_timeout=600000 -d write_timeout=600000 >/dev/null
  echo "  servicio $1 -> $2"
}

ruta() { # servicio ruta1 ruta2 ...
  s="$1"; shift
  args=""
  for p in "$@"; do args="$args -d paths[]=$p"; done
  # shellcheck disable=SC2086
  curl -sf -X PUT "$ADMIN/routes/$s-api" -d "service.name=$s" -d strip_path=false -d preserve_host=false $args >/dev/null
  echo "  ruta $s-api: $*"
}

echo "Registrando servicios..."
servicio identidad       "${URL_IDENTIDAD:-http://identidad:8109}"
servicio originacion     "${URL_ORIGINACION:-http://originacion:8101}"
servicio cartera         "${URL_CARTERA:-http://cartera:8103}"
servicio recaudacion     "${URL_RECAUDACION:-http://recaudacion:8104}"
servicio contabilidad    "${URL_CONTABILIDAD:-http://contabilidad:8106}"
servicio reportes        "${URL_REPORTES:-http://reportes:8107}"
servicio parametrizacion "${URL_PARAMETRIZACION:-http://parametrizacion:8108}"
servicio corepasivos     "${URL_COREPASIVOS:-http://corepasivos:8110}"
servicio saludcrediticia "${URL_SALUDCREDITICIA:-http://saludcrediticia:8105}"
servicio rag             "${URL_RAG:-http://rag:8112}"

# Varios servicios comparten el prefijo /api/analista: cada ruta usa su subruta exacta.
echo "Registrando rutas..."
ruta identidad       /api/sesiones /api/analista/usuarios /api/analista/roles
ruta originacion     /api/solicitudes-credito /api/simulaciones-prestamo /api/limites-credito /api/analista/solicitudes
ruta cartera         /api/operaciones /api/analista/operaciones /api/analista/desembolsos /api/analista/reportes-buro
ruta recaudacion     /api/analista/archivos-recaudacion /api/analista/debitos-preventivos
ruta contabilidad    /api/fecha-negocio /api/analista/cierres-dia /api/analista/asientos /api/analista/cuadre /api/analista/cuentas-contables /api/analista/provisiones
ruta reportes        /api/analista/reportes
ruta parametrizacion /api/parametros /api/tramos-cartera /api/analista/parametros /api/analista/tramos-cartera
ruta corepasivos     /api/cliente/cuentas /api/analista/clientes /api/analista/cuentas /api/analista/debitos /api/analista/saldos-diarios /api/v1/pasivos
ruta saludcrediticia /api/analista/salud

servicio riesgo "${URL_RIESGO:-http://riesgo:8102}"
ruta riesgo /api/v1/evaluaciones-riesgo
ruta rag             /api/rag

# CORS global: solo hace falta cuando el frontend se sirve desde otro dominio (p. ej. en la nube).
ORIGENES="${CORS_ORIGENES:-http://localhost:5200,http://localhost:8080}"
args=""
OLDIFS=$IFS; IFS=','
for o in $ORIGENES; do args="$args -d config.origins[]=$o"; done
IFS=$OLDIFS
# id fijo para que volver a correr el script actualice el mismo plugin en vez de duplicarlo
ID_CORS=b4c0a000-0000-4000-8000-00000000c045
# shellcheck disable=SC2086
curl -sf -X PUT "$ADMIN/plugins/$ID_CORS" -d name=cors -d config.credentials=true \
  -d config.headers[]=Content-Type -d config.headers[]=X-Rol -d config.headers[]=X-Identificacion -d config.headers[]=X-CSRF-TOKEN \
  $args >/dev/null
echo "  plugin cors: $ORIGENES"

echo "Listo. Revisa todo en Kong Manager: http://localhost:8002"
