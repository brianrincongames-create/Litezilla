# Supabase: qué es y cómo prepararlo (para después)

No hace falta nada de esto para publicar la app en Cloudflare. Es la guía para cuando quieras una biblioteca compartida.

## Qué es y para qué lo usaríamos
Supabase es un servicio que te da una **base de datos en internet** (Postgres) y un sistema de **inicio de sesión**, con plan gratuito. En LiteZilla lo usaríamos para:

1. **Biblioteca en la nube:** que tus diseños estén disponibles en cualquier dispositivo, no solo en un navegador.
2. **Inicio de sesión** (opcional): que cada persona vea solo sus diseños.
3. **Paquete de ejemplo público:** diseños que ven todos, como el corazón, la carita y la estrella.

La app seguiría alojada en Cloudflare. Supabase solo guardaría los datos.

## Límites del plan gratuito (revisados hoy)
- 2 proyectos activos, con una base de datos de 500 MB cada uno. Un diseño de 64×26 ocupa unos 2 KB, así que caben decenas de miles.
- 50.000 usuarios activos al mes, 5 GB de transferencia al mes y 1 GB de archivos.
- **Un proyecto gratuito se pausa tras 1 semana sin actividad.** Si nadie usa la biblioteca durante una semana, la biblioteca dejará de responder hasta que entres al panel y lo reactives. No se pierden los datos. Es el límite que más conviene tener presente.
- El plan Pro ($25 al mes) quita la pausa. Solo lo necesitarías si mucha gente depende de la biblioteca.

## Qué puedes ir preparando tú
1. Entra a **supabase.com** y crea una cuenta (con GitHub o con tu correo).
2. Pulsa **New project** y completa:
   - **Nombre:** `litezilla`.
   - **Database password:** una contraseña larga. Guárdala en un gestor de contraseñas; no la compartas conmigo ni la pongas en la app.
   - **Region:** la más cercana a quienes usarán la app.
   - Plan **Free**.
3. Espera uno o dos minutos a que se cree el proyecto.
4. Ve a **SQL Editor → New query**, pega el contenido de `supabase/schema.sql` y pulsa **Run**. Eso crea la tabla `designs` y las reglas de seguridad.
5. Ve a **Project Settings → API** y anota estos dos datos:
   - **Project URL** (algo como `https://xxxx.supabase.co`).
   - La **clave pública**. Puede llamarse `anon` o `publishable`.

## Qué me tienes que pasar después
Solo la **Project URL** y la **clave pública**. Ambas están pensadas para estar visibles dentro de la app, así que no es un secreto.

**Nunca me pases ni pongas en la app** la clave **secreta** (`service_role` o `secret`) ni la contraseña de la base de datos. Esas dan control total.

## Cómo se protege la información
La clave pública la puede ver cualquiera que abra la app. Lo que protege los datos son las **reglas de seguridad por filas (RLS)** del archivo `schema.sql`:
- Cada persona solo puede ver, crear, editar y borrar sus propios diseños.
- Los diseños públicos solo se marcan como públicos desde tu panel de Supabase.
- Nadie puede crear diseños públicos desde la app.

## Qué haré yo cuando me pases los datos
1. Conectar el botón **Biblioteca** a Supabase: guardar, buscar, abrir y borrar.
2. Añadir el inicio de sesión (enlace por correo, o Google si lo prefieres).
3. Cargar el paquete de ejemplo desde la base de datos.
4. Mantener la biblioteca local como respaldo si no hay conexión.
5. Probarlo todo antes de que lo subas a GitHub, para que Cloudflare lo publique.

Al activar el inicio de sesión tendrás que agregar la dirección de tu app (`https://TU-PROYECTO.pages.dev`) en Supabase, en **Authentication → URL Configuration**. Te diré exactamente dónde cuando llegue ese paso.

## Decisiones que conviene pensar antes
- ¿La biblioteca es solo para ti, o para varias personas con su propia cuenta?
- ¿Quieres que la gente pueda compartirse diseños entre sí, o solo tener el paquete público que tú publiques?
- ¿Te importa la pausa de una semana sin uso, o prefieres que la app avise cuando no pueda conectarse?
