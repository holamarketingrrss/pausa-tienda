{# Detect presence of features that remove empty placeholders #}

{% set has_main_slider = settings.slider and settings.slider is not empty %}
{% set has_mobile_slider = settings.toggle_slider_mobile and settings.slider_mobile and settings.slider_mobile is not empty %}
{% set has_video = settings.video_embed %}
{% set has_main_categories = settings.main_categories and settings.slider_categories and settings.slider_categories is not empty %}
{% set has_banners = settings.banner and settings.banner is not empty %}
{% set has_promotional_banners = settings.banner_promotional and settings.banner_promotional is not empty %}
{% set has_news_banners = settings.banner_news and settings.banner_news is not empty %}
{% set has_image_and_text_module = settings.module and settings.module is not empty %}
{% set has_brands = settings.brands and settings.brands is not empty %}
{% set has_informative_banners = settings.banner_services and (settings.banner_services_01_title or settings.banner_services_02_title or settings.banner_services_03_title or settings.banner_services_01_description or settings.banner_services_02_description or settings.banner_services_03_description) %}
{% set has_instafeed = settings.show_instafeed and store.instagram and store.hasInstagramToken() %}
{% set has_institutional_message = settings.institutional_subtitle or settings.institutional_message or settings.institutional_text %}
{% set has_welcome_message = settings.welcome_message %}

{% set has_testimonial_01 = settings.testimonial_01_description or settings.testimonial_01_name or "testimonial_01.jpg" | has_custom_image %}
{% set has_testimonial_02 = settings.testimonial_02_description or settings.testimonial_02_name or "testimonial_02.jpg" | has_custom_image %}
{% set has_testimonial_03 = settings.testimonial_03_description or settings.testimonial_03_name or "testimonial_03.jpg" | has_custom_image %}
{% set has_testimonials = has_testimonial_01 or has_testimonial_02 or has_testimonial_03 %}

{% set show_help = not (has_main_slider or has_mobile_slider or has_video or has_main_categories or has_banners or has_promotional_banners or has_news_banners or has_image_and_text_module or has_brands or has_informative_banners or has_instafeed or has_testimonials or has_institutional_message or has_welcome_message) and not has_products %}

{% set show_component_help = params.preview %}

{% if show_help or show_component_help %}
    {% include "snipplets/svg/empty-placeholders.tpl" %}
{% endif %}

{% set newArray = [] %}
<div class="js-home-sections-container home-sections-container {% if settings.head_transparent %}home-sections-container{% endif %}">
	{% for i in 1..20 %}
        {% set section = 'home_order_position_' ~ i %}
        {% set section_select = attribute(settings, section) %}

        {% if section_select not in newArray %}
            {% if section_select != 'informatives' and section_select != 'newsletter' %}
                {% include 'snipplets/home/home-section-switch.tpl' %}
            {% endif %}
            {% set newArray = newArray|merge([section_select]) %}
        {% endif %}

    {% endfor %}

    {# A partir de acá el orden replica exactamente al de enjoypausa.com:
       Nuestros productos > Beneficios > Testimonios > Lo que nos diferencia >
       CTA crema > (CTA cápsula, no existe en el original pero va acá) >
       Tu espacio de Pausa > FAQ > Envíos/pagos/ingredientes > CTA crema (se
       repite, igual que en el original) #}
    {% include 'snipplets/home/home-pausa-products.tpl' %}
	{% include 'snipplets/home/home-pausa-benefits.tpl' %}
	{% include 'snipplets/home/home-pausa-reviews.tpl' %}
	{% include 'snipplets/home/home-pausa-comparison.tpl' %}
    {# Los dos CTA comparten un mismo fondo con degradado para que no se
       vea un corte entre uno y el otro #}
    <div class="pausa-cta-shared-bg">
        {% include 'snipplets/home/home-pausa-cta.tpl' %}
        {% include 'snipplets/home/home-pausa-cta-capsula.tpl' %}
    </div>
    {% include 'snipplets/home/home-pausa-ugc.tpl' %}
	{% include 'snipplets/home/home-pausa-faq.tpl' %}
    {% include 'snipplets/banner-services/banner-services.tpl' %}
    {% include 'snipplets/home/home-newsletter.tpl' %}

    {#  **** Hidden Sections ****  #}
    {% if show_component_help %}
        <div style="display:none">
            {% for section_select in ['slider', 'main_categories', 'welcome', 'institutional', 'products', 'informatives', 'categories', 'main_product', 'new', 'video', 'sale', 'promotion', 'best_seller', 'instafeed', 'newsletter' , 'promotional', 'news_banners', 'brands' , 'testimonials', 'modules'] %}
                {% if section_select not in newArray %}
                    {% include 'snipplets/home/home-section-switch.tpl' %}
                {% endif %}
            {% endfor %}
        </div>
    {% endif %}
</div>

{% if settings.home_promotional_popup and ("home_popup_image.jpg" | has_custom_image or settings.home_popup_title or settings.home_popup_txt or settings.home_news_box or (settings.home_popup_btn and settings.home_popup_url)) %}
	{% include 'snipplets/home/home-popup.tpl' %}
{% endif %}

{# Pop-up "Kits for Pausa Lovers" (promo del mes) #}
{% include 'snipplets/home/home-promo-popup.tpl' %}
