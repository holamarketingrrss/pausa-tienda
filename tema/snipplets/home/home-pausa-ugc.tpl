{# ==== Pausa: Creadoras / contenido UGC (replica de enjoypausa.com) ==== #}
{% set pausa_ugc_items = [
	{ video: 'video/cami-ugc.webm', type: 'video/webm', poster: 'images/cami-ugc-poster.jpg' },
	{ video: 'video/maca-ugc.webm', type: 'video/webm', poster: 'images/maca-ugc-poster.jpg' },
	{ video: 'video/ugc-video-3.mp4', type: 'video/mp4', poster: 'images/ugc-video-3-poster.png' }
] %}
<section class="section-home pausa-section pausa-ugc" data-store="home-pausa-ugc">
	<div class="container reveal">
		<h2 class="h3 mb-4 text-center">Tu espacio de <strong>Pausa</strong></h2>
		<div class="pausa-ugc__grid">
			{% for item in pausa_ugc_items %}
				<div class="pausa-ugc__card">
					<video
						class="pausa-ugc__video"
						poster="{{ item.poster | static_url }}"
						controls
						playsinline
						preload="none">
						<source src="{{ item.video | static_url }}" type="{{ item.type }}">
					</video>
				</div>
			{% endfor %}
		</div>
	</div>
</section>
