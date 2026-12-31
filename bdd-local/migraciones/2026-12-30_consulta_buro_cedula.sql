-- BanQuito Loans
-- Migración: consulta de Buró por cédula, sin solicitud de crédito, con historial por cliente
-- Solo para bases que ya existen. Las bases nuevas ya salen con este cambio desde 23_riesgo.sql.
-- Ejecutar sobre dbOriginacionCartera, después de 2026-12-30_informe_buro.sql y ANTES de levantar la
-- nueva versión de Evaluación de Riesgo:
--   psql -d dbOriginacionCartera -f 2026-12-30_consulta_buro_cedula.sql
-- GRUPO B
-- 30/12/2026

BEGIN;

SET search_path TO "riesgo";

-- Las consultas de una solicitud usan su número como secuencial; las directas empiezan en 500001.
CREATE SEQUENCE IF NOT EXISTS "seqAutorizacionBuro" AS int START WITH 500001;

ALTER TABLE "consultasBuro" ADD COLUMN IF NOT EXISTS "cedulaCliente" varchar(10);

UPDATE "consultasBuro" c
SET "cedulaCliente" = e."cedulaCliente"
FROM "evaluacionesRiesgo" e
WHERE e."idEvaluacionRiesgo" = c."idEvaluacion" AND c."cedulaCliente" IS NULL;

ALTER TABLE "consultasBuro"
  ALTER COLUMN "cedulaCliente" SET NOT NULL,
  ALTER COLUMN "idEvaluacion" DROP NOT NULL;

CREATE INDEX IF NOT EXISTS "ixConsultasBuroCedula" ON "consultasBuro"("cedulaCliente","idConsultaBuro" DESC);

COMMIT;
