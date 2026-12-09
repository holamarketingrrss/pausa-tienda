{# ==== Pausa: Comparativa — código original de enjoypausa.com (.cmp2) ==== #}
<section class="cmp2" aria-labelledby="cmp2-title" data-store="home-pausa-comparison">
	<header class="cmp2-head">
		<h2 id="cmp2-title">Lo que nos diferencia</h2>
		<p class="cmp2-sub">Menos productos. Menos irritación. <strong class="cmp2-accent">Más claridad.</strong></p>
	</header>

	<div class="cmp2-card" data-animate>
		<div class="cmp2-header">
			<div class="cmp2-col col--muted">
				<div class="head-inner">
					<img class="cmp2-img" src="{{ 'images/envaso-generico.jpg' | static_url }}" alt="Producto cosmética tradicional">
					<h3>Cuidado tradicional</h3>
				</div>
			</div>
			<div class="cmp2-col col--highlight" aria-label="Columna destacada: Pausa">
				<div class="pill">
					<div class="head-inner">
						<img class="cmp2-img" src="{{ 'images/pausa.jpg' | static_url }}" alt="Producto cosmética Pausa">
						<h3>Pausa</h3>
					</div>
				</div>
			</div>
		</div>

		<div class="cmp2-table">

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x" aria-hidden="true"></span>
					<span>Rutinas de 5, 6 o más productos para obtener resultados.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check" aria-hidden="true"></span>
					<span><strong>Rutinas simplificadas:</strong> pocos productos multifunción para reducir pasos sin resignar cuidado y sostener en el tiempo</span>
				</div>
			</div>

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x"></span>
					<span>Fórmulas pensadas para la piel promedio.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check"></span>
					<span><strong>Fórmulas enfocadas en pieles sensibles.</strong> La tolerancia y el bienestar son el punto de partida</span>
				</div>
			</div>

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x"></span>
					<span>Ingredientes agregados por tendencia o marketing.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check"></span>
					<span><strong>Cada ingrediente tiene una función real y comprobada.</strong> Si no aporta valor, queda afuera</span>
				</div>
			</div>

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x"></span>
					<span>Más productos para comprar, almacenar y combinar sin sentido.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check"></span>
					<span><strong>Menos productos, más simplicidad y trabajo en equipo entre ellos.</strong> Rostro y cuerpo</span>
				</div>
			</div>

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x"></span>
					<span>Se enfoca en corregir &ldquo;imperfecciones&rdquo; o &ldquo;problemas&rdquo;.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check"></span>
					<span><strong>Nos enfocamos en acompañar el bienestar y la salud de la piel.</strong> El cuidado como disfrute, no como exigencia</span>
				</div>
			</div>

			<div class="cmp2-row">
				<div class="cmp2-cell col--muted">
					<span class="icon x"></span>
					<span>Producción descartable y recambio constante.</span>
				</div>
				<div class="cmp2-cell col--highlight">
					<span class="icon check"></span>
					<span><strong>Miramos el consumo con responsabilidad:</strong> producción más consciente, reciclable y duradera</span>
				</div>
			</div>

		</div>
	</div>
</section>

<style>
.cmp2 {
	--cmp2-txt: #061D39;
	--cmp2-bg: #ffffff;
	--cmp2-accent: #ECC165;
	--cmp2-tint: #FDF5E1;
	--cmp2-line: rgba(6,29,57,.12);
	--cmp2-muted: rgba(6,29,57,.50);
	--cmp2-radius: 22px;
	--cmp2-header-bg: #F6F8FB;
	font-family: 'Lexend', system-ui, Arial, sans-serif;
	color: var(--cmp2-txt);
	background: var(--cmp2-bg);
	max-width: var(--pausa-content-width, 1100px);
	margin-left: auto;
	margin-right: auto;
	padding-left: 20px;
	padding-right: 20px;
	padding-bottom: 56px;
}
.cmp2-head { text-align: center; margin-bottom: 18px; }
.cmp2-head h2 { margin: 0; font-size: clamp(26px,2.8vw,34px); line-height: 1.1; font-weight: 700; letter-spacing: -1px; font-family: 'Lexend'; }
.cmp2-sub { margin: 6px 0 0; opacity: .9; }
.cmp2 .cmp2-accent { color: #4D654E; }

.cmp2-card {
	position: relative; border-radius: var(--cmp2-radius); border: 1px solid var(--cmp2-line);
	overflow: hidden; background: #fff; box-shadow: 0 10px 30px rgba(6,29,57,.08);
	transform: translateY(8px); opacity: 0; transition: transform .6s cubic-bezier(.21,1,.21,1), opacity .6s ease;
}
.cmp2-card.in { transform: none; opacity: 1; }

.cmp2-header {
	display: grid; grid-template-columns: 1fr 1fr; align-items: stretch; position: relative;
	background: var(--cmp2-header-bg);
	padding: 22px 16px; border-bottom: 1px solid var(--cmp2-line);
}
.cmp2 .cmp2-col { display: flex; align-items: stretch; min-width: 0; }
.cmp2 .head-inner {
	flex: 1; width: 100%; height: 100%;
	display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 10px;
	text-align: center;
	background: #fff;
	border: 1px solid var(--cmp2-line);
	border-radius: 18px;
	padding: 16px;
	box-shadow: 0 12px 28px rgba(6,29,57,.10);
	min-height: 220px;
	box-sizing: border-box;
}
.cmp2 .cmp2-col h3 { margin: 0; font-weight: 700; letter-spacing: .3px; font-size: clamp(18px,1.4vw,22px); line-height: 1.15; }
.cmp2 .col--muted h3 { color: var(--cmp2-muted); }

.cmp2-img {
	width: 160px; height: 110px; object-fit: contain; object-position: center;
	background: transparent; border: 0; border-radius: 0; box-shadow: none;
}

.cmp2 .pill { display: flex; flex: 1; padding: 0; background: transparent; border: 0; box-shadow: none; position: static; }
.cmp2 .pill .head-inner { flex: 1; }
.cmp2 .col--highlight .head-inner { box-shadow: 0 12px 28px rgba(6,29,57,.14), 0 0 0 2px var(--cmp2-accent) inset; }

.cmp2-table { display: flex; flex-direction: column; background: #fff; }
.cmp2-row { display: grid; grid-template-columns: 1fr 1fr; border-bottom: 1px solid var(--cmp2-line); min-width: 0; }
.cmp2-row:last-child { border-bottom: 0; }
.cmp2-cell { display: flex; align-items: center; gap: 10px; padding: 18px 16px; font-size: clamp(14px,1.5vw,16px); line-height: 1.35; min-width: 0; }
.cmp2 .col--muted { color: var(--cmp2-muted); }
.cmp2-table .col--highlight { background: linear-gradient(0deg, var(--cmp2-tint), var(--cmp2-tint)); border-left: 1px solid var(--cmp2-line); }
.cmp2-header .col--highlight { background: transparent; border-left: 0; }

.cmp2 .icon { width: 22px; height: 22px; display: inline-grid; place-items: center; border-radius: 50%; border: 2px solid currentColor; flex: 0 0 22px; position: relative; }
.cmp2 .icon.check { color: var(--cmp2-accent); }
.cmp2 .icon.check::before { content: ""; width: 10px; height: 6px; border-left: 2px solid var(--cmp2-txt); border-bottom: 2px solid var(--cmp2-txt); transform: rotate(-45deg) translateY(-1px); display: block; }
.cmp2 .icon.x { color: var(--cmp2-muted); }
.cmp2 .icon.x::before, .cmp2 .icon.x::after { content: ""; position: absolute; width: 10px; height: 2px; background: currentColor; }
.cmp2 .icon.x::before { transform: rotate(45deg); }
.cmp2 .icon.x::after { transform: rotate(-45deg); }

@media (max-width: 820px) {
	.cmp2-header { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; align-items: stretch; padding: 16px 12px; }
	.cmp2 .cmp2-col { display: flex; margin: 0; }
	.cmp2 .cmp2-col .head-inner { min-height: 200px; padding: 12px 10px; gap: 8px; }
	.cmp2 .cmp2-col h3 { font-size: clamp(16px,4.6vw,20px); line-height: 1.1; margin-top: 2px; }
	.cmp2-img { max-width: 72%; height: auto; margin: 0 auto; display: block; }
	.cmp2-header .col--highlight { border-top: 0; background: transparent; }
	.cmp2-row { grid-template-columns: 1fr 1fr; }
	.cmp2-cell { padding: 16px 12px; font-size: 14px; }
	.cmp2-table .col--highlight { background: var(--cmp2-tint); border-left: 1px solid var(--cmp2-line); }
}

@media (max-width: 380px) {
	.cmp2 .cmp2-col h3 { font-size: 14px; }
	.cmp2-img { max-width: 64%; }
}

@media (max-width: 560px) {
	/* Mobile: como en el sitio original, cada fila se apila en una sola
	   columna (primero el ítem tradicional, después el de Pausa) en vez
	   de dos columnas comprimidas una al lado de la otra. */
	.cmp2-row { grid-template-columns: 1fr; }
	.cmp2-table .col--highlight { border-left: 0; border-top: 1px solid var(--cmp2-line); }
}

@media (prefers-reduced-motion: reduce) {
	.cmp2 * { transition: none !important; animation: none !important; }
}
</style>

<script>
(function(){
	var el = document.querySelector('.cmp2-card');
	if (!el) return;
	var obs = new IntersectionObserver(function(entries){
		if (entries[0].isIntersecting) { el.classList.add('in'); obs.disconnect(); }
	}, { threshold: .2 });
	obs.observe(el);
})();
</script>
<script>
(function(){
	function equalizeCmp2Header(){
		var cards = document.querySelectorAll('.cmp2-header .head-inner');
		if (!cards.length) return;
		cards.forEach(function(c){ c.style.minHeight = ''; });
		var h = 0;
		cards.forEach(function(c){ h = Math.max(h, c.getBoundingClientRect().height); });
		h = Math.ceil(h);
		cards.forEach(function(c){ c.style.minHeight = h + 'px'; });
	}
	var run = function(){ requestAnimationFrame(equalizeCmp2Header); };
	(document.readyState === 'loading')
		? document.addEventListener('DOMContentLoaded', run)
		: run();
	window.addEventListener('resize', run);
	window.addEventListener('orientationchange', run);
	if (document.fonts && document.fonts.ready) document.fonts.ready.then(run);
	document.querySelectorAll('.cmp2-header img').forEach(function(img){
		if (!img.complete) img.addEventListener('load', run, { once: true });
	});
	setTimeout(run, 300);
})();
</script>
