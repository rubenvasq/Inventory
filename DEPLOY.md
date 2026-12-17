# Despliegue de la demo en vivo

Arquitectura: **Vercel** (frontend React) → **Render** (API Spring Boot en Docker) → **Neon** (PostgreSQL).
Todo en planes gratuitos. La demo usa el perfil `demo`, que reemplaza el catálogo real por **datos ficticios**
(`backend/src/main/resources/db/demo/V9__demo_data.sql`).

> El servidor gratuito de Render se "duerme" tras unos minutos sin uso: la primera petición puede tardar ~1 minuto.

## 1. Base de datos (Neon)
1. Crea un proyecto en https://neon.tech y copia host, base de datos, usuario y contraseña.
2. Tu `DB_URL` queda así: `jdbc:postgresql://<HOST>/<BASE>?sslmode=require`

## 2. Backend (Render)
1. En https://render.com: **New → Blueprint** y elige este repositorio (usa `render.yaml`).
2. Completa las variables que pide:
   - `DB_URL`, `DB_USERNAME`, `DB_PASSWORD`: los datos de Neon.
   - `ADMIN_PASSWORD`: una contraseña propia (mínimo 8 caracteres, **no** `admin123`). No la publiques.
   - `CORS_ALLOWED_ORIGINS`: la URL del frontend, p. ej. `https://kardex-demo.vercel.app` (puedes corregirla después).
3. Al terminar, verifica `https://<tu-servicio>.onrender.com/actuator/health` → `{"status":"UP"}`.

## 3. Frontend (Vercel)
1. En https://vercel.com: **Add New → Project**, importa el repositorio.
2. **Root Directory:** `frontend`. Framework: Vite.
3. Variable de entorno: `VITE_API_BASE_URL` = `https://<tu-servicio>.onrender.com/api`
4. Despliega. Luego copia la URL de Vercel en `CORS_ALLOWED_ORIGINS` (Render) y redespliega el backend.

## 4. Usuario de demostración
Entra como `admin` (con tu `ADMIN_PASSWORD`) → pestaña **Usuarios** → crea un usuario `demo`
con rol **OPERADOR** y una contraseña de ejemplo. Ese usuario puede registrar movimientos y entregar material,
pero no puede borrar productos ni usuarios, así que es seguro publicarlo en el README.
