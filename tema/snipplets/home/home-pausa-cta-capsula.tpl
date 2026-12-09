{# ==== Pausa: CTA de la Cápsula Summer 2027, con carrusel fade de fotos curadas ==== #}
{% set pausa_capsula_category = null %}
{% for top in categories %}
	{% if pausa_capsula_category is null and top.name == 'Cápsula Summer 2027' %}{% set pausa_capsula_category = top %}{% endif %}
	{% for sub in top.subcategories %}
		{% if pausa_capsula_category is null and sub.name == 'Cápsula Summer 2027' %}{% set pausa_capsula_category = sub %}{% endif %}
	{% endfor %}
{% endfor %}

{% if pausa_capsula_category %}
	{% set pausa_capsula_images = [
		'images/cta-summer-campera.webp',
		'images/cta-summer-gorra.webp',
		'images/cta-summer-toallon.webp',
		'images/cta-summer-gorra-2.webp',
		'images/cta-summer-toallon-2.webp'
	] %}

	<section class="section-home pausa-cta pausa-cta--capsula" data-store="home-pausa-cta-capsula">
		<div class="container reveal">
			<div class="pausa-cta__inner">
				<div class="pausa-cta__media pausa-cta__media--fade js-pausa-fade-media">
					{% for img in pausa_capsula_images %}
						<img class="pausa-cta__fade-img{% if loop.first %} is-active{% endif %}" src="{{ img | static_url }}" alt="Cápsula Summer 2027"{% if not loop.first %} loading="lazy"{% endif %}>
					{% endfor %}
				</div>
				<div class="pausa-cta__info">
					<p class="pausa-cta__eyebrow">Edición limitada</p>
					<h2 class="pausa-cta__title">Cápsula Summer 2027</h2>
					<p class="pausa-cta__from">Camperas, gorras y toallones intervenidos a mano, cada uno con un producto Pausa full size a elección. Piezas únicas: no hay dos diseños iguales.</p>
					<div class="pausa-cta__actions">
						<a href="{{ pausa_capsula_category.url }}" class="pausa-cta__btn">Ver cápsula</a>
						<a href="{{ store.products_url }}" class="pausa-cta__btn pausa-cta__btn--ghost">Ver tienda</a>
					</div>
				</div>
			</div>
		</div>
	</section>
	<script>
	(function(){
		var media = document.querySelector('.js-pausa-fade-media');
		if(!media) return;
		var imgs = media.querySelectorAll('.pausa-cta__fade-img');
		if(imgs.length < 2) return;
		var i = 0;
		setInterval(function(){
			imgs[i].classList.remove('is-active');
			i = (i + 1) % imgs.length;
			imgs[i].classList.add('is-active');
		}, 2600);
	})();
	</script>
{% endif %}
