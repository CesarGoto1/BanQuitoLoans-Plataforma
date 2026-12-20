-- BanQuito Loans · Core Pasivos: escenario de prueba de la sección 8 (débito preventivo con barrido multicuenta).
-- Cliente 004: cuota USD 911,44; ahorros (principal) USD 500,00 y corriente USD 500,00 -> se debita 500,00 + 411,44 y la cuota queda pagada.
-- Cliente 005: cuota USD 911,44; USD 200,00 en total -> se debita 200,00, la cuota queda en pago parcial y se reintenta a los 60 minutos.

INSERT INTO "clientes" ("idCliente","cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","correoCliente","usuarioCreacion")
VALUES (6,'1761001047','Cliente','Cero Cero Cuatro','1988-01-20','Av. 10 de Agosto N10-40','Quito','0990000006',NULL,'carga-inicial'),
       (7,'1761001054','Cliente','Cero Cero Cinco','1987-02-21','Av. 10 de Agosto N10-50','Quito','0990000007',NULL,'carga-inicial');
INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","saldoInicialControl","usuarioCreacion")
VALUES (6,'221761001040','AHORROS',500.00,'2025-01-10',500.00,'carga-inicial'),
       (6,'231761001040','CORRIENTE',500.00,'2025-01-11',500.00,'carga-inicial'),
       (7,'221761001050','AHORROS',150.00,'2025-01-10',150.00,'carga-inicial'),
       (7,'231761001050','CORRIENTE',50.00,'2025-01-11',50.00,'carga-inicial');

SELECT setval(pg_get_serial_sequence('"clientes"','idCliente'), (SELECT max("idCliente") FROM "clientes"));
