# Población de prueba compartida del Buró (AndesScore V1.2, §9.3) — versión v2

Genera las 200.000 personas de prueba que comparten los dos bancos y el Buró, más los 7
titulares fijos del §9.1, y las valida. Solo usa la librería estándar de Python 3 (probado con
3.13).

> Los scripts `*.py` de esta carpeta, `salida/` y los `.zip` no están en git (ver `.gitignore`):
> se comparten por fuera. En el repositorio solo quedan este LEEME y los SQL ya generados
> (`bdd-local/sql/12_identidad_poblacion.sql` y `54_pasivos_poblacion.sql`).

## Uso

```bash
python generar.py      # escribe los archivos en salida/
python validar.py      # revisa salida/; termina con código 1 si encuentra un error
```

Con la misma semilla (20261031), `generar.py` produce siempre los mismos archivos, con las
mismas sumas. La carpeta `salida/` no va a git: los archivos se comparten por fuera, junto con
`SHA256SUMS.txt`. Nadie edita los archivos a mano; para corregir algo se cambia el generador y se
publica una versión nueva.

Para verificar los archivos recibidos:

```bash
cd salida && sha256sum -c SHA256SUMS.txt
```

## Clientes de BanQuito en las bases (Grupo B)

BanQuito carga como clientes a los grupos **SOLO_B** (45.000) y **COMPARTIDA** (5.000). Los 7
titulares fijos ya están en `11_identidad_buro_prueba.sql` y `53_pasivos_buro_prueba.sql`, así
que en total son 50.007. SOLO_A es del otro banco y SOLO_BURO solo existe en el Buró.

```bash
python generar_sql_clientes.py   # lee salida/personas.csv y escribe en ../bdd-local/sql/
```

Escribe dos archivos, que `00_crear.sh` carga al crear la base:

| Archivo | Base | Contenido |
|---|---|---|
| `12_identidad_poblacion.sql` | dbParametrizacionIdentidad | 50.000 usuarios con rol CLIENTE |
| `54_pasivos_poblacion.sql` | dbPasivos | 50.000 clientes, una cuenta de ahorros cada uno (`22` + cédula) y su depósito inicial |

- El script se niega a correr si `personas.csv` no coincide con `SHA256SUMS.txt` o si no hay
  exactamente 50.000 personas de esos dos grupos.
- Con la semilla 20261231 los SQL salen siempre iguales.
- Ciudad según los dos primeros dígitos de la cédula (provincia); dirección y teléfono al azar.
- Saldo de la cuenta entre USD 200 y USD 15.000. Sin saldos diarios, ese saldo es el promedio
  de 90 días (RN-39), así que la capacidad de pago varía entre clientes.
- Apertura entre 2015-01-01 y el corte (2026-10-31), nunca antes de que el cliente cumpla 18.
- Cada archivo corre en una transacción con `ON_ERROR_STOP`: si algo falla, no se carga nada.
- Todas las filas llevan `usuarioCreacion = 'carga-poblacion'`, por si hay que encontrarlas o
  borrarlas.

## Las 100 personas de prueba en buro-mock

```bash
python generar_buro_mock.py   # escribe ../../buro-mock/buro-mock/mappings/30-compartidas-pruebas.json
docker restart buro-mock
```

- Arma la respuesta de cada persona de `compartidas-pruebas.csv` con sus obligaciones de
  `BURO_202610_PRUEBA.txt`, con el mismo formato de los titulares fijos (`resumen` y
  `obligaciones`). Las entidades salen como "Cooperativa Ejemplo" y "Banco Ejemplo".
- Recalcula el score con la fórmula del §2.3 y se detiene si no coincide con `scoreEsperado`.
- Verifica primero las sumas SHA-256 de los dos archivos de `salida/`.

## Archivos generados (v2)

| Archivo | Contenido | Tamaño |
|---|---|---|
| `personas.csv` | 200.007 personas (200.000 generadas + 7 titulares fijos): `tipoIdentificacion`, `identificacion`, `nombres`, `apellidos`, `fechaNacimiento`, `grupo`, `rango` | 15,2 MB |
| `BURO_202610_PRUEBA.txt` | **274.800 obligaciones** de `COOPERATIVA_EJEMPLO` y `BANCO_EJEMPLO`, formato §5.3 | 25,38 MB (límite 50 MB, BUR-PAR-09) |
| `compartidas-pruebas.csv` | 100 personas COMPARTIDA para pruebas (20 por rango), con su `scoreEsperado` | 2 KB |
| `SHA256SUMS.txt` | Suma SHA-256 de los tres archivos | |

Sumas de la v2:

```
396c43e57ee4bb0b57a57a4ba082b5c5c7294cb19864d1fd45f19b44118c71d6  personas.csv
af6d20ff98c5ec21c70b85d3df185457ddae4752ae831548a228faa0ed03df31  BURO_202610_PRUEBA.txt
646bb6066408ce620a793af0295a35e3021355b8bcac52d913f069e71308d490  compartidas-pruebas.csv
```

## Reparto

| Grupo | Personas | EXCELENTE | BUENO | LIMITE | BAJO | CASTIGADO |
|---|---|---|---|---|---|---|
| SOLO_A (35/35/15/10/5 %) | 45.000 | 15.750 | 15.750 | 6.750 | 4.500 | 2.250 |
| SOLO_B (35/35/15/10/5 %) | 45.000 | 15.750 | 15.750 | 6.750 | 4.500 | 2.250 |
| COMPARTIDA (20/30/20/20/10 %) | 5.000 | 1.000 | 1.500 | 1.000 | 1.000 | 500 |
| SOLO_BURO (35/35/15/10/5 %) | 105.000 | 36.750 | 36.750 | 15.750 | 10.500 | 5.250 |
| TITULAR_FIJO (rango FIJO) | 7 | | | | | |

Cada banco carga como clientes sus 45.000 propios, las 5.000 compartidas y los 7 titulares
fijos.

## Obligaciones por persona

| Obligaciones | Personas | Líneas |
|---|---|---|
| 1 | 150.006 | 150.006 |
| 2 | 25.196 | 50.392 |
| 3 | 24.798 | 74.394 |
| Titulares fijos | 7 | 8 |
| **Total** | **200.007** | **274.800** |

El 25 % de cada grupo y rango (elegido al azar con la semilla) tiene 2 o 3 obligaciones, para
los casos de sobreendeudamiento. La primera es la principal: conserva el estado, la mora y el
castigo del rango. Las demás son VIGENTE, sin mora, de la otra entidad (la tercera repite una
entidad con otro número de operación). El saldo se reparte entre todas, así que la deuda total,
la mayor mora y el número de vencidas son los mismos que con una sola obligación y el score no
cambia. En una castigada repartida, `montoCastigado` se mantiene y el saldo queda menor, como si
se hubiera recuperado una parte.

## Cómo se arma cada rango

El score no se escribe: sale de la fórmula del §2.3 con todas las obligaciones de la persona.

| Rango | Obligación principal | Score generado |
|---|---|---|
| EXCELENTE | VIGENTE, sin mora, deuda total hasta 5.049,99 | 800 a 900 |
| BUENO | VIGENTE, sin mora, deuda total de 5.050,00 a 10.049,99 | 700 a 799 |
| LIMITE | VENCIDA, con mora y deuda que restan lo justo | 650 a 699 |
| BAJO | VENCIDA, con más mora o deuda | 220 a 649 |
| CASTIGADO | CASTIGADA de 300,00 a 3.000,00, con 181 a 720 días de mora | 392 a 714 |

BAJO no baja de 220 porque la deuda vencida es una sola: lo máximo que resta la fórmula es
80 + 400 + 200 = 680. CASTIGADO se superpone con otros rangos a propósito: una castigada pequeña
puede dar score de 650 o más, y BanQuito debe rechazarla igual por RN-38.

## Titulares fijos del §9.1

Van al final de los dos archivos y no usan números aleatorios, así que no cambian el resto.

| Cédula | Obligaciones | Score |
|---|---|---|
| 1700000001 | COOPERATIVA_EJEMPLO OP-000045 VIGENTE 2.100,00; BANCO_EJEMPLO OP-000310 TARJETA VIGENTE 1.150,00 | 835 |
| 1700000002 | BANCO_EJEMPLO OP-000411 VIGENTE 800,00 | 884 |
| 1700000003 | COOPERATIVA_EJEMPLO OP-000512 VENCIDA 1.200,00, 45 días | 571 |
| 1700000004 | BANCO_EJEMPLO OP-000102 CASTIGADA 1.800,00, 420 días | 534 |
| 1700000005 | Ninguna (no está en el archivo del Buró) | nulo |
| 1700000006 | BANCO_EJEMPLO OP-000613 VIGENTE 1.000,00; COOPERATIVA_EJEMPLO OP-000614 CASTIGADA 600,00 | 658 |
| 1700000007 | COOPERATIVA_EJEMPLO OP-000715 CANCELADA, extinguida el 2022-01-10 (fuera de la ventana de 24 meses) | nulo |

Sus nombres y fecha de nacimiento son los mismos que ya tiene BanQuito en
`bdd-local/sql/53_pasivos_buro_prueba.sql`. De 1700000002 a 1700000007 no tienen un dígito
verificador válido: están fijadas por la especificación y el validador las exime solo a ellas.
Ningún servicio de BanQuito valida el dígito verificador (solo exigen 10 dígitos), así que no las
rechaza.

## Qué revisa `validar.py`

- Cédulas: 10 dígitos, provincia 01 a 24, tercer dígito menor a 6, dígito verificador
  (módulo 10), sin repetir y sin usar las reservadas. Los 7 titulares fijos están exentos del
  dígito verificador y deben estar los 7.
- Conteos exactos por grupo y rango, y 20 por rango en la lista de pruebas (todas COMPARTIDA).
- Archivo del Buró: UTF-8 sin BOM, saltos de línea LF, menos de 50 MB, 12 campos por línea,
  estados, tipos, fechas y montos válidos, reglas de cada estado (§5.3 de la V1.2) y números de
  operación sin repetir por entidad.
- Entre 24 % y 26 % de cada rango con 2 o 3 obligaciones, y de al menos dos entidades.
- Score de cada persona recalculado con la fórmula del §2.3 sobre todas sus obligaciones, dentro
  de su rango. Una CANCELADA no resta y solo cuenta si se extinguió dentro de los últimos 24
  meses (BUR-RN-04). Sin obligaciones en la ventana, el score es nulo.
- Score exacto de los 7 titulares fijos.
- `scoreEsperado` de la lista de pruebas igual al calculado.
- Sumas SHA-256.

## Versiones

| Versión | Cambios |
|---|---|
| v1 | 200.000 personas, una obligación cada una, el mismo reparto de rangos para todos los grupos. |
| v2 | Reparto 35/35/15/10/5 % para los grupos no compartidos; 25 % con 2 o 3 obligaciones; los 7 titulares fijos del §9.1 (grupo TITULAR_FIJO). |
