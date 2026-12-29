-- BanQuito Loans
-- Migración: fecha de la última mora registrada en la operación (etapa MORA del cierre, RF-17, RN-33)
-- Evita acumular dos veces la mora del mismo día cuando se reintenta un cierre (RF-11).
-- Solo para bases que ya existen. Las bases nuevas ya salen con este cambio desde 21_cartera.sql.
-- Ejecutar sobre dbOriginacionCartera:
--   psql -d dbOriginacionCartera -f 2026-12-28_cartera_fecha_ultima_mora.sql
-- GRUPO B
-- 28/12/2026

BEGIN;

ALTER TABLE "originacionCartera"."operaciones"
  ADD COLUMN IF NOT EXISTS "fechaUltimaMora" DATE;

COMMIT;
