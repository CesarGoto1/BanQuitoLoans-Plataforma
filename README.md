# Plataforma BanQuitoLoans

Todo el sistema en contenedores: gateway **Kong** (con su interfaz gráfica **Kong Manager**),
los microservicios y el **frontend único**.

```
Navegador ──► frontend (nginx :8080) ──/api──► Kong :8000 ──► identidad, originacion, cartera,
                                                              recaudacion, contabilidad, reportes,
                                                              parametrizacion, rag
```

| Qué | URL |
|---|---|
| Frontend único | http://localhost:8080 (en desarrollo: http://localhost:5200) |
| Kong proxy | http://localhost:8000 |
| Kong Admin API | http://localhost:8001 |
| **Kong Manager (GUI)** | http://localhost:8002 |

## Levantar todo

```powershell
cd plataforma
docker compose up -d --build   # un solo comando: bases, Kong con rutas, parámetros, microservicios y frontend
```

Las bases de datos locales están en el contenedor `bd-banquito` (puerto 5440 desde Windows, usuario `postgres`, clave `123`).
Se crean solas la primera vez con `bdd-local/`: scripts de cada equipo + los V3 del curso para Cartera, Salud y Pasivos,
más clientes con cuentas de demostración en Core Pasivos. Para volver a crearlas: `docker compose down -v` (borra los datos).

`kong-rutas` registra en Kong los servicios, las rutas y CORS en cada arranque (script `kong/configurar-rutas.sh`), y `datos-parametros` carga PAR-01..PAR-21 y los tramos. El `.env` es opcional: sin él se usan los valores de `.env.example`.
Después se ven y se editan en Kong Manager → *Gateway Services* / *Routes* / *Plugins*.
Si cambias algo en la GUI, pásalo también al script: al reiniciar se vuelve a aplicar.

Para levantar solo Kong: `docker compose up -d kong`.

## Frontend en desarrollo

```powershell
cd frontend-banquito
copy .env.example .env
npm install
npm run dev                 # http://localhost:5200, /api va a Kong :8000
```

Estructura: `src/compartido` (login, sesión, layouts, chatbot) y `src/modulos/<microservicio>`.
Para agregar las pantallas de otro equipo: copia sus páginas a `src/modulos/<nombre>`, agrega la ruta
en `src/App.jsx` y la opción del menú en `LayoutCliente.jsx` o `LayoutAnalista.jsx`.
El chatbot del RAG está en `LayoutCliente.jsx`, así sale en todas las pantallas de cliente.
Usa el mismo login: el RAG valida la cédula contra Identidad y Acceso (`POST /api/rag/sesiones/identidad`).

## Pasar a la nube (Azure)

1. Bases de datos: en `.env` cambia `DB_URL_*`, `DB_USER`, `DB_PASSWORD*` a tu Azure Database for PostgreSQL
   (`...postgres.database.azure.com:5432/<bd>?sslmode=require`). Para el RAG habilita la extensión `vector`.
2. Kong: apunta `KONG_PG_HOST/USER/PASSWORD` a una BD `kong` en Azure y pon `KONG_PG_SSL=on`
   (o deja el contenedor `kong-db`).
3. Si los contenedores no se llaman igual que aquí, corre el script con `URL_<SERVICIO>` apuntando a cada uno.
4. Pon en `CORS_ORIGENES` el dominio público del frontend.
