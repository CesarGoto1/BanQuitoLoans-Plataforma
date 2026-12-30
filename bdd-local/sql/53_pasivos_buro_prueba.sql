-- BanQuito Loans · Core Pasivos: titulares de prueba del Buró AndesScore V1.1 (buro-mock).
-- Cada uno tiene una cuenta de ahorros con USD 5.000 y sin saldos diarios, así que su saldo
-- promedio de 90 días es USD 5.000 (RN-39) y la cuota máxima por liquidez es USD 1.500 (RN-40).
-- Score en el Buró: 1700000001 (835), 1700000002 (884), 1700000003 (571), 1700000004 (534, castigada),
-- 1700000005 (null), 1700000006 (658, castigada), 1700000007 (null), 1799999998 (lento, 5 s),
-- 1799999999 (BUR-503).
-- GRUPO B
-- 28/12/2026

INSERT INTO "clientes" ("cedulaCliente","nombresCliente","apellidosCliente","fechaNacimiento","direccionCliente","ciudadCliente","telefonoCliente","usuarioCreacion")
VALUES ('1700000001','Titular','Buró Score 835','1985-01-10','Av. Prueba 1','Quito','0991000001','carga-inicial'),
       ('1700000002','Titular','Buró Score 884','1985-01-10','Av. Prueba 2','Quito','0991000002','carga-inicial'),
       ('1700000003','Titular','Buró Score 571','1985-01-10','Av. Prueba 3','Quito','0991000003','carga-inicial'),
       ('1700000004','Titular','Buró Castigada 534','1985-01-10','Av. Prueba 4','Quito','0991000004','carga-inicial'),
       ('1700000005','Titular','Buró Sin Historial','1985-01-10','Av. Prueba 5','Quito','0991000005','carga-inicial'),
       ('1700000006','Titular','Buró Castigada 658','1985-01-10','Av. Prueba 6','Quito','0991000006','carga-inicial'),
       ('1700000007','Titular','Buró Retiro Conservación','1985-01-10','Av. Prueba 7','Quito','0991000007','carga-inicial'),
       ('1799999998','Titular','Buró Lento','1985-01-10','Av. Prueba 8','Quito','0991000008','carga-inicial'),
       ('1799999999','Titular','Buró No Disponible','1985-01-10','Av. Prueba 9','Quito','0991000009','carga-inicial');

INSERT INTO "cuentas" ("idCliente","numeroCuenta","tipoCuenta","saldoCuenta","fechaApertura","usuarioCreacion")
SELECT "idCliente", '22' || "cedulaCliente", 'AHORROS', 5000.00, '2025-01-10', 'carga-inicial'
FROM "clientes"
WHERE "cedulaCliente" IN ('1700000001','1700000002','1700000003','1700000004','1700000005',
                          '1700000006','1700000007','1799999998','1799999999');
