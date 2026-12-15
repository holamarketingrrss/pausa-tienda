{# ==== Pausa: "Nuestros productos" — código original de enjoypausa.com (#psc27) ==== #}
{# Tarjetas del carrusel: cada def busca, dentro de la categoría "in", el
   primer producto cuyo nombre contenga "match". Si el producto todavía no
   existe (o la categoría no), la tarjeta simplemente no aparece. #}
{# Modo PREVENTA (dic-2026, pedido de Sofi): primero protector + kits skincare en preventa, después
   crema y cápsulas (sin accesorios). Para volver al carrusel completo: poner en false. #}
{% set pausa_solo_preventa = true %}
{% set pausa_kit_defs_preventa = [
	{ in: 'Skincare', match: 'Sun Duo', cat: 'Protector 150cc + 50cc', desc: 'Donde sea que te lleve el sol.', badge: 'Kit · PREVENTA', cta: 'Reservar' },
	{ in: 'Skincare', match: 'Back to Basics', cat: 'Crema + Protector', desc: 'Menos pasos. Más cuidado.', badge: 'Kit · PREVENTA', cta: 'Reservar' },
	{ in: 'Skincare', match: 'Daily Essentials', cat: 'Crema + Protector + Portacosméticos', desc: 'Todo lo esencial, en un solo lugar.', badge: 'Kit · PREVENTA', cta: 'Reservar' },
	{ in: 'Skincare', match: 'On the Go', cat: 'Crema + Protector travel size', desc: 'Tu rutina, donde sea que estés.', badge: 'Kit · PREVENTA', cta: 'Reservar' },
	{ in: 'Cápsula Summer 2027', match: 'Sunset Hour', cat: 'Producto Pausa + Campera', desc: 'Para quienes disfrutan hasta el final.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Summer Day', cat: 'Producto Pausa + Gorra', desc: 'Para quienes aprovechan cada minuto de sol.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Sun Break', cat: 'Producto Pausa + Toallón', desc: 'Para las que aman relajarse en cualquier lado.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Keep', cat: 'Crema 150cc + Portacosméticos', desc: 'Para tenerla siempre cerca.', badge: 'Cápsula · Summer', cta: 'Ver kit' },
	{ in: 'Cápsula Winter 2026', match: 'Like Mother', cat: 'Crema 150cc + Collar', desc: 'Para lucir tan especial como ella.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Golden Hour', cat: 'Crema 150cc + Campera', desc: 'Para quienes disfrutan sin apuro.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Fresh Start', cat: 'Crema 150cc + Botella', desc: 'Para quienes apuestan a los nuevos hábitos.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Just Go', cat: 'Crema 150cc + Bolso', desc: 'Para quienes se mueven sin esperar.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Sun Day', cat: 'Crema 150cc + Gorra', desc: 'Para quienes aprovechan cada minuto al sol.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' }
] %}
{% set pausa_kit_defs = [
	{ in: 'Cápsula Summer 2027', match: 'Sunset Hour', cat: 'Producto Pausa + Campera', desc: 'Para quienes disfrutan hasta el final.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Summer Day', cat: 'Producto Pausa + Gorra', desc: 'Para quienes aprovechan cada minuto de sol.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Sun Break', cat: 'Producto Pausa + Toallón', desc: 'Para las que aman relajarse en cualquier lado.', badge: 'Cápsula · Summer', cta: 'Elegir diseño' },
	{ in: 'Cápsula Summer 2027', match: 'Keep', cat: 'Crema 150cc + Portacosméticos', desc: 'Para tenerla siempre cerca.', badge: 'Cápsula · Summer', cta: 'Ver kit' },
	{ in: 'Accesorios', match: 'Llavero', cat: 'Accesorio intervenido', desc: 'Llavero con dijes, espejito y portalabial. Pieza única.', badge: 'Accesorio', cta: 'Elegir diseño' },
	{ in: 'Accesorios', match: 'Abanico', cat: 'Accesorio intervenido', desc: 'Abanico de papel y madera pintado a mano. Pieza única.', badge: 'Accesorio', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Like Mother', cat: 'Crema 150cc + Collar', desc: 'Para lucir tan especial como ella.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Golden Hour', cat: 'Crema 150cc + Campera', desc: 'Para quienes disfrutan sin apuro.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Fresh Start', cat: 'Crema 150cc + Botella', desc: 'Para quienes apuestan a los nuevos hábitos.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Just Go', cat: 'Crema 150cc + Bolso', desc: 'Para quienes se mueven sin esperar.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Cápsula Winter 2026', match: 'Sun Day', cat: 'Crema 150cc + Gorra', desc: 'Para quienes aprovechan cada minuto al sol.', badge: 'Cápsula · Winter', cta: 'Elegir diseño' },
	{ in: 'Kits Skincare', match: 'Daily Essentials', cat: 'Crema + Protector + Neceser', desc: 'Todo lo esencial, en un solo lugar.', badge: 'Kit · Skincare', cta: 'Ver kit' },
	{ in: 'Kits Skincare', match: 'Back to Basics', cat: 'Crema + Protector', desc: 'Menos pasos. Más cuidado.', badge: 'Kit · Skincare', cta: 'Ver kit' },
	{ in: 'Kits Skincare', match: 'Sun Duo', cat: 'Protector 150cc + 50cc', desc: 'Donde sea que te lleve el sol.', badge: 'Kit · Skincare', cta: 'Ver kit' },
	{ in: 'Kits Skincare', match: 'On the Go', cat: 'Crema + Protector travel size', desc: 'Tu rutina, donde sea que estés.', badge: 'Kit · Skincare', cta: 'Ver kit' }
] %}

{% if pausa_solo_preventa %}{% set pausa_kit_defs = pausa_kit_defs_preventa %}{% endif %}
{% set pausa_kit_cards = [] %}
{% for def in pausa_kit_defs %}
	{% set pausa_def_cat = null %}
	{% for top in categories %}
		{% if pausa_def_cat is null and top.name == def.in %}{% set pausa_def_cat = top %}{% endif %}
		{% for sub in top.subcategories %}
			{% if pausa_def_cat is null and sub.name == def.in %}{% set pausa_def_cat = sub %}{% endif %}
		{% endfor %}
	{% endfor %}
	{% if pausa_def_cat %}
		{% set pausa_def_found = false %}
		{% for p in pausa_def_cat.products %}
			{% if not pausa_def_found and def.match in p.name and p.available %}
				{% set pausa_def_found = true %}
				{% set pausa_kit_cards = pausa_kit_cards | merge([{ product: p, cat: def.cat, desc: def.desc, badge: def.badge, cta: def.cta }]) %}
			{% endif %}
		{% endfor %}
	{% endif %}
{% endfor %}

{# Protector solar: tarjeta DESTACADA, primera del carrusel. Busca un producto visible con "Protector"
   en el nombre dentro de Skincare (o sus subcategorías visibles), aunque esté en pre-venta. #}
{% set pausa_protector = null %}
{% for top in categories %}
	{% if top.name == 'Skincare' %}
		{% for p in top.products %}
			{% if pausa_protector is null and 'Protector' in p.name %}{% set pausa_protector = p %}{% endif %}
		{% endfor %}
	{% endif %}
	{% for sub in top.subcategories %}
		{% for p in sub.products %}
			{% if pausa_protector is null and 'Protector' in p.name and 'Kit' not in p.name %}{% set pausa_protector = p %}{% endif %}
		{% endfor %}
	{% endfor %}
{% endfor %}

{% if sections.featured.products %}
<div id="psc27" data-store="home-pausa-products">
<style>
#psc27 *, #psc27 *::before, #psc27 *::after { box-sizing: border-box !important; margin: 0 !important; padding: 0 !important; }
#psc27 {
  --c-navy:  #061D39;
  --c-gold:  #ECC165;
  --c-gold2: #D4A843;
  --c-cream: #FDF8F0;
  --c-muted: #4C5A70;
  --c-soft:  #F4F0E8;
  --c-white: #ffffff;
  --c-r:     18px;
  font-family: 'Lexend', sans-serif !important;
  color: var(--c-navy) !important;
  -webkit-font-smoothing: antialiased;
  padding: 56px 0 64px !important;
  overflow: hidden;
}
#psc27 .c-eyebrow {
  display: block !important;
  font-size: .65rem !important;
  font-weight: 600 !important;
  letter-spacing: .2em !important;
  text-transform: uppercase !important;
  color: var(--c-white) !important;
  text-align: center !important;
  margin-bottom: 8px !important;
  font-family: 'Lexend', sans-serif !important;
}
#psc27 .c-title {
  font-size: clamp(1.9rem, 6vw, 2.5rem) !important;
  font-weight: 700 !important;
  color: var(--c-navy) !important;
  text-align: center !important;
  line-height: 1.1 !important;
  margin-bottom: 36px !important;
}
#psc27 .c-title em {
  font-style: italic !important;
  color: var(--c-gold) !important;
}
#psc27 .c-outer {
  position: relative !important;
  max-width: var(--pausa-content-width, 1100px) !important;
  margin: 0 auto !important;
}
#psc27 .c-track-wrap {
  overflow-x: auto !important;
  -webkit-overflow-scrolling: touch !important;
  scrollbar-width: none !important;
  padding: 8px 24px 20px !important;
  scroll-snap-type: x mandatory !important;
}
#psc27 .c-track-wrap::-webkit-scrollbar { display: none !important; }
#psc27 .c-track {
  display: flex !important;
  gap: 14px !important;
  width: max-content !important;
}
#psc27 .c-card {
  width: 220px !important;
  flex-shrink: 0 !important;
  border-radius: var(--c-r) !important;
  overflow: hidden !important;
  background: var(--c-white) !important;
  border: 1px solid rgba(6,29,57,.08) !important;
  display: flex !important;
  flex-direction: column !important;
  text-decoration: none !important;
  color: var(--c-navy) !important;
  scroll-snap-align: start !important;
  transition: box-shadow .3s, transform .3s !important;
}
#psc27 .c-card:hover {
  box-shadow: 0 16px 40px rgba(6,29,57,.13) !important;
  transform: translateY(-4px) !important;
  color: var(--c-navy) !important;
  text-decoration: none !important;
}
#psc27 .c-img-wrap {
  position: relative !important;
  aspect-ratio: 3/4 !important;
  overflow: hidden !important;
  background: var(--c-soft) !important;
  flex-shrink: 0 !important;
}
#psc27 .c-img-wrap img {
  width: 100% !important;
  height: 100% !important;
  object-fit: cover !important;
  object-position: center !important;
  display: block !important;
  margin: 0 !important;
  padding: 0 !important;
  border: none !important;
  transition: transform .55s cubic-bezier(.21,1,.21,1) !important;
}
#psc27 .c-card:hover .c-img-wrap img { transform: scale(1.06) !important; }
#psc27 .c-img-wrap::after {
  content: '' !important;
  position: absolute !important;
  inset: 0 !important;
  background: linear-gradient(to top, rgba(6,29,57,.5) 0%, transparent 55%) !important;
  pointer-events: none !important;
}
#psc27 .c-badge {
  position: absolute !important;
  top: 10px !important;
  left: 10px !important;
  z-index: 2 !important;
  background: rgba(236,193,101,.92) !important;
  color: var(--c-navy) !important;
  font-size: .55rem !important;
  font-weight: 700 !important;
  letter-spacing: .12em !important;
  text-transform: uppercase !important;
  padding: 4px 9px !important;
  border-radius: 999px !important;
  font-family: 'Lexend', sans-serif !important;
  line-height: 1.4 !important;
  margin: 0 !important;
}
#psc27 .c-badge--skincare { background: rgba(255,255,255,.88) !important; }
#psc27 .c-badge--sale {
  left: auto !important;
  right: 10px !important;
  background: #061D39 !important;
  color: var(--c-gold) !important;
}
#psc27 .c-price-float {
  position: absolute !important;
  bottom: 10px !important;
  right: 12px !important;
  z-index: 2 !important;
  display: flex !important;
  flex-direction: column !important;
  align-items: flex-end !important;
  gap: 2px !important;
  font-family: 'Lexend', sans-serif !important;
  line-height: 1 !important;
  margin: 0 !important;
  padding: 0 !important;
}
#psc27 .c-price-old {
  font-size: .72rem !important;
  font-weight: 500 !important;
  color: var(--c-white) !important;
  opacity: .75 !important;
  text-decoration: line-through !important;
  text-shadow: 0 1px 6px rgba(0,0,0,.45) !important;
}
#psc27 .c-price-new {
  font-size: 1.05rem !important;
  font-weight: 700 !important;
  color: var(--c-gold) !important;
  text-shadow: 0 1px 6px rgba(0,0,0,.45) !important;
}
#psc27 .c-info {
  padding: 14px 14px 16px !important;
  display: flex !important;
  flex-direction: column !important;
  flex: 1 !important;
}
#psc27 .c-info-text { flex: 1 !important; display: flex !important; flex-direction: column !important; }
#psc27 .c-cat {
  font-size: .58rem !important;
  font-weight: 600 !important;
  letter-spacing: .16em !important;
  text-transform: uppercase !important;
  color: var(--c-gold2) !important;
  font-family: 'Lexend', sans-serif !important;
  line-height: 1.4 !important;
  margin: 0 !important;
}
#psc27 .c-name {
  font-family: 'Lexend', sans-serif !important;
  font-size: 1.1rem !important;
  font-weight: 700 !important;
  color: var(--c-navy) !important;
  line-height: 1.2 !important;
  margin: 4px 0 0 !important;
}
#psc27 .c-desc {
  font-size: .7rem !important;
  color: var(--c-muted) !important;
  line-height: 1.5 !important;
  margin-top: 5px !important;
  font-family: 'Lexend', sans-serif !important;
}
#psc27 .c-cta {
  display: inline-flex !important;
  align-items: center !important;
  gap: 5px !important;
  margin-top: 12px !important;
  padding: 8px 14px !important;
  border-radius: 999px !important;
  background: var(--c-soft) !important;
  border: 1.5px solid rgba(6,29,57,.1) !important;
  color: var(--c-navy) !important;
  font-size: .68rem !important;
  font-weight: 600 !important;
  font-family: 'Lexend', sans-serif !important;
  text-decoration: none !important;
  line-height: 1.4 !important;
  align-self: flex-start !important;
  white-space: nowrap !important;
  transition: background .2s, border-color .2s, color .2s !important;
}
#psc27 .c-card:hover .c-cta { background: var(--c-gold) !important; border-color: var(--c-gold) !important; color: var(--c-navy) !important; }
#psc27 .c-card--destacado { border: 2px solid var(--c-gold) !important; box-shadow: 0 10px 30px rgba(236,193,101,.35) !important; background: var(--c-cream) !important; }
#psc27 .c-card--destacado .c-cta { background: var(--c-gold) !important; border-color: var(--c-gold) !important; color: var(--c-navy) !important; }
#psc27 .c-card--destacado:hover .c-cta { background: var(--c-navy) !important; border-color: var(--c-navy) !important; color: var(--c-white) !important; }
#psc27 .c-badge--nuevo { background: var(--c-navy) !important; color: var(--c-gold) !important; }
#psc27 .c-card--crema .c-cta { background: var(--c-navy) !important; border-color: var(--c-navy) !important; color: var(--c-white) !important; }
#psc27 .c-card--crema:hover .c-cta { background: var(--c-gold) !important; border-color: var(--c-gold) !important; color: var(--c-navy) !important; }
#psc27 .c-arrow {
  display: none !important;
  position: absolute !important;
  top: 50% !important;
  transform: translateY(-50%) !important;
  z-index: 10 !important;
  width: 40px !important;
  height: 40px !important;
  border-radius: 50% !important;
  background: var(--c-white) !important;
  border: 1.5px solid rgba(6,29,57,.12) !important;
  box-shadow: 0 4px 16px rgba(6,29,57,.1) !important;
  cursor: pointer !important;
  align-items: center !important;
  justify-content: center !important;
  transition: background .2s, border-color .2s !important;
  padding: 0 !important;
  margin: 0 !important;
  color: var(--c-navy) !important;
}
#psc27 .c-arrow:hover { background: var(--c-gold) !important; border-color: var(--c-gold) !important; }
#psc27 .c-arrow--prev { left: 4px !important; }
#psc27 .c-arrow--next { right: 4px !important; }
#psc27 .c-arrow svg { display: block !important; margin: 0 auto !important; }
#psc27 .c-dots { display: flex !important; justify-content: center !important; gap: 6px !important; margin-top: 20px !important; }
#psc27 .c-dot {
  width: 6px !important;
  height: 6px !important;
  border-radius: 999px !important;
  background: rgba(6,29,57,.18) !important;
  border: none !important;
  cursor: pointer !important;
  padding: 0 !important;
  transition: background .2s, width .25s !important;
}
#psc27 .c-dot.active { background: var(--c-gold) !important; width: 20px !important; }
@media (min-width: 768px) {
  /* Carrusel real: se ven 5 tarjetas por vez, el resto se alcanza
     deslizando con las flechas (antes esto era un grid fijo que con más
     de 5 productos armaba una segunda fila cortada en vez de rotar). */
  /* Sin scroll-snap en desktop: el scroll lo maneja el botón (a card por
     click), y con más tarjetas que "huecos" de snap alcanzables el
     navegador se traba siempre en el mismo punto. */
  #psc27 .c-track-wrap { overflow-x: auto !important; scroll-snap-type: none !important; padding: 12px 60px 20px !important; }
  #psc27 .c-track {
    display: flex !important;
    width: 100% !important;
    max-width: 1100px !important;
    margin: 0 auto !important;
    gap: 16px !important;
  }
  #psc27 .c-card { width: calc((100% - 4 * 16px) / 5) !important; flex-shrink: 0 !important; scroll-snap-align: none !important; }
  #psc27 .c-arrow { display: inline-flex !important; }
  #psc27 .c-dots { display: none !important; }
}
@media (min-width: 1200px) {
  #psc27 .c-track-wrap { padding: 12px 80px 20px !important; }
}
@media (max-width: 767px) {
  /* Cuadrícula de 2x2 (4 tarjetas) por página; el ancho/orden exacto de
     cada tarjeta lo calcula el script más abajo (evita depender de % sobre
     un contenedor width:max-content, que es lo que rompía el carrusel antes). */
  #psc27 .c-track-wrap { padding: 8px 0 20px !important; }
  #psc27 .c-track { display: grid !important; grid-template-rows: repeat(2, auto) !important; grid-auto-flow: column !important; }
}
@media (prefers-reduced-motion: reduce) {
  #psc27 * { transition: none !important; animation: none !important; }
}
</style>

<span class="c-eyebrow">Universo pausa</span>
<h2 class="c-title">Nuestros <em>productos</em></h2>

<div class="c-outer">
	<button class="c-arrow c-arrow--prev" id="cPrev" aria-label="Anterior">
		<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M15 18l-6-6 6-6"/></svg>
	</button>

	<div class="c-track-wrap" id="cTrack">
		<div class="c-track">

			{% if pausa_protector %}
				<a href="{{ pausa_protector.url }}" class="c-card c-card--destacado">
					<div class="c-img-wrap">
						{% for media in pausa_protector.media %}
							{% if media.isImage and loop.first %}
								<img src="{{ media | product_image_url('large') }}" alt="{{ pausa_protector.name }}" loading="lazy">
							{% endif %}
						{% endfor %}
						<span class="c-badge c-badge--nuevo">Nuevo · PREVENTA</span>
						{% if pausa_protector.display_price %}
							<span class="c-price-float">
								<span class="c-price-new">Desde {{ pausa_protector.price | money }}</span>
							</span>
						{% endif %}
					</div>
					<div class="c-info">
						<div class="c-info-text">
							<span class="c-cat">Protector Solar FPS 50+ · 50cc / 150cc</span>
							<span class="c-name">PREVENTA · Protector Solar FPS 50+</span>
							<p class="c-desc">Fórmula simple, protección extraordinaria. Textura invisible.</p>
						</div>
						<span class="c-cta">Reservar <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M5 12h14M12 5l7 7-7 7"></path></svg></span>
					</div>
				</a>
			{% endif %}

			{# 1) tarjetas de PREVENTA #}
			{% for card in pausa_kit_cards %}
			{% if 'PREVENTA' in card.badge %}
				<a href="{{ card.product.url }}" class="c-card">
					<div class="c-img-wrap">
						{% for media in card.product.media %}
							{% if media.isImage and loop.first %}
								<img src="{{ media | product_image_url('large') }}" alt="{{ card.product.name }}" loading="lazy">
							{% endif %}
						{% endfor %}
						<span class="c-badge{% if card.badge == 'Skincare' %} c-badge--skincare{% endif %}">{{ card.badge }}</span>
						{% if card.product.compare_at_price and card.product.compare_at_price > card.product.price %}
							<span class="c-badge c-badge--sale">-{{ (100 - (card.product.price / card.product.compare_at_price * 100)) | round }}%</span>
						{% endif %}
						{% if card.product.display_price %}
							<span class="c-price-float">
								{% if card.product.compare_at_price and card.product.compare_at_price > card.product.price %}
									<span class="c-price-old">{{ card.product.compare_at_price | money }}</span>
								{% endif %}
								<span class="c-price-new">{{ card.product.price | money }}</span>
							</span>
						{% endif %}
					</div>
					<div class="c-info">
						<div class="c-info-text">
							<span class="c-cat">{{ card.cat }}</span>
							<span class="c-name">{{ card.product.name | split(' - ') | first }}</span>
							<p class="c-desc">{{ card.desc }}</p>
						</div>
						<span class="c-cta">{{ card.cta }} <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M5 12h14M12 5l7 7-7 7"></path></svg></span>
					</div>
				</a>
			{% endif %}
			{% endfor %}

			{# 2) crema #}
			{% set pausa_crema = sections.featured.products | take(1) | first %}
			<a href="{{ pausa_crema.url }}" class="c-card c-card--crema">
				<div class="c-img-wrap">
					{% for media in pausa_crema.media %}
						{% if media.isImage and loop.first %}
							<img src="{{ media | product_image_url('large') }}" alt="{{ pausa_crema.name }}" loading="lazy">
						{% endif %}
					{% endfor %}
					<span class="c-badge c-badge--skincare">Skincare</span>
					{% if pausa_crema.compare_at_price and pausa_crema.compare_at_price > pausa_crema.price %}
						<span class="c-badge c-badge--sale">-{{ (100 - (pausa_crema.price / pausa_crema.compare_at_price * 100)) | round }}%</span>
					{% endif %}
					{% if pausa_crema.display_price %}
						<span class="c-price-float">
							{% if pausa_crema.compare_at_price and pausa_crema.compare_at_price > pausa_crema.price %}
								<span class="c-price-old">{{ pausa_crema.compare_at_price | money }}</span>
							{% endif %}
							<span class="c-price-new">Desde {{ pausa_crema.price | money }}</span>
						</span>
					{% endif %}
				</div>
				<div class="c-info">
					<div class="c-info-text">
						<span class="c-cat">Crema Facial · Corporal</span>
						<span class="c-name">{{ pausa_crema.name }}</span>
						<p class="c-desc">Multifunción para rostro y cuerpo. Piel sensible.</p>
					</div>
					<span class="c-cta">Ver producto <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M5 12h14M12 5l7 7-7 7"></path></svg></span>
				</div>
			</a>

			{# 3) resto (cápsulas, etc.) #}
			{% for card in pausa_kit_cards %}
			{% if 'PREVENTA' not in card.badge %}
				<a href="{{ card.product.url }}" class="c-card">
					<div class="c-img-wrap">
						{% for media in card.product.media %}
							{% if media.isImage and loop.first %}
								<img src="{{ media | product_image_url('large') }}" alt="{{ card.product.name }}" loading="lazy">
							{% endif %}
						{% endfor %}
						<span class="c-badge{% if card.badge == 'Skincare' %} c-badge--skincare{% endif %}">{{ card.badge }}</span>
						{% if card.product.compare_at_price and card.product.compare_at_price > card.product.price %}
							<span class="c-badge c-badge--sale">-{{ (100 - (card.product.price / card.product.compare_at_price * 100)) | round }}%</span>
						{% endif %}
						{% if card.product.display_price %}
							<span class="c-price-float">
								{% if card.product.compare_at_price and card.product.compare_at_price > card.product.price %}
									<span class="c-price-old">{{ card.product.compare_at_price | money }}</span>
								{% endif %}
								<span class="c-price-new">{{ card.product.price | money }}</span>
							</span>
						{% endif %}
					</div>
					<div class="c-info">
						<div class="c-info-text">
							<span class="c-cat">{{ card.cat }}</span>
							<span class="c-name">{{ card.product.name | split(' - ') | first }}</span>
							<p class="c-desc">{{ card.desc }}</p>
						</div>
						<span class="c-cta">{{ card.cta }} <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M5 12h14M12 5l7 7-7 7"></path></svg></span>
					</div>
				</a>
			{% endif %}
			{% endfor %}

		</div>
	</div>

	<button class="c-arrow c-arrow--next" id="cNext" aria-label="Siguiente">
		<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M9 18l6-6-6-6"/></svg>
	</button>
</div>

<div class="c-dots" id="cDots"></div>

<script>
(function(){
	var wrap  = document.getElementById('cTrack');
	var track = wrap ? wrap.querySelector('.c-track') : null;
	var dots  = document.getElementById('cDots');
	var prev  = document.getElementById('cPrev');
	var next  = document.getElementById('cNext');
	if (!wrap || !track) return;
	var cards = Array.prototype.slice.call(wrap.querySelectorAll('.c-card'));
	var n = cards.length;
	var CARDS_PER_PAGE = 4;

	function isMobile(){ return window.matchMedia('(max-width: 767px)').matches; }
	function pageCount(){ return isMobile() ? Math.ceil(n / CARDS_PER_PAGE) : n; }

	/* En mobile armamos una grilla de 2x2 por página (crema + los dos kits
	   del día de la madre quedan siempre en la primera página, por el orden
	   en que se generan las tarjetas). El ancho de cada columna se calcula
	   en px explícitos -- usar % acá rompe todo porque el track tiene
	   width:max-content (ver bug de layout circular ya resuelto antes). */
	function layoutMobileGrid(){
		var gap = 14;
		var colW = (wrap.clientWidth - gap) / 2;
		track.style.setProperty('grid-auto-columns', colW + 'px', 'important');
		track.style.setProperty('gap', gap + 'px', 'important');
		track.style.setProperty('width', 'max-content', 'important');
		cards.forEach(function(c, i){
			var page = Math.floor(i / CARDS_PER_PAGE);
			var pos = i % CARDS_PER_PAGE;
			var row = pos < 2 ? 1 : 2;
			var col = page * 2 + (pos % 2) + 1;
			c.style.setProperty('width', colW + 'px', 'important');
			c.style.setProperty('grid-column', col, 'important');
			c.style.setProperty('grid-row', row, 'important');
			/* Solo la primera columna de cada página es punto de snap, así el
			   swipe siempre frena en el borde de una página completa y no a
			   mitad de camino entre dos páginas. */
			c.style.setProperty('scroll-snap-align', (pos % 2 === 0) ? 'start' : 'none', 'important');
		});
	}
	function clearMobileGrid(){
		track.style.removeProperty('grid-auto-columns');
		track.style.removeProperty('gap');
		track.style.removeProperty('width');
		cards.forEach(function(c){
			c.style.removeProperty('width');
			c.style.removeProperty('grid-column');
			c.style.removeProperty('grid-row');
			c.style.removeProperty('scroll-snap-align');
		});
	}
	function applyLayout(){
		if (isMobile()) layoutMobileGrid();
		else clearMobileGrid();
		buildDots();
	}

	function scrollToPage(p){
		if (isMobile()) {
			wrap.scrollTo({ left: p * wrap.clientWidth, behavior: 'smooth' });
		} else {
			wrap.scrollTo({ left: cards[Math.min(p, n - 1)].offsetLeft, behavior: 'smooth' });
		}
	}
	function getActivePage(){
		if (isMobile()) {
			return Math.round(wrap.scrollLeft / Math.max(1, wrap.clientWidth));
		}
		var cx = wrap.scrollLeft + wrap.offsetWidth / 2;
		var best = 0, bestD = Infinity;
		cards.forEach(function(c, i){
			var d = Math.abs(c.offsetLeft + c.offsetWidth / 2 - cx);
			if (d < bestD){ bestD = d; best = i; }
		});
		return best;
	}

	var dotEls = [];
	function buildDots(){
		dots.innerHTML = '';
		var total = pageCount();
		dotEls = [];
		for (var i = 0; i < total; i++){
			var d = document.createElement('button');
			d.type = 'button';
			d.className = 'c-dot' + (i === 0 ? ' active' : '');
			d.setAttribute('aria-label', 'Página ' + (i + 1));
			(function(i){ d.addEventListener('click', function(){ stopAutoplay(); scrollToPage(i); }); })(i);
			dots.appendChild(d);
			dotEls.push(d);
		}
	}
	function updateDots(){
		var a = getActivePage();
		dotEls.forEach(function(d, i){ d.classList.toggle('active', i === a); });
	}
	wrap.addEventListener('scroll', updateDots, { passive: true });

	/* Carrusel infinito: al llegar al final, la flecha "siguiente" vuelve
	   al principio (y viceversa con "anterior"), en vez de quedarse trabada
	   en la última tarjeta/página. */
	prev.addEventListener('click', function(){
		var total = pageCount();
		var a = getActivePage();
		scrollToPage((a - 1 + total) % total);
	});
	next.addEventListener('click', function(){
		var total = pageCount();
		var a = getActivePage();
		scrollToPage((a + 1) % total);
	});

	/* Autoplay solo en mobile, y solo mientras el carrusel está en pantalla:
	   se pausa si el usuario interactúa o si el carrusel queda fuera de vista. */
	var autoplayTimer = null;
	var inView = false;
	function startAutoplay(){
		stopAutoplay();
		if (!isMobile() || !inView || pageCount() < 2) return;
		autoplayTimer = setInterval(function(){
			var a = getActivePage();
			scrollToPage((a + 1) % pageCount());
		}, 4000);
	}
	function stopAutoplay(){
		if (autoplayTimer){ clearInterval(autoplayTimer); autoplayTimer = null; }
	}
	wrap.addEventListener('pointerdown', stopAutoplay, { passive: true });
	prev.addEventListener('click', stopAutoplay);
	next.addEventListener('click', stopAutoplay);

	var resizeTimer = null;
	window.addEventListener('resize', function(){
		clearTimeout(resizeTimer);
		resizeTimer = setTimeout(function(){
			applyLayout();
			startAutoplay();
		}, 150);
	});

	applyLayout();

	if ('IntersectionObserver' in window) {
		var io = new IntersectionObserver(function(entries){
			inView = entries[0].isIntersecting;
			if (inView) startAutoplay();
			else stopAutoplay();
		}, { threshold: .4 });
		io.observe(wrap);
	} else {
		inView = true;
		startAutoplay();
	}
})();
</script>

</div><!-- /#psc27 -->
{% endif %}
