# Rucurrú! — cómo subirlo a internet

Esta carpeta es el juego completo. Son ficheros normales: no hay que instalar nada ni compilar nada.

| Fichero | Para qué sirve |
|---|---|
| `index.html` | El juego |
| `config.js` | La dirección y la clave de tu Supabase (**aquí pegas la clave**) |
| `ranking.html` | El ranking del reto del día, para verlo suelto o meterlo en cagando |
| `supabase.sql` | Crea la tabla del ranking en Supabase |
| `manifest.webmanifest`, `sw.js` | Para que se pueda instalar en el móvil y jugar sin conexión |
| `icon-192.png`, `icon-512.png`, `apple-touch-icon.png` | Iconos del juego instalado |
| `og.png` | La imagen que sale al compartir el enlace por WhatsApp, Telegram, etc. |
| `rucurru.png` | El icono 512×512 para el post-it de cagando |

---

## Paso 1 · Crear la tabla del ranking en Supabase

1. Entra en [supabase.com](https://supabase.com) y abre el proyecto **xogos**.
2. En el menú de la izquierda, pulsa **SQL Editor**.
3. Pulsa **New query** (arriba).
4. Abre el fichero `supabase.sql` con el Bloc de notas, selecciona todo (Ctrl+A), cópialo (Ctrl+C) y pégalo en el editor de Supabase (Ctrl+V).
5. Pulsa **Run** (abajo a la derecha). Debe salir *Success. No rows returned*.

Se crea una tabla llamada `ruc_reto`. Cualquiera puede leer el ranking y enviar su puntuación, pero solo una vez por móvil y día, con nombres de 16 letras como mucho y sin poder borrar ni cambiar nada.

## Paso 2 · La clave en `config.js`

**Ya está puesta** (la clave publishable del proyecto `xogos`). Solo tendrías que tocarla si algún día cambias de clave.

1. En Supabase, en el proyecto **xogos**, ve a **Project Settings** (la rueda dentada, abajo a la izquierda) → **API Keys**.
2. Copia la clave **anon / public** (si te salen las nuevas, la **publishable**, que empieza por `sb_publishable_`). Es la misma que ya usas en tus otros juegos.
3. Abre `config.js` con el Bloc de notas y pégala entre las comillas de `key`, así:

   ```js
   key: 'aquí-va-la-clave'
   ```

4. Guarda el fichero.

Esa clave es pública a propósito: lo que protege los datos son las reglas del paso 1. **Nunca** pegues la clave `service_role` ni la `secret`.

Si no pegas la clave, el juego funciona igual, pero sin ranking (el botón de Ranking no aparece).

## Paso 3 · Subirlo a GitHub

1. Entra en [github.com](https://github.com), pulsa el **+** de arriba a la derecha → **New repository**.
2. Nombre: `rucurru`. Déjalo en **Public** y pulsa **Create repository**.
3. En la página que aparece, pulsa el enlace **uploading an existing file**.
4. Arrastra **todos los ficheros de esta carpeta** (no la carpeta, sino lo que hay dentro) a la ventana.
5. Abajo, pulsa **Commit changes**.

## Paso 4 · Publicarlo en Vercel

1. Entra en [vercel.com](https://vercel.com) y pulsa **Add New…** → **Project**.
2. Busca `rucurru` en la lista de repositorios de GitHub y pulsa **Import**.
3. En *Framework Preset* deja **Other**. No toques nada más.
4. Pulsa **Deploy** y espera unos segundos.
5. Para que la dirección sea bonita: entra en el proyecto → **Settings** → **Domains**, edita el dominio que te puso y cámbialo por `rucurru.vercel.app` (si está libre).

Listo: el juego estará en **https://rucurru.vercel.app** y el ranking en **https://rucurru.vercel.app/ranking.html**.

## Número de versión

Abajo del menú, junto a «by ancho», sale la versión que tienes abierta (por ejemplo **v1.1.0**). Así sabes si en Vercel está la última.

Además, el juego mira si en Vercel hay una versión más nueva que la que tienes abierta. Si la hay, aparece en el menú un botón amarillo **«Hai unha versión nova · Actualizar»**: al tocarlo se descarga y se recarga.

Cada vez que yo te pase una versión nueva, el número ya vendrá cambiado en los dos sitios donde está:
- `index.html` → `const APP_VERSION='1.1.0';`
- `version.js` → `self.RUCURRU_VERSION = '1.1.0';`

Si algún día lo cambias tú a mano, pon el mismo número en los dos.

## Cuando quieras cambiar algo

Sube a GitHub el fichero nuevo con el mismo nombre (en el repositorio: **Add file** → **Upload files**, arrastrar, **Commit changes**). Vercel lo publica solo en unos segundos.

Si cambias `index.html` y en el móvil instalado sigue saliendo la versión vieja, ciérralo del todo y vuelve a abrirlo dos veces: la primera descarga la versión nueva y la segunda la usa.

## Para cagando

- **Icono:** `rucurru.png`
- **Color del post-it:** `#76589A` (violeta del cuello de la paloma)
- **Subdominio:** `rucurru`
- **Ranking:** `https://rucurru.vercel.app/ranking.html`, con los parámetros de siempre:
  - `lang` = `gl`, `es`, `ca` o `eu` (si no se pone, usa el idioma que eligió la persona en el juego, y si no, gallego)
  - `n` = cuántos puestos enseñar (por defecto 10)
  - `p` = `hoxe` u `onte`, o una fecha como `2026-12-24`
  - `v` se ignora
