#!/bin/bash
KEY=$(grep -E '^OPENAI_PLATFORM=' "$(dirname "$0")/../.env.local.txt" | head -1 | cut -d= -f2- | tr -d '\r\n ')
P='Professional e-commerce product photo of exactly the hand fan shown in this photo: a white pleated paper hand fan with natural light wood (bamboo) ribs, hand-painted. Recreate it as a clean catalog shot from directly above on a plain soft white seamless background with very soft natural shadow: the fan fully opened in a symmetric half-circle, upright with the wooden handle pointing down at the bottom center, centered with generous white margins. Keep the painted artwork exactly faithful to the original: same motifs, colors, positions and quantity of painted elements; do not add, remove or invent any drawing. No marble, no props, no text. Vertical 2:3 framing.'
for try in 1 2; do
curl -s https://api.openai.com/v1/images/edits -H "Authorization: Bearer $KEY" -F model=gpt-image-2 -F "image[]=@$1" -F size=1024x1536 -F quality=high --form-string "prompt=$P" > "$2.json"
python -I -c "
import json,base64,sys
d=json.load(open('$2.json'))
if 'data' in d: open('$2.png','wb').write(base64.b64decode(d['data'][0]['b64_json'])); print('ok $2')
else: print('ERR $2',str(d)[:200]); sys.exit(1)
" && break; sleep 20; done
