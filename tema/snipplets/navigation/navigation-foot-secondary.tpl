<ul class="list py-2 font-small">
	{% for item in menus[settings.footer_menu_secondary] %}
		<li class="footer-menu-item{% if loop.last %} mb-2{% endif %}">
	        {# Pausa: Tiendanube guarda los links al propio dominio como pausa24.mitiendanube.com; en el pie se muestran con enjoypausa.com #}
			{% set pausa_item_url = item.url %}
			{% if 'pausa24.mitiendanube.com' in item.url %}{% set pausa_item_url = 'https://enjoypausa.com' ~ (item.url | split('pausa24.mitiendanube.com') | last) %}{% endif %}
	        <a class="footer-menu-link" href="{{ pausa_item_url }}" {% if pausa_item_url | is_external %}target="_blank"{% endif %}>{{ item.name }}</a>
		</li>
	{% endfor %}
</ul>