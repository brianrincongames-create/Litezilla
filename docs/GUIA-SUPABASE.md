# Guía: biblioteca en la nube con Supabase (solo para ti)

La app ya trae el código listo. Falta crear tu proyecto en Supabase y pegar dos datos en `sitio/config.js`.
Mientras `config.js` esté vacío, la app funciona como siempre, con la biblioteca guardada en el navegador.

## Cómo se comporta
- La biblioteca queda **protegida con tu cuenta** (correo y contraseña). Nadie más ve tus diseños.
- Al iniciar sesión, **tus diseños locales se suben solos** a la nube.
- Al guardar, se guarda en la nube y también en una copia local del navegador.
- Si no hay conexión, **sigues trabajando** con la copia local. Los diseños que no se pudieron subir quedan marcados como "solo local" y se suben cuando vuelva la conexión.
- **Avisos discretos:**
  - Un **punto de color** arriba a la derecha: verde = conectada, gris = sin iniciar sesión, ámbar = sin conexión. Pulsarlo muestra un mensaje breve.
  - Un mensaje pequeño abajo que desaparece solo, únicamente cuando algo falla.
  - En la ventana de la biblioteca, cada diseño muestra ☁ si ya está en la nube.

## Paso 1 — Crear la cuenta y el proyecto
1. Entra a **supabase.com** y crea una cuenta (con GitHub o con tu correo).
2. Pulsa **New project** y completa:
   - **Name:** `litezilla`.
   - **Database password:** una contraseña larga. Guárdala en un gestor de contraseñas. No la pegues en la app ni en GitHub.
   - **Region:** la más cercana a ti.
   - Plan **Free**.
3. Espera uno o dos minutos a que se cree.

## Paso 2 — Crear la tabla
1. En el menú de la izquierda abre **SQL Editor** y pulsa **New query**.
2. Abre `supabase/schema.sql`, copia todo el contenido, pégalo y pulsa **Run**.
3. Debe decir que se ejecutó con éxito. Eso crea la tabla `designs` y las reglas de seguridad.

## Paso 3 — Crear tu usuario y cerrar el registro
1. Ve a **Authentication → Users** y pulsa **Add user**. Elige la opción de crear un usuario nuevo con correo y contraseña.
2. Escribe **tu correo** y **una contraseña** (no la misma que la de la base de datos). Si ves una casilla para confirmar el usuario automáticamente (por ejemplo, **Auto Confirm User**), márcala.
3. Ve a **Authentication → Configuration → Sign In / Providers**, abre **Email** y **desactiva "Allow new users to sign up"**. Así nadie más puede crear cuentas. Solo existirá la tuya.

Los nombres exactos de los botones pueden variar un poco según cuándo entres.

## Paso 4 — Copiar los dos datos
1. **URL del proyecto:** **Project Settings → Integrations → Data API**, campo **API URL**. Se ve como `https://abcdxyz.supabase.co`.
2. **Clave pública:** **Configuration → API Keys** y copia la **publishable key**. Empieza por `sb_publishable_`. Si tu proyecto es más antiguo, puede llamarse `anon`.

No uses la clave **secreta** (`secret` / `service_role`).

## Paso 5 — Poner los dos datos en la app (una sola vez para todos tus dispositivos)
La URL y la clave pública se guardan **en el sitio**, no en cada navegador. Así cualquier navegador o dispositivo que abra la app ya sabe a qué proyecto conectarse, y solo te pide el correo y la contraseña.

1. En GitHub abre la carpeta `sitio`.
2. Pulsa **Add file → Create new file**.
3. En el nombre escribe exactamente `config.js`.
4. Pega esto, cambiando los dos valores por los tuyos:

```js
window.LITEZILLA_CONFIG = {
  supabaseUrl: "https://abcdxyz.supabase.co",
  supabaseKey: "sb_publishable_..."
};
```

5. Pulsa **Commit changes**. En aproximadamente un minuto Cloudflare publica la app ya conectada.

**Importante:** `config.js` no viene dentro de los zips que te entrego, y no hay que subirlo cada vez que se actualice la app. Al actualizar, sube solo `index.html`. Así tus datos nunca se sobrescriben.

Si prefieres, mándame la URL y la clave pública (son públicas, no secretas) y te preparo el archivo `config.js` ya listo para subir.

## Plan B: conectar desde la app (solo ese navegador)
Solo si no puedes crear `config.js`: abre **Archivo → Biblioteca**. Mientras no haya nube conectada, verás el mensaje "Los assets se guardan solo en este navegador" y el botón **Conectar con la nube…**. Pégale la URL y la clave pública, pulsa **Guardar y conectar**, y la app se recarga con el inicio de sesión disponible.
- Esto guarda los datos **solo en ese navegador**. En otro dispositivo habría que repetirlo.
- Para quitarlo, pulsa **Quitar conexión de este navegador**.
- Si `config.js` tiene valores, esos tienen prioridad.

## Cómo saber si la nube está conectada
Arriba a la derecha hay un **punto**: vacío = nube sin conectar (todo queda solo en este navegador), gris = falta iniciar sesión, verde = conectada, ámbar = sin conexión. Al pulsarlo se abre la biblioteca, donde verás el estado y el formulario para iniciar sesión.

## Paso 6 — Usarla
1. Abre la app y ve a **Archivo → Biblioteca**.
2. Escribe el correo y la contraseña del Paso 3 y pulsa **Entrar**.
3. Tus diseños locales aparecen con ☁ cuando terminan de subirse.
4. Para cerrar sesión en ese navegador, pulsa **Salir de la nube**. La copia local se conserva.

La sesión queda guardada en ese navegador. En otro dispositivo tendrás que entrar de nuevo con tu correo y contraseña.

## Si el punto se pone ámbar
Significa que la app no pudo comunicarse con Supabase. Las causas más comunes:
- **El proyecto está en pausa.** Los proyectos gratuitos se pausan tras una semana sin actividad. Entra al panel de Supabase y reactívalo con **Restore project**. No se pierden los datos. Usar la biblioteca con regularidad ayuda, pero no tengo confirmado exactamente qué cuenta como actividad.
- **La URL está mal escrita.** Debe empezar por `https://`, terminar en `.supabase.co` y no llevar nada después.
- **No hay internet.** Cuando vuelva, los diseños pendientes se suben solos al abrir la biblioteca.

## Otros problemas
- **"Correo o contraseña incorrectos":** revisa que el usuario exista en **Authentication → Users** y que esté confirmado.
- **Se queda gris aunque pusiste los datos:** puede ser caché. Recarga con **Ctrl + F5** y comprueba que `config.js` tiene los valores guardados.
- **Los diseños no se guardan en la nube:** comprueba que ejecutaste `schema.sql` en el Paso 2.

## Seguridad
- La clave pública está pensada para ir dentro de la app, aunque cualquiera pueda verla. Lo que protege tus diseños son las **reglas de seguridad por filas (RLS)** de `schema.sql`: cada cuenta solo accede a sus propios diseños.
- **Nunca pongas** en `config.js` ni en GitHub: la contraseña de la base de datos, la clave `secret` / `service_role` ni la contraseña de tu cuenta.
- Haz de vez en cuando **Archivo → Guardar** de tus diseños importantes, para tener una copia propia en tu computador.

## Límites gratuitos (revisados al preparar esta guía)
- 2 proyectos activos y 500 MB de base de datos. Un diseño de 64×26 ocupa unos 2 KB, así que caben decenas de miles.
- La pausa por inactividad de una semana, ya descrita.
