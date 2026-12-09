# pausa-tienda

Tema y herramientas de la tienda **Pausa** (Tienda Nube · enjoypausa.com). Mantenido por Hola Marketing.

- `tema/` → tema de Tienda Nube (se sube por FTP).
- `import/` → carga masiva de productos (CSV), fotos y scripts de IA.
- `CLAUDE.md` → manual de trabajo (lo lee Claude Code automáticamente).

## Puesta en marcha (una vez por compu)

1. Instalar Git, Node.js, Python y ImageMagick.
2. Instalar el CLI de Tienda Nube y clonar:
   ```
   git clone https://github.com/holamarketingrrss/pausa-tienda.git
   cd pausa-tienda/tema
   nuvemshop theme ftp setup
   ```
   (Datos FTP: panel de Tienda Nube → Tienda online → Diseño → Opciones avanzadas. Se guardan en `tema/.nuvem`, que **no** se sube al repo.)
3. Si se van a generar fotos: crear `import/.env.local.txt` con `OPENAI_PLATFORM=<key>` (tampoco se sube).
4. Abrir la carpeta `pausa-tienda` en Claude Code. Para tareas del panel: extensión Claude in Chrome + usuario propio de Tienda Nube.

## Flujo diario

`git pull` → cambios en `tema/` → `git commit` + `git push` → `cd tema && nuvemshop theme ftp push -y` → revisar en vivo.
