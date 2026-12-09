{# ==== Pausa: Beneficios (replica exacta de enjoypausa.com, carrusel 3 por slide) ==== #}
{% set pausa_benefits_items = [
	{ icon: 'images/beneficio-4-pasos.png', title: 'Menos pasos. Más cuidado.', text: 'Creamos productos multifunción para rostro y cuerpo que simplifican tu rutina sin resignar eficacia.' },
	{ icon: 'images/beneficio-5-sensibles.png', title: 'Pensada para pieles sensibles', text: 'Formulamos priorizando la tolerancia, la seguridad y el bienestar de las pieles más delicadas.' },
	{ icon: 'images/beneficio-6-ingredientes.png', title: 'Ingredientes con propósito', text: 'Elegimos activos que cumplen una función real. Todo lo demás queda afuera.' },
	{ icon: 'images/beneficio-1-transparencia.png', title: 'Transparencia radical', text: 'Lo que leés en la etiqueta es exactamente lo que estás usando.' },
	{ icon: 'images/beneficio-2-bienestar.png', title: 'Bienestar sin exigencias', text: 'Creemos que el autocuidado debería acompañarte, no convertirse en otra obligación.' },
	{ icon: 'images/beneficio-3-planeta.png', title: 'Cuidar también el planeta', text: 'Envases reciclables, fórmulas responsables y decisiones conscientes en cada etapa.' }
] %}
<section class="section-home pausa-section pausa-benefits" data-store="home-pausa-benefits">
	<div class="container reveal">
		<h2 class="h3 mb-3 text-center">Beneficios</h2>
		<p class="font-small mb-4 text-center pausa-benefits__eyebrow">Una forma más simple de cuidar tu piel sensible.</p>
	</div>
	<div class="pausa-benefits__wrap">
		<button type="button" class="pausa-benefits__arrow pausa-benefits__arrow--prev js-pausa-benefits-prev" aria-label="Anterior">&#8249;</button>
		<div class="pausa-benefits__track js-pausa-benefits-track">
			{% for item in pausa_benefits_items %}
				<div class="pausa-benefits__card">
					<img class="pausa-benefits__icon" src="{{ item.icon | static_url }}" alt="{{ item.title }}" width="75" height="74" loading="lazy">
					<h3 class="h6 mb-2">{{ item.title }}</h3>
					<p class="font-small mb-0">{{ item.text }}</p>
				</div>
			{% endfor %}
		</div>
		<button type="button" class="pausa-benefits__arrow pausa-benefits__arrow--next js-pausa-benefits-next" aria-label="Siguiente">&#8250;</button>
	</div>
	<div class="pausa-benefits__dots js-pausa-benefits-dots"></div>
</section>
<script>
(function(){
	var track = document.querySelector('.js-pausa-benefits-track');
	if(!track) return;
	var prev = document.querySelector('.js-pausa-benefits-prev');
	var next = document.querySelector('.js-pausa-benefits-next');
	if(prev) prev.addEventListener('click', function(){ track.scrollBy({ left: -track.clientWidth, behavior: 'smooth' }); });
	if(next) next.addEventListener('click', function(){ track.scrollBy({ left: track.clientWidth, behavior: 'smooth' }); });

	/* Dots de paginación (mobile: páginas de 3 tarjetas) */
	var dotsWrap = document.querySelector('.js-pausa-benefits-dots');
	if (!dotsWrap) return;
	var pages = Math.ceil(track.children.length / 3);
	var dots = [];
	for (var i = 0; i < pages; i++){
		var d = document.createElement('button');
		d.type = 'button';
		d.className = 'pausa-benefits__dot' + (i === 0 ? ' active' : '');
		d.setAttribute('aria-label', 'Página ' + (i + 1));
		(function(i){
			d.addEventListener('click', function(){
				track.scrollTo({ left: track.clientWidth * i, behavior: 'smooth' });
			});
		})(i);
		dotsWrap.appendChild(d);
		dots.push(d);
	}
	track.addEventListener('scroll', function(){
		var page = Math.round(track.scrollLeft / track.clientWidth);
		dots.forEach(function(d, i){ d.classList.toggle('active', i === page); });
	}, { passive: true });
})();
</script>
