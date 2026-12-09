# CSV de importación solo para Sunset Hour (camperas) — Cápsula Summer 2027.
# Reutiliza el formato de build_csv.py. Correr: python build_csv_sunset.py
import csv
import build_csv as b  # genera también pausa-summer-2027.csv al importarse (inofensivo)

b.rows.clear()
b.prod("sunset-hour", "Sunset Hour - Cápsula Summer 2027", b.CAP, "140000",
       b.p("<em>Para quienes disfrutan hasta el final.</em>",
           "Producto full size Pausa a elección + campera de jean exclusiva.",
           "Una campera de jean a puro color convertida en una pieza única. Cada campera está intervenida a mano en "
           "la espalda, con diseños que evocan alegría, disfrute, relax y un estilo de vivir. No hay dos diseños iguales.",
           "De corte amplio y relajado, está pensada para adaptarse cómodamente a distintos cuerpos. Tiene bolsillos "
           "delanteros, bolsillos internos y cierre frontal con botones.",
           "Medidas aproximadas: 60 cm de largo y 52 cm de ancho.",
           "Cada diseño está disponible en una sola unidad y viene acompañado por un producto de skincare full size "
           "de Pausa (hidratante o protector solar).",
           b.ELEGI, "Un dúo que acompaña esos momentos que merecen durar un poco más.", b.CUIDADO),
       "Campera de jean intervenida a mano + producto Pausa full size a elección. Diseños únicos.",
       "1.0", ("10", "40", "30"),
       variants=[("Diseño", f"Diseño {i}", f"SH27-{i:02d}") for i in range(1, 9)])

with open("pausa-sunset-hour.csv", "w", encoding="utf-8-sig", newline="") as f:
    w = csv.DictWriter(f, fieldnames=b.H, delimiter=";", quoting=csv.QUOTE_ALL)
    w.writeheader()
    w.writerows(b.rows)
print(len(b.rows), "filas Sunset Hour")
