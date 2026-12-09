# Actualiza "Llavero intervenido" (Accesorios) con 15 diseños, 1 unidad cada uno, visible.
# Fotos: Drive de Sofi (carpeta llaveros, 15 fotos). Correr: python build_csv_llaveros.py
import csv
import build_csv as b

b.rows.clear()
desc = b.p("Llavero intervenido a mano. Cada diseño es único: llavero con dijes, espejito de corazón, "
           "portalabial y correa de mostacillas, con pulsera al tono.",
           "Cada diseño está disponible en una sola unidad.")
for i in range(1, 16):
    r = dict.fromkeys(b.H, "")
    r.update({"Identificador de URL": "llavero-intervenido", "Nombre de propiedad 1": "Diseño",
              "Valor de propiedad 1": f"Diseño {i}", "Precio": "20000", "Stock": "1",
              "Peso (kg)": "0.1", "Alto (cm)": "4", "Ancho (cm)": "15", "Profundidad (cm)": "10",
              "SKU": f"ACC-LLA-{i:02d}"})
    if i == 1:
        r.update({"Nombre": "Llavero intervenido", "Categorías": "Accesorios", "Mostrar en tienda": "SI",
                  "Envío sin cargo": "NO", "Descripción": desc, "Título para SEO": "Llavero intervenido | Pausa",
                  "Descripción para SEO": "Llavero intervenido a mano por Pausa. Diseños únicos.",
                  "Marca": "Pausa", "Producto Físico": "SI"})
    b.rows.append(r)

with open("pausa-llaveros.csv", "w", encoding="utf-8-sig", newline="") as f:
    w = csv.DictWriter(f, fieldnames=b.H, delimiter=";", quoting=csv.QUOTE_ALL)
    w.writeheader()
    w.writerows(b.rows)
print(len(b.rows), "filas llaveros")
