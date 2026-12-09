{# ==== Pausa: pop-up promocional. Muestra primero la Cápsula Summer 2027 (banners con fotos de la cápsula)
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

{% set pausa_promo_defs = [
	{ match: 'Sunset Hour', img: 'images/popup-sunset-hour.webp', line: 'Campera de jean pintada a mano + Pausa full size' },
	{ match: 'Summer Day', img: 'images/popup-summer-day.webp', line: 'Gorra pintada a mano + Pausa full size' },
	{ match: 'Sun Break', img: 'images/popup-sun-break.webp', line: 'Toallón de algodón turco + Pausa full size' }
] %}
{% set pausa_promo_slides = [] %}
{% if pausa_cap_cat %}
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
{% if pausa_acc_category %}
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

{% if pausa_promo_slides or pausa_acc_slides %}
<button type="button" class="pausa-fab pausa-gift-fab js-pausa-promo-popup-reopen" aria-label="{{ 'Ver Cápsula Summer 2027' | translate }}">🎁</button>

<div class="pausa-promo-popup js-pausa-promo-popup" aria-hidden="true">
	<div class="pausa-promo-popup__backdrop js-pausa-promo-popup-close"></div>
	<div class="pausa-promo-popup__card">
		<button type="button" class="pausa-promo-popup__close js-pausa-promo-popup-close" aria-label="Cerrar">&times;</button>
		<div class="pausa-promo-popup__header">
			<p class="pausa-promo-popup__eyebrow">Edición limitada · Piezas únicas</p>
			<p class="pausa-promo-popup__title">Cápsula Summer 2027</p>
		</div>
		<div class="pausa-promo-popup__media js-pausa-promo-popup-media">
			{% for s in pausa_promo_slides %}
				<a href="{{ s.product.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide{% if loop.first %} is-active{% endif %}">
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
				<a href="{{ s.product.url }}" class="pausa-promo-popup__img pausa-promo-popup__slide{% if loop.first and not pausa_promo_slides %} is-active{% endif %}">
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
			{% if pausa_cap_cat %}
				<a href="{{ pausa_cap_cat.url }}" class="pausa-promo-popup__btn js-pausa-promo-popup-close">{{ "Ver cápsula" | translate }}</a>
			{% else %}
				<a href="{{ pausa_acc_category.url }}" class="pausa-promo-popup__btn js-pausa-promo-popup-close">{{ "Ver accesorios" | translate }}</a>
			{% endif %}
		</div>
	</div>
</div>

<script>
(function(){
	var popup = document.querySelector('.js-pausa-promo-popup');
	if (!popup) return;

	var STORAGE_KEY = 'pausa-summer27-popup-shown';
	var SCROLL_THRESHOLD = 500;
	var FADE_INTERVAL = 4500;
	var autoShown = false;

	var imgs = Array.prototype.slice.call(popup.querySelectorAll('.pausa-promo-popup__img'));
	var current = 0;

	function goTo(i){
		imgs[current].classList.remove('is-active');
		current = (i + imgs.length) % imgs.length;
		imgs[current].classList.add('is-active');
		resetFade();
	}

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
