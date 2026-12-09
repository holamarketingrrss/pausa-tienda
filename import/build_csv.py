# Genera el CSV de importación masiva de Tienda Nube: Cápsula Summer 2027 + Kits Skincare + Accesorios.
# Textos: "Informe Mensual ( Agenda ).pdf" de Sofi. Correr: python build_csv.py
import csv

H = ["Identificador de URL", "Nombre", "Categorías", "Nombre de propiedad 1", "Valor de propiedad 1",
     "Nombre de propiedad 2", "Valor de propiedad 2", "Nombre de propiedad 3", "Valor de propiedad 3",
     "Precio", "Precio promocional", "Peso (kg)", "Alto (cm)", "Ancho (cm)", "Profundidad (cm)", "Stock",
     "SKU", "Código de barras", "Mostrar en tienda", "Envío sin cargo", "Descripción", "Tags",
     "Título para SEO", "Descripción para SEO", "Marca", "Producto Físico",
     "MPN (Número de pieza del fabricante)", "Sexo", "Rango de edad", "Costo"]


def p(*ps):
    return "".join(f"<p>{x}</p>" for x in ps)


CUIDADO = ("<strong>Cuidado:</strong> lavado suave, sin raspar ni utilizar elementos abrasivos, "
           "para preservar el diseño pintado a mano.")
ELEGI = ("<strong>Cómo elegir:</strong> 1) elegí el diseño; 2) elegí si lo querés con crema hidratante "
         "o con protector solar.")
rows = []


def prod(url, name, cats, price, desc, seo, weight, dims, stock="", show="SI", variants=None, sku=""):
    base = dict.fromkeys(H, "")
    base.update({"Identificador de URL": url, "Nombre": name, "Categorías": cats, "Precio": price,
                 "Peso (kg)": weight, "Alto (cm)": dims[0], "Ancho (cm)": dims[1], "Profundidad (cm)": dims[2],
                 "Mostrar en tienda": show, "Envío sin cargo": "NO", "Descripción": desc,
                 "Título para SEO": name + " | Pausa", "Descripción para SEO": seo, "Marca": "Pausa",
                 "Producto Físico": "SI", "Stock": stock, "SKU": sku})
    if not variants:
        rows.append(base)
        return
    i = 0
    for (pn, pv, vsku) in variants:
        for (p2, sfx) in (("Crema hidratante", "CR"), ("Protector solar", "PS")):
            r = dict(base) if i == 0 else dict.fromkeys(H, "")
            r.update({"Identificador de URL": url, "Nombre de propiedad 1": pn, "Valor de propiedad 1": pv,
                      "Nombre de propiedad 2": "Producto Pausa", "Valor de propiedad 2": p2,
                      "Precio": price, "Stock": "1", "Peso (kg)": weight, "Alto (cm)": dims[0],
                      "Ancho (cm)": dims[1], "Profundidad (cm)": dims[2], "SKU": f"{vsku}-{sfx}"})
            rows.append(r)
            i += 1


CAP = "Kits Cápsula > Cápsula Summer 2027"
prod("summer-day", "Summer Day - Cápsula Summer 2027", CAP, "85000",
     p("<em>Para quienes aprovechan cada minuto de sol.</em>",
       "Producto full size Pausa a elección + gorra exclusiva.",
       "Gorra confeccionada en algodón y con detalle pintado a mano, cada una combina colores y diseños "
       "diferentes, con esas pequeñas variaciones propias del trabajo artesanal que las hacen únicas.",
       "De estilo relajado y en colores alegres, tiene ajuste regulable en la parte trasera para adaptarse "
       "cómodamente.",
       "Cada diseño está disponible en una sola unidad y viene acompañado por un producto de skincare full "
       "size de Pausa (hidratante o protector solar).",
       ELEGI, "Un básico transformado que suma cuidado y color, todos los días.", CUIDADO),
     "Gorra de algodón pintada a mano + producto Pausa full size a elección. Diseños únicos.",
     "0.45", ("12", "30", "20"),
     variants=[("Diseño", f"Diseño {i}", f"SD27-{i:02d}") for i in range(1, 11)])

prod("sun-break", "Sun Break - Cápsula Summer 2027", CAP, "90000",
     p("<em>Para las que aman relajarse en cualquier lado.</em>",
       "Producto full size Pausa a elección + toallón de algodón turco.",
       "Hay momentos en los que no hace falta hacer nada.",
       "Un toallón confeccionado en algodón turco, amplio, a rayas, con flecos en ambos extremos, con diseños "
       "que evocan alegría, relax, disfrute y un estilo de vivir. No hay dos diseños iguales.",
       "Medidas: 180 cm de largo x 100 cm de ancho.",
       "Colores: a rayas en negro, azul marino y rojo, con estampas exclusivas.",
       "Cada diseño está disponible en una sola unidad y viene acompañado por un producto de skincare full "
       "size de Pausa (hidratante o protector solar).",
       ELEGI, "Un esencial que te invita a descansar estés donde estés.", CUIDADO),
     "Toallón de algodón turco intervenido a mano + producto Pausa full size a elección. Diseños únicos.",
     "0.8", ("10", "35", "25"),
     variants=[("Diseño", f"Diseño {i}", f"SB27-{i:02d}") for i in range(1, 15)])

KS = "Kits Skincare"
prod("daily-essentials", "Daily Essentials - Kit Skincare", KS, "133000",
     p("<em>Todo lo esencial, en un solo lugar.</em>",
       "Crema hidratante 100 cc + Protector solar 150 cc + Portacosméticos.",
       "Tus imprescindibles de skincare, reunidos en un nécessaire Pausa para que tengas siempre a mano lo que "
       "necesitás. Una rutina de hidratación y protección que se adapta a tu ritmo, a tus planes y a tu manera "
       "de vivir.",
       "Un pequeño ritual para regalar o regalarte.",
       "<strong>Incluye:</strong><br>Crema hidratante multipropósito de 100 cc.<br>Protector solar "
       "ultraliviano FPS 50+ de 150 cc.<br>Nécessaire Pausa."),
     "Kit Pausa: crema hidratante 100 cc + protector solar FPS 50+ 150 cc + nécessaire.",
     "0.6", ("10", "25", "15"), sku="KIT-DE")

prod("back-to-basics", "Back to Basics - Kit Skincare", KS, "114000",
     p("<em>Menos pasos. Más cuidado.</em>",
       "Crema hidratante 100 cc + Protector solar 150 cc.",
       "Volver a lo esencial también es una forma de cuidarte. Hidratación y protección en una rutina simple y "
       "efectiva, pensada para acompañarte todos los días. Porque cuidar tu piel no tiene por qué ser "
       "complicado.",
       "Dos productos. Dos pasos. Nada de más.",
       "<strong>Incluye:</strong><br>Crema hidratante multipropósito de 100 cc.<br>Protector solar "
       "ultraliviano FPS 50+ de 150 cc."),
     "Kit Pausa: crema hidratante 100 cc + protector solar FPS 50+ 150 cc.",
     "0.45", ("8", "20", "12"), sku="KIT-BB")

prod("sun-duo", "Sun Duo - Kit Skincare", KS, "83000",
     p("<em>Donde sea que te lleve el sol.</em>",
       "Protector solar 150 cc + protector solar 50 cc.",
       "Dos tamaños, una misma protección. Uno para tener siempre en casa y otro para llevar con vos adonde "
       "vayas. Una forma simple, práctica y liviana de incorporar la protección solar a tu día a día, durante "
       "todo el año.",
       "<strong>Incluye:</strong><br>Protector solar ultraliviano FPS 50+ de 150 cc.<br>Protector solar "
       "ultraliviano FPS 50+ de 50 cc."),
     "Kit Pausa: protector solar FPS 50+ 150 cc + 50 cc.",
     "0.35", ("8", "20", "12"), sku="KIT-SD")

prod("on-the-go", "On the Go - Kit Skincare", KS, "69000",
     p("<em>Tu rutina, donde sea que estés.</em>",
       "Crema hidratante 50 cc + Protector solar 50 cc.",
       "Para un viaje, una escapada improvisada o esos días en los que salís de casa sin saber cuándo vas a "
       "volver. Tus esenciales de skincare en formato travel size, para llevar poco sin renunciar al cuidado "
       "de tu piel.",
       "Menos espacio en tu bolso. Más espacio para disfrutar.",
       "<strong>Incluye:</strong><br>Crema hidratante multipropósito de 50 cc.<br>Protector solar "
       "ultraliviano FPS 50+ de 50 cc."),
     "Kit Pausa travel size: crema hidratante 50 cc + protector solar FPS 50+ 50 cc.",
     "0.2", ("6", "15", "10"), sku="KIT-OTG")

AC = "Accesorios"
# Abanicos y llaveros quedan ocultos (show=NO) hasta tener fotos.
prod("abanico-intervenido", "Abanico intervenido", AC, "24000",
     p("Abanico intervenido a mano. Cada diseño es único."), "Abanico intervenido a mano por Pausa.",
     "0.1", ("3", "25", "5"), show="NO", sku="ACC-ABA")
prod("neceser-pausa", "Nécessaire Pausa", AC, "20000",
     p("Nécessaire Pausa para llevar tus esenciales de skincare a todos lados."), "Nécessaire Pausa.",
     "0.15", ("8", "22", "12"), sku="ACC-NEC")
prod("llavero-intervenido", "Llavero intervenido", AC, "20000",
     p("Llavero intervenido a mano. Cada diseño es único."), "Llavero intervenido a mano por Pausa.",
     "0.05", ("2", "10", "5"), show="NO", sku="ACC-LLA")
prod("toalla-algodon-turco", "Toalla de algodón turco", AC, "25000",
     p("Toalla de algodón turco a rayas, con flecos en ambos extremos."), "Toalla de algodón turco Pausa.",
     "0.5", ("8", "30", "20"), sku="ACC-TOA")

with open("pausa-summer-2027.csv", "w", encoding="utf-8-sig", newline="") as f:
    w = csv.DictWriter(f, fieldnames=H, delimiter=";", quoting=csv.QUOTE_ALL)
    w.writeheader()
    w.writerows(rows)
print(len(rows), "filas")
