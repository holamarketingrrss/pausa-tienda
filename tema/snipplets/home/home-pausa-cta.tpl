{# ==== Pausa: CTA de la crema (replica exacta de enjoypausa.com) ==== #}
{% if sections.featured.products %}
	{% set product = sections.featured.products | take(1) | first %}
	<section class="section-home pausa-cta" data-store="home-pausa-cta">
		<div class="container reveal">
			<div class="pausa-cta__inner">
				<div class="pausa-cta__media pausa-cta__media--fade js-pausa-cta-crema-fade">
					{% for img in ['images/home-crema-1.webp', 'images/home-crema-2.webp', 'images/home-crema-3.webp'] %}
						<img class="pausa-cta__fade-img{% if loop.first %} is-active{% endif %}" src="{{ img | static_url }}" alt="{{ product.name }}" loading="lazy">
					{% endfor %}
				</div>
				<div class="pausa-cta__info">
					<p class="pausa-cta__eyebrow">Fórmula simple, resultado extraordinario.</p>
					<h2 class="pausa-cta__title">{{ product.name }}</h2>
					<p class="pausa-cta__from">A partir de&hellip;</p>
					<p class="pausa-cta__price">$40.000</p>
					{% if product.free_shipping %}
						<p class="pausa-cta__shipping">Envío gratis</p>
					{% endif %}
					<div class="pausa-cta__actions">
						<a href="{{ product.url }}" class="pausa-cta__btn">Añadir al carrito</a>
						<a href="{{ store.products_url }}" class="pausa-cta__btn pausa-cta__btn--ghost">Ver tienda</a>
					</div>
				</div>
			</div>
		</div>
	</section>
	<script>
	(function(){
		var media = document.querySelector('.js-pausa-cta-crema-fade');
		if(!media) return;
		var imgs = media.querySelectorAll('.pausa-cta__fade-img');
		if(imgs.length < 2) return;
		var i = 0;
		setInterval(function(){
			imgs[i].classList.remove('is-active');
			i = (i + 1) % imgs.length;
			imgs[i].classList.add('is-active');
		}, 3500);
	})();
	</script>
{% endif %}
