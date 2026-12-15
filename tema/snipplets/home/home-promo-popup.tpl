{# ==== Pausa: pop-up promocional. Primero el Protector Solar (pre-venta), después kits, la Cápsula Summer 2027 (banners con fotos de la cápsula)
   y después los accesorios que Sofi pidió ofrecer (Agenda: "pop up que salga ofreciendo" abanicos, neceser,
   llaveros, toalla). Un accesorio solo aparece cuando su producto tiene foto cargada. Se activa a los pocos
   scrolls (una vez por sesión) y el botón flotante lo reabre. ==== #}
{% set pausa_cap_cat = null %}
{% set pausa_acc_category = null %}
{% for top in categories %}
	{% if pausa_cap_cat is null and top.name == 'Cápsula Summer 2027' %}{% set pausa_cap_cat = top %}{% endif %}
	{% if pausa_acc_category is null and top.name == 'Accesorios' %}{% set pausa_acc_category = top %}{% endif %}
	{% for sub in top.subcategories %}
		{% if pausa_cap_cat is null and sub.name == 'Cápsula Summer 2027' %}{% set pausa_cap_cat = sub %}{% endif %}
		{% if pausa_acc_category is null and sub.name == 'Accesorios' %}{% set pausa_acc_category = sub %}{% endif %}
	{% endfor %}
{% endfor %}

{# Protector solar (pre-venta): primer slide y protagonista del popup. Se busca en Skincare
   (la subcategoría "Protección Solar" está oculta y Twig no la devuelve). #}
{% set pausa_pop_protector = null %}
{% set pausa_pop_protector_img = null %}
{% for top in categories %}
	{% if top.name == 'Skincare' %}
		{% for p in top.products %}
			{% if pausa_pop_protector is null and 'Protector' in p.name and 'Kit' not in p.name %}{% set pausa_pop_protector = p %}{% endif %}
		{% endfor %}
	{% endif %}
{% endfor %}
{% if pausa_pop_protector %}
	{% for media in pausa_pop_protector.media %}
		{% if pausa_pop_protector_img is null and media.isImage %}{% set pausa_pop_protector_img = media %}{% endif %}
	{% endfor %}
{% endif %}

{# Modo PREVENTA: solo protector + kits skincare en preventa (poner en false para volver a cápsulas/accesorios) #}
{% set pausa_pop_solo_preventa = true %}

{# Kits que van pasando #}
{% set pausa_kit_slides = [] %}
{% if pausa_pop_solo_preventa %}
	{% set pausa_pop_kits = [
		{ match: 'Sun Duo', line: 'Protector 150cc + 50cc' },
		{ match: 'Back to Basics', line: 'Crema hidratante + Protector solar' },
		{ match: 'Daily Essentials', line: 'Crema + Protector + Portacosméticos' },
		{ match: 'On the Go', line: 'Crema + Protector travel size' }
	] %}
	{% for top in categories %}
		{% if top.name == 'Skincare' %}
			{% for k in pausa_pop_kits %}
				{% set pausa_k_found = false %}
				{% for p in top.products %}
					{% if not pausa_k_found and k.match in p.name and p.available %}
						{% set pausa_k_img = null %}
						{% for media in p.media %}
							{% if pausa_k_img is null and media.isImage and 'no-photo' not in (media | product_image_url('small')) %}{% set pausa_k_img = media %}{% endif %}
						{% endfor %}
						{% if pausa_k_img %}
							{% set pausa_k_found = true %}
							{% set pausa_kit_slides = pausa_kit_slides | merge([{ product: p, media: pausa_k_img, title: k.match, line: k.line }]) %}
						{% endif %}
					{% endif %}
				{% endfor %}
			{% endfor %}
		{% endif %}
	{% endfor %}
{% endif %}
{% if pausa_cap_cat and not pausa_pop_solo_preventa %}
	{% for p in pausa_cap_cat.products %}
		{% if 'Keep' in p.name and p.available %}
			{% set pausa_kit_img = null %}
			{% for media in p.media %}
				{% if pausa_kit_img is null and media.isImage %}{% set pausa_kit_img = media %}{% endif %}
			{% endfor %}
			{% if pausa_kit_img %}
				{% set pausa_kit_slides = pausa_kit_slides | merge([{ product: p, media: pausa_kit_img, title: 'Keep It Close', line: 'Crema 150cc + portacosméticos Pausa' }]) %}
			{% endif %}
		{% endif %}
	{% endfor %}
{% endif %}

{% set pausa_promo_defs = [
	{ match: 'Sunset Hour', img: 'images/popup-sunset-hour.webp', line: 'Campera de jean pintada a mano + Pausa full size' },
	{ match: 'Summer Day', img: 'images/popup-summer-day.webp', line: 'Gorra pintada a mano + Pausa full size' },
	{ match: 'Sun Break', img: 'images/popup-sun-break.webp', line: 'Toallón de algodón turco + Pausa full size' }
] %}
{% set pausa_promo_slides = [] %}
{% if pausa_cap_cat and not pausa_pop_solo_preventa %}
	{% for def in pausa_promo_defs %}
		{% set pausa_promo_found = false %}
		{% for p in pausa_cap_cat.products %}
			{% if not pausa_promo_found and def.match in p.name %}
				{% set pausa_promo_found = true %}
				{% set pausa_promo_slides = pausa_promo_slides | merge([{ product: p, img: def.img, line: def.line, title: def.match }]) %}
			{% endif %}
		{% endfor %}
	{% endfor %}
{% endif %}

{% set pausa_acc_slides = [] %}
{% if pausa_acc_category and not pausa_pop_solo_preventa %}
	{% for p in pausa_acc_category.products %}
		{% set pausa_acc_img = null %}
		{% for media in p.media %}
			{% if pausa_acc_img is null and media.isImage and 'no-photo' not in (media | product_image_url('small')) %}{% set pausa_acc_img = media %}{% endif %}
		{% endfor %}
		{% if pausa_acc_img %}
			{% set pausa_acc_slides = pausa_acc_slides | merge([{ product: p, media: pausa_acc_img }]) %}
		{% endif %}
	{% endfor %}
{% endif %}

{% if pausa_pop_protector or pausa_promo_slides or pausa_acc_slides %}
<button type="button" class="pausa-fab pausa-gift-fab js-pausa-promo-popup-reopen" aria-label="{{ 'Ver novedades Pausa' | translate }}">🎁</button>

<div class="pausa-promo-popup js-pausa-promo-popup" aria-hidden="true">
	<div class="pausa-promo-popup__backdrop js-pausa-promo-popup-close"></div>
	<div class="pausa-promo-popup__card">
		<button type="button" class="pausa-promo-popup__close js-pausa-promo-popup-close" aria-label="Cerrar">&times;</button>
		<div class="pausa-promo-popup__header">
			{% if pausa_pop_protector %}
				<p class="pausa-promo-popup__eyebrow js-pausa-pop-eyebrow">Nuevo · PREVENTA</p>
				<p class="pausa-promo-popup__title js-pausa-pop-title">Protector Solar FPS 50+</p>
			{% else %}
				<p class="pausa-promo-popup__eyebrow js-pausa-pop-eyebrow">Edición limitada · Piezas únicas</p>
				<p class="pausa-promo-popup__title js-pausa-pop-title">Cápsula Summer 2027</p>
			{% endif %}
		</div>
		<div class="pausa-promo-popup__media js-pausa-promo-popup-media">
			{% if pausa_pop_protector and pausa_pop_protector_img %}
				<a href="{{ pausa_pop_protector.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide is-active" data-eyebrow="Nuevo · PREVENTA" data-title="Protector Solar FPS 50+" data-cta="Reservar en PREVENTA">
					<img src="{{ pausa_pop_protector_img | product_image_url('large') }}" alt="{{ pausa_pop_protector.name }}">
					<span class="pausa-promo-popup__caption">
						<span>
							<span class="pausa-promo-popup__name">PREVENTA · Protector Solar FPS 50+</span>
							<span class="pausa-promo-popup__line">50cc y 150cc · Reservá el tuyo</span>
						</span>
						{% if pausa_pop_protector.display_price %}<span class="pausa-promo-popup__price">Desde {{ pausa_pop_protector.price | money }}</span>{% endif %}
					</span>
				</a>
			{% endif %}
			{% for s in pausa_kit_slides %}
				<a href="{{ s.product.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide{% if loop.first and not (pausa_pop_protector and pausa_pop_protector_img) %} is-active{% endif %}" data-eyebrow="Kit · PREVENTA" data-title="{{ s.title }}" data-cta="Reservar en PREVENTA">
					<img src="{{ s.media | product_image_url('large') }}" alt="{{ s.title }}" loading="lazy">
					<span class="pausa-promo-popup__caption">
						<span>
							<span class="pausa-promo-popup__name">{{ s.title }}</span>
							<span class="pausa-promo-popup__line">{{ s.line }}</span>
						</span>
						{% if s.product.display_price %}<span class="pausa-promo-popup__price">{{ s.product.price | money }}</span>{% endif %}
					</span>
				</a>
			{% endfor %}
			{% for s in pausa_promo_slides %}
				<a href="{{ s.product.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide{% if loop.first and not (pausa_pop_protector and pausa_pop_protector_img) and not pausa_kit_slides %} is-active{% endif %}" data-eyebrow="Cápsula Summer 2027 · Piezas únicas" data-title="{{ s.title }}" data-cta="Elegir diseño">
					<img src="{{ s.img | static_url }}" alt="{{ s.title }} - Cápsula Summer 2027"{% if not loop.first %} loading="lazy"{% endif %}>
					<span class="pausa-promo-popup__caption">
						<span>
							<span class="pausa-promo-popup__name">{{ s.title }}</span>
							<span class="pausa-promo-popup__line">{{ s.line }}</span>
						</span>
						{% if s.product.display_price %}<span class="pausa-promo-popup__price">{{ s.product.price | money }}</span>{% endif %}
					</span>
				</a>
			{% endfor %}
			{% for s in pausa_acc_slides %}
				<a href="{{ s.product.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide{% if loop.first and not pausa_promo_slides and not pausa_kit_slides and not pausa_pop_protector %} is-active{% endif %}" data-eyebrow="Accesorios · Sumalo a tu pedido" data-title="{{ s.product.name }}" data-cta="Ver accesorio">
					<img src="{{ s.media | product_image_url('large') }}" alt="{{ s.product.name }}" loading="lazy">
					<span class="pausa-promo-popup__caption">
						<span>
							<span class="pausa-promo-popup__name">{{ s.product.name }}</span>
							<span class="pausa-promo-popup__line">Sumalo a tu pedido</span>
						</span>
						{% if s.product.display_price %}<span class="pausa-promo-popup__price">{{ s.product.price | money }}</span>{% endif %}
					</span>
				</a>
			{% endfor %}
			<button type="button" class="pausa-promo-popup__arrow pausa-promo-popup__arrow--prev js-pausa-promo-popup-prev" aria-label="Anterior">
				<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M15 18l-6-6 6-6"/></svg>
			</button>
			<button type="button" class="pausa-promo-popup__arrow pausa-promo-popup__arrow--next js-pausa-promo-popup-next" aria-label="Siguiente">
				<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M9 18l6-6-6-6"/></svg>
			</button>
		</div>
		<div class="pausa-promo-popup__footer">
			{% if pausa_pop_protector %}
				<a href="{{ pausa_pop_protector.url }}" class="pausa-promo-popup__btn js-pausa-promo-popup-close js-pausa-pop-cta">{{ "Reservar en PREVENTA" | translate }}</a>
			{% elseif pausa_cap_cat %}
				<a href="{{ pausa_cap_cat.url }}" class="pausa-promo-popup__btn js-pausa-promo-popup-close js-pausa-pop-cta">{{ "Ver cápsula" | translate }}</a>
			{% else %}
				<a href="{{ pausa_acc_category.url }}" class="pausa-promo-popup__btn js-pausa-promo-popup-close js-pausa-pop-cta">{{ "Ver accesorios" | translate }}</a>
			{% endif %}
		</div>
	</div>
</div>

<script>
(function(){
	var popup = document.querySelector('.js-pausa-promo-popup');
	if (!popup) return;

	var STORAGE_KEY = 'pausa-protector-popup-shown';
	var SCROLL_THRESHOLD = 500;
	var FADE_INTERVAL = 4500;
	var autoShown = false;

	var imgs = Array.prototype.slice.call(popup.querySelectorAll('.pausa-promo-popup__img'));
	var current = 0;

	/* El encabezado y el botón acompañan al slide visible (así "PREVENTA" solo aparece en el protector) */
	var eyebrowEl = popup.querySelector('.js-pausa-pop-eyebrow');
	var titleEl = popup.querySelector('.js-pausa-pop-title');
	var ctaEl = popup.querySelector('.js-pausa-pop-cta');
	function syncHead(){
		var s = imgs[current];
		if (!s) return;
		if (eyebrowEl && s.dataset.eyebrow) eyebrowEl.textContent = s.dataset.eyebrow;
		if (titleEl && s.dataset.title) titleEl.textContent = s.dataset.title;
		if (ctaEl && s.dataset.cta) { ctaEl.textContent = s.dataset.cta; ctaEl.setAttribute('href', s.getAttribute('href')); }
	}
	function goTo(i){
		imgs[current].classList.remove('is-active');
		current = (i + imgs.length) % imgs.length;
		imgs[current].classList.add('is-active');
		syncHead();
		resetFade();
	}
	syncHead();

	function openPopup(){
		popup.classList.add('is-open');
		popup.setAttribute('aria-hidden', 'false');
		document.body.classList.add('pausa-promo-popup-lock');
		startFade();
	}
	function closePopup(){
		popup.classList.remove('is-open');
		popup.setAttribute('aria-hidden', 'true');
		document.body.classList.remove('pausa-promo-popup-lock');
		stopFade();
	}

	/* Auto-apertura por scroll: una sola vez por sesión */
	function onScroll(){
		if (autoShown || sessionStorage.getItem(STORAGE_KEY)) {
			window.removeEventListener('scroll', onScroll);
			return;
		}
		if (window.scrollY > SCROLL_THRESHOLD) {
			autoShown = true;
			try { sessionStorage.setItem(STORAGE_KEY, '1'); } catch(e) {}
			openPopup();
			window.removeEventListener('scroll', onScroll);
		}
	}
	if (!sessionStorage.getItem(STORAGE_KEY)) {
		window.addEventListener('scroll', onScroll, { passive: true });
	}

	/* Botón flotante: lo reabre manualmente las veces que haga falta */
	var reopenBtn = document.querySelector('.js-pausa-promo-popup-reopen');
	if (reopenBtn) reopenBtn.addEventListener('click', openPopup);

	document.querySelectorAll('.js-pausa-promo-popup-close').forEach(function(el){
		el.addEventListener('click', closePopup);
	});
	document.addEventListener('keydown', function(e){
		if (e.key === 'Escape') closePopup();
	});

	var prevBtn = popup.querySelector('.js-pausa-promo-popup-prev');
	var nextBtn = popup.querySelector('.js-pausa-promo-popup-next');
	if (prevBtn) prevBtn.addEventListener('click', function(){ goTo(current - 1); });
	if (nextBtn) nextBtn.addEventListener('click', function(){ goTo(current + 1); });

	var fadeTimer = null;
	function startFade(){
		if (imgs.length < 2) return;
		fadeTimer = setInterval(function(){ goTo(current + 1); }, FADE_INTERVAL);
	}
	function stopFade(){
		if (fadeTimer) { clearInterval(fadeTimer); fadeTimer = null; }
	}
	function resetFade(){
		if (fadeTimer) { stopFade(); startFade(); }
	}
})();
</script>
{% endif %}
