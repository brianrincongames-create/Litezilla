# LiteZilla Studio

Editor web de arte en puntos y plantillas de ensamblaje para tableros de clavijas LED circulares.
Interfaz en español, paleta fija de 12 colores y todo el procesamiento de imágenes en el navegador, sin servicios externos.

## Estructura

| Carpeta / archivo | Qué es |
|---|---|
| `sitio/index.html` | La aplicación completa (un solo archivo). **Es lo que se publica.** |
| `sitio/config.js` | **Lo creas tú una sola vez** (ver `config.example.js`) con la URL y la clave pública de Supabase. No viene en los zips, para que al actualizar nunca se sobrescriba. |
| `sitio/_headers` | Encabezados de seguridad y caché para Cloudflare Pages. |
| `supabase/schema.sql` | Tabla de la biblioteca en la nube. Todavía no se usa. |
| `docs/` | Guías paso a paso. |

## Publicación en Cloudflare Pages (conectado a este repositorio)

| Campo en Cloudflare | Valor |
|---|---|
| Production branch | `main` |
| Framework preset | `None` |
| Build command | vacío (o `exit 0`) |
| **Build output directory** | **`sitio`** |
| Root directory | vacío |

Cada vez que cambies archivos en la rama `main`, Cloudflare publica la nueva versión solo.

## Cómo actualizar la app
1. En GitHub, entra a la carpeta `sitio`.
2. **Add file → Upload files** y arrastra **solo** el nuevo `index.html` (reemplaza al anterior). No toques `config.js`.
3. Pulsa **Commit changes**. En aproximadamente un minuto la app queda actualizada.

## Qué no subir nunca a este repositorio
Contraseñas, la contraseña de la base de datos de Supabase ni la clave secreta (`service_role` / `secret`).
La clave pública de Supabase sí puede estar en la app.

Guías: `docs/GUIA-GITHUB-CLOUDFLARE.md` (publicar) y `docs/GUIA-SUPABASE.md` (biblioteca en la nube) y `docs/GUIA-ASSETS.md` (biblioteca de assets e importación).
