import shlex
BACK = ("Professional e-commerce product photo. The first images show the real product: a {d}. "
        "The LAST image is the exact style reference for the shop: flat lay shot from directly above, on a plain soft "
        "white seamless background with very soft natural shadows, clean minimal catalog look. "
        "Recreate the real jacket in that exact style: the denim jacket laid flat seen from above with its BACK facing up "
        "so the hand-painted design on the back is fully visible and centered, sleeves neatly arranged, placed on the left "
        "taking about two thirds of the width; the same brushed aluminium PAUSA pump bottle from the last image "
        "(black pump, black palm tree logo and PAUSA wordmark) standing upright to the right of the jacket. "
        "Keep the jacket color, denim texture and the painted artwork exactly faithful to the real product, do not invent "
        "or change the artwork. Plain white background only, no wood floor, no props, no added text. "
        "Vertical 2:3 framing with generous white margins.")
FRONT = ("Professional e-commerce product photo. The first image shows the real product: a {d}. The LAST image is the "
         "style reference for the shop: flat lay from directly above on a plain soft white seamless background with very "
         "soft natural shadows. Recreate the real jacket in that style, laid flat seen from above with its FRONT facing up "
         "(collar, metal buttons closed, chest pockets visible), centered, sleeves neatly arranged. Do NOT include any bottle "
         "or other object. Keep color, denim texture, buttons and any small painted detail exactly faithful to the real "
         "product. Plain white background only, no wood floor, no added text. Vertical 2:3 framing with white margins.")
J = {
 1: ("bright green cotton denim jacket hand-painted on the back with a golden sun at the top, a small moon, and a green palm tree with brown trunk inside a thin dotted circular outline", "1a 1b", "1c"),
 2: ("bright green cotton denim jacket hand-painted on the back with a pink palm tree inside an oval frame made of small white and brown dots", "2c 2a", "2b"),
 3: ("off-white cream cotton denim jacket hand-painted on the back with a brown rectangular frame with wavy brown border lines and a small brown palm motif inside", "3c 3a", "3b"),
 4: ("light pink cotton denim jacket hand-painted on the back with a large mint-green palm tree with a dark teal dotted trunk outline", "4b 4a", "4c"),
 5: ("bright yellow cotton denim jacket hand-painted on the back with a green palm tree with a brown striped trunk and two small pink seashells near the bottom corners", "5a 5c", "5b"),
 6: ("black cotton denim jacket hand-painted on the back with scattered beach motifs: two green palm trees, a pink seashell, tan seashells and a small yellow moon", "6a 6b", "6c"),
 7: ("lilac purple cotton denim jacket hand-painted on the back with a dark red palm tree inside a rectangular frame with a yellow and green patterned border", "7c 7a", "7b"),
 8: ("lilac purple cotton denim jacket hand-painted on the back with two green palm trees on a terracotta pink hill shaped like an island and a small orange sun", "8a 8c", "8b"),
}
for n, (d, back, front) in J.items():
    print(shlex.join(["./gen2.sh", f"campera{n}", BACK.format(d=d)] + [f"camperas/campera{x}.jpg" for x in back.split()]))
    print(shlex.join(["./gen2.sh", f"campera{n}-frente", FRONT.format(d=d)] + [f"camperas/campera{front}.jpg"]))
