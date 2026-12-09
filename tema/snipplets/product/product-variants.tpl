<div class="js-product-variants {% if quickshop %}js-product-quickshop-variants{% endif %} form-row mb-2">
	{% set has_size_variations = false %}
	{% if settings.bullet_variants %}
		{% set hidden_variant_select = ' d-none' %}
	{% endif %}
	{% for variation in product.variations %}
		{% if variation.name in ['Talle', 'Talla', 'Tamanho', 'Size'] %}
			{% set has_size_variations = true %}
		{% endif %}

		{% set is_hidden_select = false %}
		{% if settings.image_color_variants and not (settings.bullet_variants)  %}
			{% if variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] %}
				{% set hidden_variant_select = ' d-none' %}
				{% set is_hidden_select = true %}
			{% else %}
				{% set hidden_variant_select = ' d-block' %}
			{% endif %}
		{% endif %}

		{% set is_button_variant = settings.bullet_variants or (settings.image_color_variants and variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño']) %}

		<div class="js-product-variants-group {% if variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] %}js-color-variants-container{% endif %} {% if settings.bullet_variants or settings.image_color_variants %}col-12 {% if is_hidden_select or settings.bullet_variants %}mb-2{% endif %}{% endif %} {% if is_button_variant and show_size_guide and settings.size_guide_url and has_size_variations and loop.last %}mb-0{% endif %} {% if not is_button_variant %}{% if loop.length == 1 or loop.length == 3 or settings.image_color_variants %}col-md-8{% else %}col-6{% endif %}{% endif %}" data-variation-id="{{ variation.id }}">
			{% if quickshop %}
				{% embed "snipplets/forms/form-select.tpl" with{select_label: true, select_label_name: '' ~ variation.name ~ '', select_for: 'variation_' ~ loop.index , select_id: 'variation_' ~ loop.index, select_name: 'variation' ~ '[' ~ variation.id ~ ']', select_group_custom_class: hidden_variant_select, select_custom_class: 'js-variation-option js-refresh-installment-data'} %}
					{% block select_options %}
						{% for option in variation.options %}
							<option value="{{ option.id }}" {% if product.default_options[variation.id] is same as(option.id) %}selected="selected"{% endif %}{% if option.name == 'Protector solar' %} disabled{% endif %}>{{ option.name }}{% if option.name == 'Protector solar' %} (próximamente){% endif %}</option>
						{% endfor %}
					{% endblock select_options%}
				{% endembed %}
			{% else %}
				{% embed "snipplets/forms/form-select.tpl" with{select_label: true, select_label_name: '' ~ variation.name ~ '', select_for: 'variation_' ~ loop.index , select_id: 'variation_' ~ loop.index, select_name: 'variation' ~ '[' ~ variation.id ~ ']', select_custom_class: 'js-variation-option js-refresh-installment-data', select_group_custom_class: hidden_variant_select} %}
					{% block select_options %}
						{% for option in variation.options %}
							<option value="{{ option.id }}" {% if product.default_options[variation.id] is same as(option.id) %}selected="selected"{% endif %}{% if option.name == 'Protector solar' %} disabled{% endif %}>{{ option.name }}{% if option.name == 'Protector solar' %} (próximamente){% endif %}</option>
						{% endfor %}
					{% endblock select_options%}
				{% endembed %}
			{% endif %}
			{% if is_button_variant %}
				<label class="form-label">{{ variation.name }}: <strong class="js-insta-variation-label">{{ product.default_options[variation.id] }}</strong></label>
				{% for option in variation.options %}
					{# Pausa: el protector solar todavía no ingresó (pedido de Sofi): botón bloqueado con "Próximamente". Para habilitarlo, borrar este if. #}
					{% if option.name == 'Protector solar' %}
						<span class="btn btn-variant pausa-variant-soon" aria-disabled="true" title="Protector solar - Próximamente"><span class="btn-variant-content">{{ option.name }} <small>Próximamente</small></span></span>
					{% else %}
					<a data-option="{{ option.id }}" class="js-insta-variant btn btn-variant{% if product.default_options[variation.id] is same as(option.id) %} selected{% endif %}{% if variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] %} {% if option.custom_data or settings.image_color_variants %}btn-variant-color{% endif %} p-0{% endif %}" title="{{ option.name }}" data-option="{{ option.id }}" data-variation-id="{{ variation.id }}">
						<span class="btn-variant-content {% if settings.image_color_variants and variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] %} btn-variant-content-square{% endif %}"{% if option.custom_data and variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] and (settings.bullet_variants and not settings.image_color_variants) %} style="background: {{ option.custom_data }}; border: 1px solid #eee"{% endif %} data-name="{{ option.name }}">
							{% if settings.image_color_variants and variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño'] %}
								{% if product.default_options[variation.id] is same as(option.id) %}
									<img src="{{ 'images/empty-placeholder.png' | static_url }}" data-src="{{ product.featured_variant_image | product_image_url('thumb')}}" data-sizes="auto" class="lazyload img-absolute-centered-vertically" {% if image.alt %}alt="{{image.alt}}"{% endif %} />
								{% else %}
									{% for variant in product.variants if (variant.option1 == option.id) or (variant.option2 == option.id) or (variant.option3 == option.id) %}
										{% if loop.first %}
											<img src="{{ 'images/empty-placeholder.png' | static_url }}" data-src="{{ variant.image | product_image_url('thumb') }}" data-sizes="auto" class="lazyload img-absolute-centered-vertically" />
										{% endif %}
									{% endfor %}
								{% endif %}
							{% endif %}
							{% if not(variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño']) or ((variation.name in ['Color', 'Cor', 'Collar', 'Botella', 'Gorra', 'Campera', 'Bolso', 'Diseno', 'Diseño']) and not option.custom_data and not settings.image_color_variants) %}
								{{ option.name }}
							{% endif %}
						</span>
					</a>
					{% endif %}
				{% endfor %}
			{% endif %}
		</div>
	{% endfor %}
	{% if show_size_guide and settings.size_guide_url and has_size_variations %}
		{% set has_size_guide_page_finded = false %}
		{% set size_guide_url_handle = settings.size_guide_url | trim('/') | split('/') | last %}

		{% for page in pages if page.handle == size_guide_url_handle and not has_size_guide_page_finded %}
			{% set has_size_guide_page_finded = true %}
			{% if has_size_guide_page_finded %}
				<a data-toggle="#size-guide-modal" data-modal-url="modal-fullscreen-size-guide" class="js-modal-open js-fullscreen-modal-open col-12 pb-2 {% if settings.bullet_variants %}mt-1 mb-3{% endif %}">
					<span class="btn-link font-small">{{ 'Guía de talles' | translate }}</span>
				</a>
				{% embed "snipplets/modal.tpl" with{modal_id: 'size-guide-modal',modal_class: 'bottom-md', modal_position: 'right modal-centered-md', modal_transition: 'slide', modal_header_title: true, modal_width: 'centered', modal_mobile_full_screen: 'true'} %}
					{% block modal_head %}
						{{ 'Guía de talles' | translate }}
					{% endblock %}
					{% block modal_body %}
						<div class="user-content">
							{{ page.content }}
						</div>
					{% endblock %}
				{% endembed %}
			{% endif %}
		{% endfor %}
	{% endif %}
</div>

{# Pausa: las miniaturas de "Diseño" muestran la foto de la variante de ese diseño (Twig no expone option0 de la variante, así que se completa con los datos de variantes de la página) #}
<script>
(function(){
	function fix(){
		var holder = document.querySelector('[data-variants]');
		if(!holder) return;
		var vs; try { vs = JSON.parse(holder.getAttribute('data-variants')); } catch(e) { return; }
		document.querySelectorAll('.js-insta-variant.btn-variant-color').forEach(function(a){
			var name = a.getAttribute('data-option'), idx = a.getAttribute('data-variation-id');
			var v = vs.find(function(x){ return x['option' + idx] === name && x.image_url; });
			var img = a.querySelector('img');
			if(!v || !img) return;
			var url = v.image_url.replace(/-\d+-\d+(\.\w+)$/, '-100-0$1');
			img.setAttribute('data-src', url);
			img.src = url;
		});
	}
	if(document.readyState === 'loading') document.addEventListener('DOMContentLoaded', fix); else fix();
})();
</script>
