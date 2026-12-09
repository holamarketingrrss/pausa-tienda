#!/bin/bash
# usage: gen3.sh <name>   (out/<name>.png -> nobottle/<name>.png)
N=$1
KEY=$(grep -E '^OPENAI_PLATFORM=' "$(dirname "$0")/../.env.local.txt" | head -1 | cut -d= -f2- | tr -d '\r\n ')
P='Edit this product photo: completely remove the aluminium PAUSA pump bottle standing on the right side, and fill that area with the same plain soft white seamless background and soft natural light, so the right side is empty. Keep the product on the left (cap, towel or jacket) exactly identical: same position, size, colors, painted design, texture and shadow. Do not add any new object or text.'
for try in 1 2; do
curl -s https://api.openai.com/v1/images/edits -H "Authorization: Bearer $KEY" \
  -F model=gpt-image-2 -F "image[]=@out/$N.png" -F size=1024x1536 -F quality=high \
  --form-string "prompt=$P" > "nobottle/$N.json"
python -I -c "
import json,base64,sys
d=json.load(open('nobottle/$N.json'))
if 'data' in d:
  open('nobottle/$N.png','wb').write(base64.b64decode(d['data'][0]['b64_json'])); print('ok $N')
else: print('ERR $N', str(d)[:200]); sys.exit(1)
" && break
sleep 20
done
