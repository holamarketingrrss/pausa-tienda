#!/bin/bash
# usage: gen2.sh <out_name> <prompt> <img...>
OUT=$1; PROMPT=$2; shift 2
KEY=$(grep -E '^OPENAI_PLATFORM=' "$(dirname "$0")/../.env.local.txt" | head -1 | cut -d= -f2- | tr -d '\r\n ')
ARGS=(); for i in "$@"; do ARGS+=(-F "image[]=@$i"); done
for try in 1 2; do
curl -s https://api.openai.com/v1/images/edits -H "Authorization: Bearer $KEY" \
  -F model=gpt-image-2 "${ARGS[@]}" -F "image[]=@$(dirname "$0")/ref-estilo.png" \
  -F size=1024x1536 -F quality=high --form-string "prompt=$PROMPT" > "out/$OUT.json"
python -c "
import json,base64,sys
d=json.load(open('out/$OUT.json'))
if 'data' in d:
  open('out/$OUT.png','wb').write(base64.b64decode(d['data'][0]['b64_json'])); print('ok $OUT')
else: print('ERR $OUT', str(d)[:300]); sys.exit(1)
" && break
sleep 20
done
