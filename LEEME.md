# Cuaderno del barista (PWA con base de datos)

Archivos: index.html, sw.js, manifest.webmanifest, config.js, supabase-setup.sql, iconos PNG.

## 1. Crear la base de datos (Supabase, plan gratuito)
1. Crea una cuenta en https://supabase.com y pulsa New project (elige nombre, contraseña de base de datos y región cercana).
2. En el proyecto: SQL Editor > New query. Pega todo el contenido de supabase-setup.sql y pulsa Run.
   Crea las tablas brews y coffees con seguridad por fila: cada usuario solo ve sus propios datos.
3. Authentication > Sign In / Providers > Email: para uso personal, desactiva "Confirm email" (así puedes crear tu cuenta y entrar al instante).
4. Abre el botón Connect (arriba en el proyecto): muestra el Project URL y la clave pública (publishable key, empieza por sb_publishable_). También están en Project Settings > API Keys. Si tu panel aún muestra la clave "anon public" (eyJ...), también sirve. Nunca uses la secret ni la service_role.

## 2. Conectar la app
Abre config.js y pega los dos valores entre las comillas:

    window.CAFE_CONFIG = { url: "https://xxxx.supabase.co", key: "eyJ..." };

La clave anon es pública por diseño; la protección real son las políticas de seguridad del paso 1.2. NUNCA pegues la clave "service_role".

## 3. Publicar
Sube todos los archivos juntos a GitHub Pages o Netlify (HTTPS obligatorio). Abre la URL, ve a la pestaña Cuenta, crea tu cuenta y entra. Repite en tu otro dispositivo con el mismo correo y contraseña.

## Cómo funciona
- Los datos se guardan primero en el dispositivo (funciona sin conexión) y se sincronizan con Supabase al guardar, al abrir la app y al volver la conexión.
- Si dos dispositivos cambian la misma prueba, gana la modificación más reciente.
- Cerrar sesión no borra los datos locales.
- Los datos ya registrados en la versión anterior se suben solos la primera vez que inicies sesión (si estás en la misma URL).
- "Descargar copia (JSON)" sigue disponible como respaldo.
- Al cambiar archivos de la app, sube también sw.js con otra versión (cuaderno-barista-v5, etc.).

## Ajustes en Supabase para uso personal (solo Marilin)
La app ya no tiene botón "Crear cuenta". La cuenta de Marilin se crea desde Supabase:
1. Authentication > Users > Add user > Create new user: correo y contraseña de Marilin, con "Auto Confirm User" marcado.
2. Authentication > Sign In / Providers (o "Settings"): desactiva "Allow new users to sign up" para que nadie más pueda registrarse.
3. No hay que volver a ejecutar supabase-setup.sql: la estructura de tablas no cambió.
Los datos de prueba hechos con otra cuenta quedan separados; Marilin empieza limpia con la suya.

## Para actualizar GitHub
Sube todos los archivos del zip (reemplazan a los anteriores). Conserva tu config.js ya completado: si lo subes de nuevo, vuelve a pegar tu URL y clave.


## Novedades de esta versión (v5)
- Calculadora de receta con tres entradas (gramos de café, ml de agua y número de tazas), tazas estándar de 150–200 ml e intensidad orientativa.
- Favoritos con estrella y filtro de pruebas favoritas.
- Sugerencias orientativas después de cada prueba, registradas junto con el ajuste aplicado y exportadas al copiar para Excel.
- Mensajes breves y recordatorios del día 14 de cada mes y del aniversario del 14 de diciembre.

Nota: el ZIP original no incluye el manual de barista mencionado. Por eso, la calculadora y las sugerencias de esta versión se presentan como orientaciones iniciales (incluida la zona de extracción 18–22% que ya mostraba la app), no como reglas atribuidas a ese manual. Cuando se incorpore el manual, se podrán ajustar los rangos y la matriz de causas/efectos a su contenido exacto.
