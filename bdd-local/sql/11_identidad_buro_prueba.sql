-- BanQuito Loans · Identidad y Acceso: titulares de prueba del Buró como clientes de la Banca Web.
-- Ver 53_pasivos_buro_prueba.sql.
-- GRUPO B
-- 28/12/2026

INSERT INTO "identidadAcceso"."usuarios" ("cedula", "nombre", "idRol", "usuarioCreacion")
SELECT u."cedula", u."nombre", r."idRol", 'carga-inicial'
FROM (VALUES ('1700000001', 'Titular Buró Score 835'),
             ('1700000002', 'Titular Buró Score 884'),
             ('1700000003', 'Titular Buró Score 571'),
             ('1700000004', 'Titular Buró Castigada 534'),
             ('1700000005', 'Titular Buró Sin Historial'),
             ('1700000006', 'Titular Buró Castigada 658'),
             ('1700000007', 'Titular Buró Retiro Conservación'),
             ('1799999998', 'Titular Buró Lento'),
             ('1799999999', 'Titular Buró No Disponible')) AS u("cedula", "nombre")
JOIN "identidadAcceso"."roles" r ON r."codigo" = 'CLIENTE';
