-- BanQuito Loans
-- Migración: estado DESEMBOLSADA de la solicitud (Gestión de Cartera avisa a Originación tras el desembolso, RF-06)
-- Solo para bases que ya existen. Las bases nuevas ya salen con este cambio desde 20_originacion.sql.
-- Ejecutar sobre dbOriginacionCartera, después de 2026-12-28_buro_pendiente.sql:
--   psql -d dbOriginacionCartera -f 2026-12-28_solicitud_desembolsada.sql
-- GRUPO B
-- 28/12/2026

BEGIN;

ALTER TABLE "originacionCartera"."solicitudes"
  DROP CONSTRAINT IF EXISTS "solicitudes_estadoSolicitud_check";
ALTER TABLE "originacionCartera"."solicitudes"
  ADD CONSTRAINT "solicitudes_estadoSolicitud_check"
  CHECK ("estadoSolicitud" IN ('REGISTRADA','PENDIENTE','APROBADA','RECHAZADA','DESEMBOLSADA'));

COMMIT;
