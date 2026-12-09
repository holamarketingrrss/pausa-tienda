{# ==== Pausa: Testimonios de clientes (replica de enjoypausa.com, carrusel horizontal real) ==== #}
{% set pausa_reviews_items = [
	{ text: 'La crema es espectacular!!! Deja la piel con un brillo alucinante!!! Ya la pedí dos veces y me hice fan! Llega super rápido y con un packaging hermoso!! La súper recomiendo!', name: 'Dolores' },
	{ text: 'Me gusta porque mejora la textura y el aspecto natural de la piel.', name: 'Vero Rodriguez' },
	{ text: 'Me gusta mucho usarla de día desde la mañana, me gusta la textura, el olor, es refrescante. Me da un buen aspecto a la piel, se la ve hidratada y fresca !! Super recomendable!!! Ya es parte de mi rutina!', name: 'Silvina Pannunzio' },
	{ text: 'Estoy usando la crema hidratante hace unas semanas y me resulta ideal para mi piel grasa porque es liviana, se absorbe rápido y no deja sensación pegajosa. La uso todos los días y noto la piel más equilibrada.', name: 'Lucrecia' },
	{ text: 'Es una crema de textura muy ligera que no me deja la sensación de cara grasosa y brillosa, sino todo lo contrario: me quita la sensación de tirantez durante todo el día.', name: 'Regina Dupleix' },
	{ text: 'Hace 4 meses que la uso. Solo uso Pausa, no hago mil pasos de rutina ni nada. Te deja la piel super humectada sin dejar sensación de grasitud. Además es muy rendidora. Tema aparte lo rico que huele!', name: 'Euge.t' },
	{ text: 'Me encanta porque hidrata y realza el aspecto natural y suave de la piel.', name: 'Vero' },
	{ text: 'La crema esta muy bien formulada. Hidrata todo el día, tanto en invierno como en verano, porque hidrata mucho pero no es grasosa. Es fluída, se esparce muy bien y no deja oleosidad ni brillo.', name: 'Matilde' },
	{ text: 'Con pausa descubrí que la piel puede estar luminosa y saludable con tan solo un simple paso, es liviana para uso diario y lo más importante es natural.', name: 'Silvana G' },
	{ text: 'La crema me encanta. Tiene una textura super liviana, con un aroma riquísimo y la piel queda super suave. Se ve mucho mas hidratada y luminosa.', name: 'Maria Fernanda Maisano' },
	{ text: 'La crema es una locura! Tiene rico olor y me simplifica la rutina como ninguna otra crema! Recomiendo honestamente!!!', name: 'Yvette' },
	{ text: 'Es liviana y deja la piel súper suave y luminosa! Además de venir con una excelente presentación!!', name: 'Sole F' },
	{ text: 'La hidratación es muy buena, sobre todo para usar de día y de noche. Deja la piel cómoda, elástica y con un brillo natural muy lindo.', name: 'Sofia M.' },
	{ text: 'Perfecta para piel sensible. No me irritó y deja la piel súper suave.', name: 'Camila A.' },
	{ text: 'Deja la piel nutrida y fresca, sin sensación grasosa.', name: 'Florencia V.' }
] %}
<section class="section-home pausa-section pausa-reviews" data-store="home-pausa-reviews">
	<div class="container reveal">
		<p class="font-small mb-1 text-center pausa-reviews__eyebrow">Testimonios de clientes</p>
		<h2 class="h3 mb-4 text-center">¿Qué dicen de PAUSA?</h2>
	</div>
	<div class="pausa-reviews__wrap">
		<button type="button" class="pausa-reviews__arrow pausa-reviews__arrow--prev js-pausa-reviews-prev" aria-label="Anterior">&#8249;</button>
		<div class="pausa-reviews__track js-pausa-reviews-track">
			{% for item in pausa_reviews_items %}
				<blockquote class="pausa-reviews__card">
					<p class="pausa-reviews__quote">{{ item.text }}</p>
					<cite class="pausa-reviews__name">{{ item.name }}</cite>
				</blockquote>
			{% endfor %}
		</div>
		<button type="button" class="pausa-reviews__arrow pausa-reviews__arrow--next js-pausa-reviews-next" aria-label="Siguiente">&#8250;</button>
	</div>
</section>
<script>
(function(){
	var track = document.querySelector('.js-pausa-reviews-track');
	if(!track) return;
	var step = function(){ return track.querySelector('.pausa-reviews__card').offsetWidth + 18; };
	var prev = document.querySelector('.js-pausa-reviews-prev');
	var next = document.querySelector('.js-pausa-reviews-next');

	function advance(){
		var atEnd = track.scrollLeft + track.clientWidth >= track.scrollWidth - 4;
		track.scrollTo({ left: atEnd ? 0 : track.scrollLeft + step(), behavior: 'smooth' });
	}
	if(prev) prev.addEventListener('click', function(){ track.scrollBy({ left: -step(), behavior: 'smooth' }); });
	if(next) next.addEventListener('click', function(){ advance(); });

	var AUTO_MS = 3200;
	var timer = null;
	function start(){
		if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
		stop();
		timer = setInterval(advance, AUTO_MS);
	}
	function stop(){
		if (timer) { clearInterval(timer); timer = null; }
	}
	track.addEventListener('mouseenter', stop);
	track.addEventListener('mouseleave', start);
	track.addEventListener('touchstart', stop, { passive: true });
	track.addEventListener('touchend', function(){ setTimeout(start, 2500); });
	start();
})();
</script>
