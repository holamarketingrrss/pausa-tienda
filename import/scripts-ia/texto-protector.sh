#!/bin/bash
mkdir -p protector
for f in nobottle/*.png; do
  n=$(basename "$f" .png)
  magick "$f" -gravity South \
    -fill '#061D39' -font Segoe-UI-Bold -pointsize 52 -annotate +0+175 '+ Protector solar FPS 50+' \
    -fill '#4C5A70' -font Segoe-UI -pointsize 30 -annotate +0+125 'Producto Pausa full size' \
    -quality 88 "protector/$n.webp"
done
ls protector | wc -l
