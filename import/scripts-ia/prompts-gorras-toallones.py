G_HEAD="Professional e-commerce product photo. The first image(s) show the real product: {d}. The LAST image is the exact style reference for the shop: flat lay shot from directly above, product on a plain soft white seamless background with very soft natural shadows, clean minimal catalog look. Recreate the real cap in the exact style and composition of the last image: {c} on the left; the same brushed aluminium PAUSA pump bottle from the last image (black pump, black palm tree logo and PAUSA wordmark) standing upright to the right of the cap. Keep the cap color, washed fabric texture and hand-painted design exactly faithful to the real product, do not invent or change the artwork. Plain white background only, no props, no added text, no other objects. Vertical 2:3 framing with generous white margins."
T_HEAD="Professional e-commerce product photo. The first image shows the real product: a striped cotton beach towel (Turkish pestemal style) with white twisted fringes and a cream canvas patch sewn on it, {d}. The LAST image is the exact style reference for the shop: flat lay shot from directly above, product on a plain soft white seamless background with very soft natural shadows, clean minimal catalog look. Recreate the towel in that exact style: the towel neatly folded into a rectangle seen from above, the painted patch clearly visible and centered on the top fold, fringes visible on one side, placed on the left; the same brushed aluminium PAUSA pump bottle from the last image (black pump, black palm tree logo and PAUSA wordmark) standing upright to the right. Keep the stripe color and the patch artwork exactly faithful to the real product, do not invent or change the artwork. Plain white background only, no wood floor, no props, no added text. Vertical 2:3 framing with generous white margins."
FRONT="the cap laid flat seen from above, front panel and visor facing the viewer,"
SIDE="the cap laid flat seen from above but turned three-quarters so the painted side panel is clearly visible,"
gorras={
2:("a white cotton baseball cap with a large teal hand-painted palm tree on the front panel and small teal dots and seashells painted along the edge of the visor",FRONT,"gorra2a.jpg gorra2b.jpg"),
3:("a washed coral-red cotton baseball cap with a small hand-painted palm tree (green fronds, brown trunk) on the left side panel, the front is plain",SIDE,"gorra3a.jpg gorra3b.jpg"),
4:("a washed light pink cotton baseball cap; on the front a dark green wavy hand-painted frame with a coral-red palm tree inside and small green leaf/heart accents around it",FRONT,"gorra4a.jpg gorra4b.jpg"),
5:("a washed terracotta orange-red cotton baseball cap; on the front a hand-painted diamond-shaped cream panel with a teal palm tree, framed by an orange dotted border",FRONT,"gorra5a.jpg gorra5b.jpg"),
6:("a washed denim-blue cotton baseball cap with a large ochre-orange line-drawn palm tree hand-painted on the front",FRONT,"gorra6a.jpg gorra6b.jpg"),
7:("a washed purple cotton baseball cap with a mustard-yellow hand-painted arch/doorway outline on the front panel and a yellow pattern along the visor edge",FRONT,"gorra7.jpg"),
8:("a washed mustard-yellow cotton baseball cap with a dark brown hand-painted palm tree on a wave-shaped island and a small dot sun above, on the front",FRONT,"gorra8.jpg"),
9:("a washed hot-pink cotton baseball cap with a large sage-green palm tree with a dark teal dotted trunk and outlines hand-painted on the front",FRONT,"gorra9.jpg"),
10:("a washed lilac-pink cotton baseball cap with a green palm tree with brown trunk hand-painted on the right side of the crown",SIDE,"gorra10.jpg"),
}
toallones={
2:"blue and white stripes; the patch is painted with rows of small orange-brown sun and wave symbols",
3:"red and white stripes; the patch is painted with three coral-red seashells and a dotted red border",
4:"red and white stripes; the patch is painted in orange with a setting half sun, arch lines above and wavy lines below",
5:"charcoal grey and white stripes; the patch is painted with a brown palm tree",
6:"light blue-grey and white stripes; the patch is painted with a blue line drawing of a mermaid",
7:"red and white stripes; the patch is painted with a red line drawing of a beach umbrella and a deck chair",
8:"charcoal grey and white stripes; the patch is painted with a black line drawing of a small island with two palm trees",
9:"charcoal grey and white stripes; the patch is painted in bold black with a half sun with rays and wavy lines below",
10:"blue and white stripes; the patch is painted with an orange half sun and teal-green waves",
11:"charcoal grey and white stripes; the patch is painted with a green palm tree with a brown trunk",
12:"red and white stripes; the patch is painted with a dark green palm tree with a brown trunk",
13:"blue and white stripes; the patch is painted with a blue line drawing of an island with two palm trees",
14:"red and white stripes; the patch is painted with a mint-green palm tree outline inside a thin frame",
}
import shlex
for n,(d,c,imgs) in gorras.items():
  print(shlex.join(["./gen2.sh",f"gorra{n}",G_HEAD.format(d=d,c=c)]+["src/"+i for i in imgs.split()]))
for n,d in toallones.items():
  print(shlex.join(["./gen2.sh",f"toallon{n}",T_HEAD.format(d=d),f"src/toallon{n}a.jpg"]))
