-- BanQuito Loans · Gestión de Cartera: escenario de prueba de la sección 8 (débito multicuenta).
-- Clientes 004 y 005: crédito de USD 10.000 a 12 meses, sistema francés, TEA 16,77 %: cuota USD 911,44 (905,44 + 6,00 de seguro).
-- La primera cuota vence el 2026-10-31, la fecha de negocio inicial (PAR-14).

INSERT INTO "originacionCartera"."autorizacionesRecibidas" ("uuidDecision","uuidDictamenRiesgo","idSolicitud","versionSolicitud","idCliente","cedulaCliente","monto","plazoMeses","sistemaAmortizacion","tea","resultado","verificadoEn","usuarioCreacion")
VALUES ('7a1d0c4e-0104-4c55-9a6e-000000000104','5d000000-0000-4000-8000-000000000104',800000104,0,6,'1761001047',10000.00,12,'FRANCES',0.1677,'APROBADA','2026-09-30','carga-inicial'),
       ('7a1d0c4e-0105-4c55-9a6e-000000000105','5d000000-0000-4000-8000-000000000105',800000105,0,7,'1761001054',10000.00,12,'FRANCES',0.1677,'APROBADA','2026-09-30','carga-inicial');

INSERT INTO "originacionCartera"."operaciones" ("numeroOperacion","idSolicitud","uuidDecision","idCliente","cedulaCliente","cuentaDestino","montoAprobado","plazoMeses","sistemaAmortizacion","teaAsignada","tasaNominal","tasaMensual","factorSeguro","seguroMensual","porcentajeSolca","contribucionSolca","montoNeto","saldoCapital","diasMora","estadoCartera","fechaDesembolso","usuarioCreacion")
VALUES ('OP-2026-800104',800000104,'7a1d0c4e-0104-4c55-9a6e-000000000104',6,'1761001047','221761001040',10000.00,12,'FRANCES',0.1677,15.6042,1.3003,0.0006,6.00,0.0050,50.00,9950.00,10000.00,0,'POR_VENCER','2026-09-30','carga-inicial');
INSERT INTO "originacionCartera"."cuotas" ("idOperacion","numeroCuota","fechaVencimiento","valorCapital","valorInteres","valorSeguro","saldoCapitalPosterior","usuarioCreacion")
SELECT o."idOperacion", c.n, c.f::date, c.cap, c.inte, c.seg, c.sal, 'carga-inicial'
FROM "originacionCartera"."operaciones" o,
     (VALUES (1,'2026-10-31',775.41,130.03,6.00,9224.59), (2,'2026-11-30',785.49,119.95,6.00,8439.10), (3,'2026-12-31',795.70,109.74,6.00,7643.40), (4,'2027-01-31',806.05,99.39,6.00,6837.35), (5,'2027-02-28',816.53,88.91,6.00,6020.82), (6,'2027-03-31',827.15,78.29,6.00,5193.67), (7,'2027-04-30',837.90,67.54,6.00,4355.77), (8,'2027-05-31',848.80,56.64,6.00,3506.97), (9,'2027-06-30',859.84,45.60,6.00,2647.13), (10,'2027-07-31',871.02,34.42,6.00,1776.11), (11,'2027-08-31',882.34,23.10,6.00,893.77), (12,'2027-09-30',893.77,11.62,6.00,0.00)) AS c(n, f, cap, inte, seg, sal)
WHERE o."numeroOperacion" = 'OP-2026-800104';
INSERT INTO "originacionCartera"."operaciones" ("numeroOperacion","idSolicitud","uuidDecision","idCliente","cedulaCliente","cuentaDestino","montoAprobado","plazoMeses","sistemaAmortizacion","teaAsignada","tasaNominal","tasaMensual","factorSeguro","seguroMensual","porcentajeSolca","contribucionSolca","montoNeto","saldoCapital","diasMora","estadoCartera","fechaDesembolso","usuarioCreacion")
VALUES ('OP-2026-800105',800000105,'7a1d0c4e-0105-4c55-9a6e-000000000105',7,'1761001054','221761001050',10000.00,12,'FRANCES',0.1677,15.6042,1.3003,0.0006,6.00,0.0050,50.00,9950.00,10000.00,0,'POR_VENCER','2026-09-30','carga-inicial');
INSERT INTO "originacionCartera"."cuotas" ("idOperacion","numeroCuota","fechaVencimiento","valorCapital","valorInteres","valorSeguro","saldoCapitalPosterior","usuarioCreacion")
SELECT o."idOperacion", c.n, c.f::date, c.cap, c.inte, c.seg, c.sal, 'carga-inicial'
FROM "originacionCartera"."operaciones" o,
     (VALUES (1,'2026-10-31',775.41,130.03,6.00,9224.59), (2,'2026-11-30',785.49,119.95,6.00,8439.10), (3,'2026-12-31',795.70,109.74,6.00,7643.40), (4,'2027-01-31',806.05,99.39,6.00,6837.35), (5,'2027-02-28',816.53,88.91,6.00,6020.82), (6,'2027-03-31',827.15,78.29,6.00,5193.67), (7,'2027-04-30',837.90,67.54,6.00,4355.77), (8,'2027-05-31',848.80,56.64,6.00,3506.97), (9,'2027-06-30',859.84,45.60,6.00,2647.13), (10,'2027-07-31',871.02,34.42,6.00,1776.11), (11,'2027-08-31',882.34,23.10,6.00,893.77), (12,'2027-09-30',893.77,11.62,6.00,0.00)) AS c(n, f, cap, inte, seg, sal)
WHERE o."numeroOperacion" = 'OP-2026-800105';

