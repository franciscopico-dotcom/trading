#!/bin/bash
# Upload index.html to the hosting and check it's live.
# Hosting details live in publish.env next to this script (not in git): HOST, USER_NAME, PORT, KEY, DIR, URL.
set -euo pipefail
cd "$(dirname "$0")"
[ -f publish.env ] || { echo "❌ publish.env missing (HOST, USER_NAME, PORT, KEY, DIR, URL)"; exit 1; }
source publish.env
scp -q -i "${KEY/#\~/$HOME}" -P "$PORT" -o BatchMode=yes -o LogLevel=ERROR index.html "$USER_NAME@$HOST:$DIR/index.html"
code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 30 "${URL}index.html")
[ "$code" = 200 ] && echo "✅ live at $URL" || { echo "❌ site answered HTTP $code"; exit 1; }
