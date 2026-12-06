# Guía: GitHub + Cloudflare Pages (sin usar la terminal)

La idea: guardas los archivos en **GitHub** y **Cloudflare** los publica solo cada vez que cambian.
Todo se puede hacer desde el navegador. Unos 15 minutos.

## Paso 1 — Cuenta de GitHub
1. Entra a **github.com** y pulsa **Sign up**.
2. Crea tu usuario con tu correo y confirma el correo.

## Paso 2 — Crear el repositorio (la "carpeta" en GitHub)
1. Entra a **github.com/new** (o pulsa **New** en tu página de inicio).
2. **Repository name:** `litezilla`.
3. **Public** o **Private**:
   - *Private*: solo tú ves el código. Cloudflare puede leerlo igual si le das permiso.
   - *Public*: cualquiera puede ver el código.
4. **No marques** "Add a README", ni `.gitignore`, ni licencia. Ya vienen en los archivos.
5. Pulsa **Create repository**.

## Paso 3 — Subir los archivos
1. Descomprime `litezilla-repo.zip` en tu computador.
2. En la página del repositorio recién creado, pulsa el enlace **uploading an existing file**.
3. Abre la carpeta descomprimida y arrastra **su contenido** a la página: las carpetas `sitio`, `supabase`, `docs` y el archivo `README.md`. No arrastres el `.zip`: GitHub no lo descomprime.
4. En **Commit changes**, escribe "Primera versión" y pulsa **Commit changes**.
5. Comprueba que en el repositorio se vean las carpetas `sitio`, `supabase`, `docs` y el `README.md`, y que dentro de `sitio` estén `index.html` y `_headers`.

El archivo `.gitignore` es opcional si subes desde el navegador. Si tu sistema lo oculta, no pasa nada.

## Paso 4 — Conectar Cloudflare con GitHub
1. Entra al panel de Cloudflare y abre **Workers & Pages**.
2. Pulsa **Create application** y abre la pestaña **Pages**.
3. Elige **Import an existing Git repository**.
4. Conecta tu cuenta de GitHub y pulsa **Install & Authorize**. Te recomiendo elegir **Only select repositories** y marcar solo `litezilla`.
5. Elige el repositorio `litezilla` y pulsa **Begin setup**.
6. En **Set up builds and deployments**, escribe estos valores:

| Campo | Valor |
|---|---|
| Project name | `litezilla` (será `litezilla.pages.dev`) |
| Production branch | `main` |
| Framework preset | `None` |
| Build command | vacío (o `exit 0`) |
| **Build output directory** | **`sitio`** |
| Root directory | vacío |

7. Pulsa **Save and Deploy**.
8. Espera a que termine (suele tardar un par de minutos) y abre `https://litezilla.pages.dev`.

El nombre exacto de algunos botones puede variar un poco según cuándo entres. La idea es la misma.

> **Importante:** si antes creaste un proyecto subiendo archivos arrastrando (*Direct Upload*), ese no se puede convertir a Git. Crea uno nuevo con los pasos de arriba y borra el viejo.

## Cómo actualizar la app
1. Te paso un `index.html` nuevo.
2. En GitHub abre la carpeta `sitio`.
3. Pulsa **Add file → Upload files** y arrastra el nuevo `index.html`. Reemplaza al anterior.
4. Pulsa **Commit changes**.
   **Sube solo `index.html`.** Si sueltas toda la carpeta, podrías pisar tu `config.js`.
5. Cloudflare detecta el cambio y publica la nueva versión en aproximadamente un minuto. Puedes verlo en **Deployments** dentro del proyecto.
6. Si ves la versión vieja, recarga con **Ctrl + F5**.

## Si algo sale mal
- En Cloudflare, abre **Deployments**, elige un despliegue anterior y usa **Rollback** para volver a él.
- En GitHub, cada cambio queda en el historial (**Commits**), y puedes volver atrás.

## Qué no subir nunca
- La contraseña de la base de datos de Supabase.
- La clave secreta de Supabase (`service_role` o `secret`).
- Contraseñas de cualquier tipo.

La clave **pública** de Supabase sí puede ir en la app. Si el repositorio es público, cualquiera la verá, y está bien: la seguridad la dan las reglas de la base de datos.

## Problemas comunes
- **Error 404 en `litezilla.pages.dev`:** casi siempre el *Build output directory* está mal. Debe ser `sitio`, y `index.html` debe estar directamente dentro de esa carpeta.
- **El despliegue falla:** revisa que *Build command* esté vacío o sea `exit 0`.
- **No aparece mi repositorio en Cloudflare:** en GitHub, entra a **Settings → Applications**, abre la aplicación de Cloudflare y dale acceso al repositorio `litezilla`.
- **Subí el `.zip` y no pasa nada:** hay que subir el contenido descomprimido, no el zip.

## Límites gratuitos
- 500 despliegues al mes en el plan gratuito de Cloudflare. Cada cambio que subas es uno.
- GitHub gratuito alcanza de sobra para este proyecto, que pesa unos 75 KB.
- Subiendo desde el navegador, GitHub limita cuántos archivos se pueden subir de una vez. Este proyecto tiene solo 7, así que no hay problema.

## Ramas de prueba (opcional)
Más adelante, si creas una rama distinta de `main` en GitHub, Cloudflare publica una dirección de vista previa para probar cambios antes de que lleguen a la versión principal.
