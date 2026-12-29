-- BanQuito Loans
-- Migración del paso 2: flujo del Buró (RN-37, RN-38, BUR-PAR-06, BUR-503)
-- Solo para bases que ya existen. Las bases nuevas ya salen con estos cambios
-- desde 20_originacion.sql y 23_riesgo.sql.
-- Ejecutar sobre dbOriginacionCartera:
--   psql -d dbOriginacionCartera -f 2026-12-28_buro_pendiente.sql
-- GRUPO B
-- 28/12/2026

BEGIN;

ALTER TABLE "originacionCartera"."solicitudes"
  DROP CONSTRAINT IF EXISTS "solicitudes_estadoSolicitud_check";
ALTER TABLE "originacionCartera"."solicitudes"
  ADD CONSTRAINT "solicitudes_estadoSolicitud_check"
  CHECK ("estadoSolicitud" IN ('REGISTRADA','PENDIENTE','APROBADA','RECHAZADA'));

ALTER TABLE "riesgo"."evaluacionesRiesgo"
  DROP CONSTRAINT IF EXISTS "evaluacionesRiesgo_dictamen_check";
ALTER TABLE "riesgo"."evaluacionesRiesgo"
  ADD CONSTRAINT "evaluacionesRiesgo_dictamen_check"
  CHECK ("dictamen" IN ('APTO','NO_APTO','INDETERMINADO','REVISION_MANUAL'));

ALTER TABLE "riesgo"."consultasBuro"
  ADD COLUMN IF NOT EXISTS "numeroAutorizacion" VARCHAR(30);

COMMIT;
