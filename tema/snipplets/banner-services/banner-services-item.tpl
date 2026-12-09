{% if banner == 'banner_services_02' %}
	{% set pausa_service_icon = 'images/icon-pagos.svg' %}
{% elseif banner == 'banner_services_03' %}
	{% set pausa_service_icon = 'images/icon-ingredientes.svg' %}
{% else %}
	{% set pausa_service_icon = 'images/icon-envios.svg' %}
{% endif %}
<div class="swiper-slide col-auto w-md-auto {% if num_banners_services == 1 %}mw-md-100 px-3 px-md-0{% elseif num_banners_services == 2 %}mw-md-50{% elseif num_banners_services == 3 %}mw-md-33{% else %}mw-md-25{% endif %} p-2{% if loop.last %} mr-md-0{% endif %}">
    {% if banner_services_url %}
        <a href="{{ banner_services_url | setting_url }}" class="pausa-services-card">
    {% else %}
        <div class="pausa-services-card">
    {% endif %}
            <img class="pausa-services-card__icon" src="{{ pausa_service_icon | static_url }}" alt="" width="40" height="40" loading="lazy">
            {% if banner_services_title %}
                <h3 class="h6 font-weight-bold mb-1">{{ banner_services_title }}</h3>
            {% endif %}
            {% if banner_services_description %}
                <p class="m-0 service-text">{{ banner_services_description }}</p>
            {% endif %}
    {% if banner_services_url %}
        </a>
    {% else %}
        </div>
    {% endif %}
</div>
