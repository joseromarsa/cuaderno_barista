# Cuaderno del barista (PWA)

Archivos: index.html, sw.js, manifest.webmanifest, icon-192.png, icon-512.png, icon-512-maskable.png.
Súbelos juntos, en la misma carpeta, a un hosting con HTTPS (los service workers lo exigen):

- GitHub Pages: crea un repositorio, sube los archivos, Settings > Pages > Deploy from branch.
- Netlify: arrastra la carpeta a https://app.netlify.com/drop
- Cloudflare Pages o Vercel también sirven.

Instalar: abre la URL en el celular (Chrome en Android: menú > Instalar app; Safari en iPhone: Compartir > Añadir a pantalla de inicio).
Datos: se guardan en IndexedDB de ese dispositivo. Usa "Descargar copia (JSON)" para respaldar o pasar datos a otro dispositivo con "Importar copia".
Al cambiar index.html, sube también sw.js con V = "cuaderno-barista-v2" (o superior) para que los dispositivos se actualicen.
