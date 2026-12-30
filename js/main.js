/**
 * @file js/main.js
 * Lightweight vanilla JS enhancements for UoMosulTheme2.0.
 */
(function () {
	'use strict';

	document.addEventListener('DOMContentLoaded', function () {
		// 1. Unified rAF-throttled scroll handler (sticky header + GPU-composited reading progress)
		var header = document.querySelector('.q1-header');
		var progressBar = document.querySelector('.q1-reading-progress');
		if (header || progressBar) {
			var ticking = false;
			var updateOnScroll = function () {
				ticking = false;
				var scrollY = window.scrollY || window.pageYOffset;
				if (header) {
					header.classList.toggle('is-scrolled', scrollY > 12);
				}
				if (progressBar) {
					var docHeight = document.documentElement.scrollHeight - window.innerHeight;
					var ratio = docHeight > 0 ? Math.min(1, Math.max(0, scrollY / docHeight)) : 0;
					progressBar.style.transform = 'scaleX(' + ratio + ')';
				}
			};
			var onScroll = function () {
				if (!ticking) {
					ticking = true;
					window.requestAnimationFrame(updateOnScroll);
				}
			};
			window.addEventListener('scroll', onScroll, { passive: true });
			updateOnScroll();
		}

		// 2. Mobile navigation drawer toggle
		var toggleBtn = document.querySelector('.q1-mobile-toggle');
		var navBar = document.querySelector('.q1-nav-bar');
		if (toggleBtn && navBar) {
			toggleBtn.addEventListener('click', function () {
				var expanded = toggleBtn.getAttribute('aria-expanded') === 'true';
				toggleBtn.setAttribute('aria-expanded', String(!expanded));
				navBar.classList.toggle('is-open', !expanded);
			});
		}

		// 3. One-click DOI copy button
		var copyButtons = document.querySelectorAll('[data-q1-copy]');
		copyButtons.forEach(function (btn) {
			btn.addEventListener('click', function () {
				var text = btn.getAttribute('data-q1-copy');
				if (!text || !navigator.clipboard) return;
				var original = btn.textContent;
				var copiedLabel = btn.getAttribute('data-q1-copied') || 'Copied!';
				navigator.clipboard.writeText(text).then(function () {
					btn.textContent = copiedLabel;
					setTimeout(function () {
						btn.textContent = original;
					}, 1800);
				});
			});
		});
	});
})();
