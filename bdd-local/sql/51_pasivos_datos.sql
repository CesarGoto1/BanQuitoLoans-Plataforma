-- BanQuito Loans · Core Pasivos: datos de demostración para la Banca Web (clientes de Identidad y Acceso).
-- idCliente coincide con el que usan los datos de Cartera/Originación (22_cartera_datos.sql).
-- Cada cliente tiene una cuenta de ahorros con dos depósitos.

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (5,'1701001685','Sofía Patricia','Mendoza Flores','1990-02-15','Av. Amazonas N1-10','Quito','0990000001',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente",'221701001685','AHORROS',2090.00,'2025-01-10','carga-inicial' FROM "clientes" WHERE "cedulaCliente"='1701001685';
INSERT INTO "movimientos" ("idCuenta","tipoMovimiento","conceptoMovimiento","montoMovimiento","saldoPosterior","fechaMovimiento","fechaHoraMovimiento","canal","referencia","usuarioCreacion")
SELECT "idCuenta",'CREDITO','DEPOSITO',1750.00,1750.00,'2026-09-15'::date,'2026-09-15 10:00-05'::timestamptz,'VENTANILLA','Depósito inicial','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221701001685'
UNION ALL
SELECT "idCuenta",'CREDITO','DEPOSITO',340.00,2090.00,'2026-10-15'::date,'2026-10-15 16:30-05'::timestamptz,'BANCA_WEB','Transferencia recibida','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221701001685';

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (1,'1721001400','Ana Isabel','Pérez López','1990-03-15','Av. Amazonas N2-10','Quito','0990000002',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente",'221721001400','AHORROS',2380.00,'2025-01-10','carga-inicial' FROM "clientes" WHERE "cedulaCliente"='1721001400';
INSERT INTO "movimientos" ("idCuenta","tipoMovimiento","conceptoMovimiento","montoMovimiento","saldoPosterior","fechaMovimiento","fechaHoraMovimiento","canal","referencia","usuarioCreacion")
SELECT "idCuenta",'CREDITO','DEPOSITO',2000.00,2000.00,'2026-09-15'::date,'2026-09-15 10:00-05'::timestamptz,'VENTANILLA','Depósito inicial','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221721001400'
UNION ALL
SELECT "idCuenta",'CREDITO','DEPOSITO',380.00,2380.00,'2026-10-15'::date,'2026-10-15 16:30-05'::timestamptz,'BANCA_WEB','Transferencia recibida','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221721001400';

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (2,'1731001473','Luis Alejandro','Herrera Chávez','1990-04-15','Av. Amazonas N3-10','Quito','0990000003',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente",'221731001473','AHORROS',2670.00,'2025-01-10','carga-inicial' FROM "clientes" WHERE "cedulaCliente"='1731001473';
INSERT INTO "movimientos" ("idCuenta","tipoMovimiento","conceptoMovimiento","montoMovimiento","saldoPosterior","fechaMovimiento","fechaHoraMovimiento","canal","referencia","usuarioCreacion")
SELECT "idCuenta",'CREDITO','DEPOSITO',2250.00,2250.00,'2026-09-15'::date,'2026-09-15 10:00-05'::timestamptz,'VENTANILLA','Depósito inicial','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221731001473'
UNION ALL
SELECT "idCuenta",'CREDITO','DEPOSITO',420.00,2670.00,'2026-10-15'::date,'2026-10-15 16:30-05'::timestamptz,'BANCA_WEB','Transferencia recibida','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221731001473';

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (3,'1741001547','María Elena','Paredes Molina','1990-05-15','Av. Amazonas N4-10','Quito','0990000004',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente",'221741001547','AHORROS',2960.00,'2025-01-10','carga-inicial' FROM "clientes" WHERE "cedulaCliente"='1741001547';
INSERT INTO "movimientos" ("idCuenta","tipoMovimiento","conceptoMovimiento","montoMovimiento","saldoPosterior","fechaMovimiento","fechaHoraMovimiento","canal","referencia","usuarioCreacion")
SELECT "idCuenta",'CREDITO','DEPOSITO',2500.00,2500.00,'2026-09-15'::date,'2026-09-15 10:00-05'::timestamptz,'VENTANILLA','Depósito inicial','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221741001547'
UNION ALL
SELECT "idCuenta",'CREDITO','DEPOSITO',460.00,2960.00,'2026-10-15'::date,'2026-10-15 16:30-05'::timestamptz,'BANCA_WEB','Transferencia recibida','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221741001547';

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (4,'1751001619','Carlos Javier','González Proaño','1990-06-15','Av. Amazonas N5-10','Quito','0990000005',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente",'221751001619','AHORROS',3250.00,'2025-01-10','carga-inicial' FROM "clientes" WHERE "cedulaCliente"='1751001619';
INSERT INTO "movimientos" ("idCuenta","tipoMovimiento","conceptoMovimiento","montoMovimiento","saldoPosterior","fechaMovimiento","fechaHoraMovimiento","canal","referencia","usuarioCreacion")
SELECT "idCuenta",'CREDITO','DEPOSITO',2750.00,2750.00,'2026-09-15'::date,'2026-09-15 10:00-05'::timestamptz,'VENTANILLA','Depósito inicial','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221751001619'
UNION ALL
SELECT "idCuenta",'CREDITO','DEPOSITO',500.00,3250.00,'2026-10-15'::date,'2026-10-15 16:30-05'::timestamptz,'BANCA_WEB','Transferencia recibida','carga-inicial' FROM "cuentas" WHERE "numeroCuenta"='221751001619';

SELECT setval(pg_get_serial_sequence('"clientes"','idCliente'), (SELECT max("idCliente") FROM "clientes"));

-- Clientes de las cuotas que entrega la Cartera simulada de Recaudación (PERFIL=simulado), para probar el
-- débito preventivo: 009101 se cobra completo, 009102 parcial con barrido a la cuenta corriente, 009103 sin fondos.
INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","usuarioCreacion")
VALUES (11,'1711000073','Jorge Luis','Vaca Ortiz','1985-03-10','Av. 6 de Diciembre N10-20','Quito','0990000011','carga-inicial'),
       (12,'1721000147','Diana Carolina','Ruiz Salazar','1988-07-22','Av. República E7-15','Quito','0990000012','carga-inicial'),
       (13,'1731000210','Pedro Andrés','Lema Toapanta','1992-11-05','Calle Guayaquil 1-30','Quito','0990000013','carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","saldoInicialControl","fechaApertura","usuarioCreacion")
VALUES (11,'2200000001','AHORROS',800.00,800.00,'2025-02-01','carga-inicial'),
       (12,'2200000002','AHORROS',2000.00,2000.00,'2025-02-01','carga-inicial'),
       (12,'2200000012','CORRIENTE',1500.00,1500.00,'2025-03-01','carga-inicial'),
       (13,'2200000003','AHORROS',0.00,0.00,'2025-02-01','carga-inicial');
SELECT setval(pg_get_serial_sequence('"clientes"','idCliente'), (SELECT max("idCliente") FROM "clientes"));
