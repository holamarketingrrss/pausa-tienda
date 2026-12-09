# Actualiza "Abanico intervenido" (Accesorios) con 10 diseños, 1 unidad cada uno, visible.
# Fotos: zip de WhatsApp de Sofi (01/12). Correr: python build_csv_abanicos.py
import csv
import build_csv as b

b.rows.clear()
desc = b.p("Abanico de papel plegado con varillas de madera, intervenido a mano. Cada diseño es único.",
           "Cada diseño está disponible en una sola unidad.")
for i in range(1, 11):
    r = dict.fromkeys(b.H, "")
    r.update({"Identificador de URL": "abanico-intervenido", "Nombre de propiedad 1": "Diseño",
              "Valor de propiedad 1": f"Diseño {i}", "Precio": "24000", "Stock": "1",
              "Peso (kg)": "0.1", "Alto (cm)": "3", "Ancho (cm)": "25", "Profundidad (cm)": "5",
              "SKU": f"ACC-ABA-{i:02d}"})
    if i == 1:
        r.update({"Nombre": "Abanico intervenido", "Categorías": "Accesorios", "Mostrar en tienda": "SI",
                  "Envío sin cargo": "NO", "Descripción": desc, "Título para SEO": "Abanico intervenido | Pausa",
                  "Descripción para SEO": "Abanico intervenido a mano por Pausa. Diseños únicos.",
                  "Marca": "Pausa", "Producto Físico": "SI"})
    b.rows.append(r)

with open("pausa-abanicos.csv", "w", encoding="utf-8-sig", newline="") as f:
    w = csv.DictWriter(f, fieldnames=b.H, delimiter=";", quoting=csv.QUOTE_ALL)
    w.writeheader()
    w.writerows(b.rows)
print(len(b.rows), "filas abanicos")
