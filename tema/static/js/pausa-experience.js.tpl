/* ==== Pausa Experience: back-to-top, scroll-reveal ==== */
(function () {
	'use strict';

	function ready(fn) {
		if (document.readyState !== 'loading') fn();
		else document.addEventListener('DOMContentLoaded', fn);
	}

	var ICON_UP = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19V5M5 12l7-7 7 7"/></svg>';

	function initBackToTop() {
		var btn = document.createElement('button');
		btn.type = 'button';
		btn.className = 'pausa-fab pausa-back-top';
		btn.setAttribute('aria-label', 'Volver arriba');
		btn.innerHTML = ICON_UP;

		btn.addEventListener('click', function () {
			window.scrollTo({ top: 0, behavior: 'smooth' });
		});

		var ticking = false;
		function toggleVisibility() {
			if (window.scrollY > 500) btn.classList.add('is-visible');
			else btn.classList.remove('is-visible');
			ticking = false;
		}
		window.addEventListener('scroll', function () {
			if (!ticking) {
				window.requestAnimationFrame(toggleVisibility);
				ticking = true;
			}
		}, { passive: true });

		document.body.appendChild(btn);
	}

	function initScrollReveal() {
		var autoTargets = document.querySelectorAll(
			'.section-home, .pausa-benefits__card, .pausa-reviews__card, .pausa-comparison__table, .pausa-faq__item, .pausa-product-hero, .pausa-products__card'
		);
		autoTargets.forEach(function (el) {
			if (!el.classList.contains('reveal') && !el.closest('.reveal')) {
				el.classList.add('reveal');
			}
		});

		var counters = new WeakMap();
		function staggerDelay(el) {
			var parent = el.parentElement;
			var n = counters.get(parent) || 0;
			counters.set(parent, n + 1);
			return Math.min(n * 60, 360);
		}

		if (!('IntersectionObserver' in window)) {
			document.querySelectorAll('.reveal').forEach(function (el) {
				el.classList.add('revealed');
			});
			return;
		}

		var observer = new IntersectionObserver(function (entries) {
			entries.forEach(function (entry) {
				if (entry.isIntersecting) {
					var el = entry.target;
					el.style.setProperty('--reveal-delay', staggerDelay(el) + 'ms');
					el.classList.add('revealed');
					observer.unobserve(el);
				}
			});
		}, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });

		document.querySelectorAll('.reveal').forEach(function (el) {
			observer.observe(el);
		});
	}

	ready(function () {
		initBackToTop();
		initScrollReveal();
	});
})();
