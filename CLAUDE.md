# Pausa · Tienda Nube (enjoypausa.com) — manual para Claude

Leé esto entero antes de tocar nada. Resume cómo trabajamos la tienda de Pausa hasta hoy (dic-2026).
Hablá siempre en español rioplatense ("vos"), explicá los términos técnicos en simple: quien te usa no es programador/a senior.

## Quiénes son

- **Pausa**: marca de skincare (crema hidratante multipropósito, próximamente protector solar) + cápsulas de productos intervenidos a mano. Dueña: **Sofi** (Sofía). Ella pide los cambios.
- **Hola Marketing** (agencia): **Daro** e **Yvette** (Yvi) mantienen la web.
- **Dónde pide Sofi las cosas**: Google Doc **"Informe Mensual ( Agenda )"** (pestaña *Website*, textos de productos, pendientes) + el grupo de WhatsApp "Sitio Web PAUSA" (a veces manda videos con pedidos: transcribilos y leé TODO antes de actuar). Ante la duda, basate siempre en lo que pidió Sofi en esos documentos.

## Estructura del repo

```
tema/      → el tema de Tienda Nube ("Recife" personalizado). Es lo que se sube por FTP.
import/    → CSVs de carga masiva + scripts que los generan + fotos generadas + scripts de IA.
CLAUDE.md  → este manual.
```

- La tienda: `https://www.enjoypausa.com` · panel: `https://pausa24.mitiendanube.com/admin`
- Credenciales que **NO** están en el repo (cada persona las configura en su compu):
  - `tema/.nuvem` → datos FTP, lo crea `nuvemshop theme ftp setup`.
  - `import/.env.local.txt` → `OPENAI_PLATFORM=<key de OpenAI>` para generar fotos.
- Nunca escribas contraseñas, keys o tokens en el chat, en commits ni en archivos versionados.

## Flujo de trabajo (importante: somos dos personas)

El FTP **no sabe quién cambió qué**: el último que sube pisa al otro. Siempre:

1. `git pull` antes de empezar.
2. Hacer los cambios en `tema/`.
3. `git add` + `git commit` + `git push` a GitHub.
4. Recién ahí subir a la tienda: `cd tema && nuvemshop theme ftp push -y`.
5. Verificar en vivo (`https://www.enjoypausa.com/?x=algo` para esquivar caché).

Reglas:
- **Nunca** `nuvemshop theme ftp pull` dentro de `tema/` con cambios sin subir: pisa el trabajo local (ya pasó). Si necesitás comparar con lo que está online, hacé el pull en una carpeta aparte (copiando `.nuvem`) y compará con `diff -rq`.
- Nunca editar el tema desde el editor de código del panel de Tienda Nube (se pierde en el próximo push).
- Subir a producción es publicar: confirmá con quien te usa antes de hacer el `ftp push`.
- El push sube todo lo que haya dentro de `tema/` (incluso archivos sueltos): no dejes ahí archivos que no sean del tema.

## Qué es código y qué es panel

- **Carrusel de banners de arriba (hero)**: es un **widget de Tienda Nube**, se carga a mano en el panel (Diseño). **No lo programes**. Banners: 2560×700 desktop, 1080×1440 mobile, en WebP comprimido (~100-200 KB).
- **Menú, categorías, productos, stock, cupones, envío gratis**: se manejan en el **panel**, no en el tema.
- **Secciones custom de la home** (en `tema/snipplets/home/` y `tema/templates/home.tpl`):
  - `home-pausa-products.tpl` → carrusel **"Nuestros productos"** (#psc27). Las tarjetas salen de una lista `pausa_kit_defs` (categoría + texto del nombre). Cada tarjeta aparece sola si el producto existe, está visible y `available`. Para sumar un producto: agregar una línea en esa lista.
  - `home-pausa-cta.tpl` → banner de la crema (fade de `images/home-crema-1..3.webp`).
  - `home-pausa-cta-capsula.tpl` → banner **"Cápsula Summer 2027"** (fade de `images/cta-summer-*.webp`, link a la categoría).
  - `home-promo-popup.tpl` → **popup** (botón 🎁): banners de las cápsulas (`images/popup-*.webp`) + accesorios **que tengan foto real**. Sofi lo pidió en la Agenda ("pop up que salga ofreciendo" accesorios).
  - `home-pausa-faq.tpl`, `home-pausa-reviews.tpl` (reseñas hardcodeadas), `home-pausa-benefits.tpl`, `home-pausa-ugc.tpl`, `home-pausa-comparison.tpl`.
  - Estilos custom: `tema/static/css/style-async.scss` (al final).
- `tema/snipplets/product/product-variants.tpl`:
  - Botón **"Protector solar · Próximamente"** bloqueado (bloque marcado con comentario). Cuando ingrese el protector, borrar ese bloque.
  - Script al final que pone en cada miniatura de "Diseño" la foto de su variante.
- Imágenes estáticas: `tema/static/images/` → en Twig se usan como `{{ 'images/archivo.webp' | static_url }}` (con el prefijo `images/`).
- Twig de Tienda Nube: no hay `limit:` como Shopify (usar `| slice`), evitar el operador ternario `? :`, `categories` trae solo las de primer nivel (las subcategorías se recorren con `cat.subcategories`).

## Catálogo (estado dic-2026)

Categorías:
```
Skincare        → Hidratación · Kits Skincare · Protección Solar
Kits Cápsula    → Cápsula Summer 2027 · Cápsula Winter 2026
Accesorios
```
- **Cápsula Summer 2027**: Sunset Hour (8 camperas, $140.000), Summer Day (10 gorras, $85.000), Sun Break (14 toallones, $90.000), Kit Keep Close. Cada diseño es pieza única: variantes `Diseño N` × `Producto Pausa` (Crema hidratante / Protector solar), stock 1.
- **Protector solar**: todavía NO existe (envases/etiquetas pendientes). Todas las variantes "Protector solar" tienen **stock 0** y el botón dice "Próximamente". Para habilitarlo: importar `import/pausa-protector-stock0.csv` cambiando 0→1 y borrar el bloque del tema.
- **PRE-VENTA · Protector Solar FPS 50+** (producto propio, cargado por Yvette el 12/12): 50cc $33.000 / 150cc $55.000, stock infinito, visible. Sale **primero y destacado** en "Nuestros productos" (tarjeta `c-card--destacado`, se busca por "Protector" en Skincare). Ojo: la subcategoría "Protección Solar" está **oculta** en la tienda; Twig no devuelve subcategorías ocultas, por eso se busca desde Skincare.
- Las tarjetas de "Nuestros productos" se buscan por **texto del nombre**: si Sofi/Yvette renombran un producto (ej. "Keep Close" → "Keep It Close"), actualizar el `match` en `home-pausa-products.tpl`.
- **Modo PREVENTA (desde 15/12/2026)**: el popup muestra SOLO el protector en preventa + los 4 kits skincare (Sun Duo, Back to Basics, Daily Essentials, On the Go; visibles, precio con tachado, fotos `import/fotos/kit-*.webp`). "Nuestros productos" muestra primero esas 5 tarjetas de PREVENTA y después la crema y las cápsulas (Summer + Winter); los accesorios quedan fuera. Interruptores: `pausa_solo_preventa` en `home-pausa-products.tpl` y `pausa_pop_solo_preventa` en `home-promo-popup.tpl` → poner en `false` para volver.
- El FTP de Tienda Nube a veces falla con `425 Can't open passive connection`: reintentar en 1-2 minutos.
- **Kits Skincare** (Daily Essentials, Back to Basics, Sun Duo, On the Go): **visibles en PREVENTA** desde 15/12 (ver Modo PREVENTA).
- **Accesorios**: Llavero portalipstick (15 diseños), Abanico intervenido (10 diseños), $20.000/$24.000, stock 1 por diseño, **sin envío gratis**. Toalla y Nécessaire: ocultos (sin fotos).
- **Galerías de las cápsulas**: fotos por diseño (con botella de crema) + frentes (camperas) + al final las **8 placas de características de la crema** (copiadas de la galería de la crema; Sofi las quiere al final de cada cápsula).
- **Envío gratis**: cupón `ENVIOPAUSA` (solo Skincare + Kits Cápsula, no Accesorios) + método "Envío GRATIS | Sólo Tandil". Ojo con el toggle "Envío gratis" dentro de cada producto (abajo de todo en la ficha): pone la etiqueta violeta y deja envío gratis siempre.
- Envíos: Andreani (OCA se dio de baja).

## Carga masiva de productos (CSV)

- Scripts en `import/` (`build_csv*.py`) generan CSV con el formato de Tienda Nube: separador `;`, UTF-8 con BOM, decimales con punto, 1 fila por combinación de variantes, columnas en español ("Identificador de URL", "Nombre de propiedad 1"…).
- Importar: Productos → Exportar e importar → Importar (tildado "Modificar productos ya existentes" + "Actualizar stock"). Tarda ~1-2 min en aplicarse.
- Para cambiar solo stock sin tocar nada más: CSV con únicamente `Identificador de URL`, propiedades y `Stock` (ver `pausa-protector-stock0.csv`).
- Las categorías en CSV: `Padre > Hija`.

## Fotos de productos

- Estilo de la tienda: **flat lay desde arriba, fondo blanco liso, sombra suave, formato vertical 2:3**, producto a la izquierda + botella PAUSA a la derecha (para kits con crema). Referencia: `import/scripts-ia/ref-estilo.png`.
- **Solo generar con IA a partir de fotos reales que mandó Sofi** (Drive / WhatsApp). Si no hay foto real, el producto queda sin foto: **no inventar**. Verificar siempre lado a lado original vs generada (dibujos fieles; ojo con fotos sacadas de costado: rotarlas antes, si no el dibujo sale acostado).
- Scripts en `import/scripts-ia/` (OpenAI `gpt-image-2`, endpoint `images/edits`, key en `import/.env.local.txt`):
  - `gen-foto-con-botella.sh` (producto + botella PAUSA, usa `ref-estilo.png`), `sacar-botella.sh`, `gen-llavero.sh`, `gen-abanico.sh`, `texto-protector.sh` (ImageMagick).
  - Pasar a WebP (`magick x.png -quality 88 x.webp`) antes de subir.
- Fotos ya generadas: `import/fotos/`.

### Subir fotos al panel desde el navegador (Claude in Chrome)
Lo que funcionó:
1. Servir las fotos en local: `python import/scripts-ia/servidor-local-fotos.py <carpeta>` (puerto 8765, con CORS).
2. En la ficha del producto, por JavaScript: `fetch('http://127.0.0.1:8765/foto.webp')` → `File` → `DataTransfer` → disparar `dragenter/dragover/drop` sobre el recuadro "Arrastrá y soltá o subí fotos". (La herramienta `file_upload` de la extensión NO llega al cargador de fotos.) Subirlas de a una, en orden, y "Guardar cambios".
3. Asignar foto a cada variante: en la fila de la variante, lápiz sobre la miniatura → panel con grilla de fotos (checkboxes) → elegir la que corresponde (buscar por nombre de archivo en el `src`, no por posición) → cerrar → "Guardar cambios".
4. Verificar en la tienda leyendo `data-variants` del HTML del producto (cada variante tiene `option0`, `option1`, `image_url`).

**Trampa conocida**: **borrar fotos de un producto resetea la foto asignada de las variantes** (quedan todas en la foto 1 y las miniaturas muestran el mismo dibujo). Después de borrar fotos, reasignar y verificar TODAS las variantes (incluidas las de protector).

Otras cosas del panel que no se pueden automatizar con clicks simples: reordenar categorías y fotos es drag & drop (categorías: eventos HTML5 de drag sintéticos + botón "Guardar"; fotos: no se pudo reordenar automáticamente).

## Pendientes conocidos (dic-2026)

- Protector solar: precio 150cc/50cc, fotos de envases, habilitar variantes y kits skincare cuando llegue.
- Crema 100cc a $65.000 (Sofi manda fotos y texto).
- Toalla de algodón turco y Nécessaire: faltan fotos reales.
- Pesos/medidas reales para envío de los productos nuevos (se cargaron estimados).
- Sofi quiere ir rotando fotos de la home por fotos más nuevas (carpetas de Drive "Pausa / Contenido de Sofi").

- **Ojo Twig (15/12/2026)**: un error de sintaxis en un snipplet de la home tira TODA la home ("Inconvenientes con el servidor"). Después de cada push, abrir la home y, si falla, revertir el archivo con `git checkout HEAD~1 -- <archivo>` y volver a pushear. Antes de pushear, contar que coincidan `{% if `/`{% endif %}` y `{% for `/`{% endfor %}`.

- **Links al propio dominio en menús (21/12/2026)**: Tiendanube guarda cualquier link a enjoypausa.com como `pausa24.mitiendanube.com`, aunque lo escribas con el dominio o relativo. El menú de arriba lo traduce solo; el pie no, así que `navigation-foot*.tpl` lo reescribe a enjoypausa.com con `split` (el filtro `replace` con hash dio error 500: no usarlo).
- **Términos y condiciones**: la página existe, pero su URL es `/preguntas-frecuentes/` y el editor de páginas no deja cambiarla. Las preguntas frecuentes reales están en la home (`/#preguntas-frecuentes`).
- **Descripción de categorías**: el admin solo admite texto plano, de hasta 140 caracteres. `templates/category.tpl` pone en negrita la primera frase si empieza con "Se despacha".

