#!/usr/bin/env bash
# verify-mail.sh — PIA-176: does the DEPLOYED Worker email the organizer?
#
# Makes one throwaway trip ("PIALAX email test"), turns its email on the way the
# organizer's phone does (its edit key and the token on one read), answers for
# both of its people the way a guest does, then removes the trip. The last answer
# must send one email to ORGANIZER_EMAIL. Costs one email; no fare search.
#
# Usage:   PIALAX_TOKEN=… bash scripts/verify-mail.sh [worker-url]
# The token is read from the environment only (see verify-live.sh). Needs curl
# and node. Not part of preflight: it needs the network and a set-up Worker.

set -uo pipefail
BASE="${1:-https://pialax-proxy.ashwinyedavalli.workers.dev}"; BASE="${BASE%/}"
ORIGIN='https://shwinster101.github.io'
if [ -z "${PIALAX_TOKEN:-}" ]; then echo "PIALAX_TOKEN is not set — export it for this shell only, then re-run." >&2; exit 2; fi
command -v curl >/dev/null && command -v node >/dev/null || { echo "needs curl and node" >&2; exit 2; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
js() { node -e 'let j=null;try{j=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))}catch(e){};try{const v=(new Function("j","return ("+process.argv[2]+")"))(j);process.stdout.write(v===undefined||v===null?"":String(v))}catch(e){}' "$1" "$2"; }
call() { curl -sS --max-time 20 -o "$TMP/r.json" -w '%{http_code}' -H "Origin: $ORIGIN" -H 'Content-Type: application/json' "$@"; }
fail() { printf '  XX  %s\n\nVERIFY-MAIL: FAIL\n' "$1"; drop; exit 1; }
ID=''; KEY=''
drop() { [ -n "$ID" ] && call -d "{\"edit_key\":\"$KEY\",\"decision\":{\"stage\":\"dropped\"}}" "$BASE/idea/update?id=$ID" >/dev/null; }

printf 'PIALAX verify-mail · %s\n' "$BASE"
S="$(node -e 'process.stdout.write(new Date(Date.now()+30*864e5).toISOString().slice(0,10))')"
E="$(node -e 'process.stdout.write(new Date(Date.now()+33*864e5).toISOString().slice(0,10))')"
c="$(call -d "{\"idea\":{\"title\":\"PIALAX email test\",\"destination\":{\"airport\":\"DEN\"},\"dates\":{\"departure\":\"$S\",\"return\":\"$E\"},\"members\":[{\"code\":\"a\",\"label\":\"Test A\",\"airport\":\"LAX\"},{\"code\":\"b\",\"label\":\"Test B\",\"airport\":\"LGA\"}]}}" "$BASE/idea")"
ID="$(js "$TMP/r.json" 'j.id')"; KEY="$(js "$TMP/r.json" 'j.edit_key')"
{ [ "$c" = 201 ] && [ -n "$ID" ] && [ -n "$KEY" ]; } || fail "could not make the test trip (HTTP $c)"
printf '  OK  made a throwaway trip\n'

c="$(call -H "X-Idea-Key: $KEY" -H "X-Pialax-Token: $PIALAX_TOKEN" "$BASE/idea?id=$ID")"
case "$(js "$TMP/r.json" 'j.mail')" in
  true)  printf '  OK  its email is on\n' ;;
  false) fail "email is off: check that RESEND_API_KEY and ORGANIZER_EMAIL are both set (npx wrangler secret list) and that PIALAX_TOKEN is the Worker's PROXY_TOKEN" ;;
  *)     fail "this Worker does not know about email yet (HTTP $c): run npx wrangler deploy from an up-to-date main" ;;
esac

for m in a b; do
  c="$(call -d "{\"member\":\"$m\",\"status\":\"in\"}" "$BASE/idea/respond?id=$ID")"
  [ "$c" = 200 ] || fail "answer $m was refused (HTTP $c)"
done
printf '  OK  everyone answered: the Worker has handed one email to Resend\n'
drop; [ "$(js "$TMP/r.json" 'j.doc.decision.stage')" = dropped ] && printf '  OK  removed the test trip\n' || printf '  --  the test trip was not removed; it is harmless and expires by itself\n'
printf '\nVERIFY-MAIL: OK so far. Now look in your inbox, and in spam, for\n  "PIALAX email test: everyone answered"\nNothing after two minutes? Open resend.com → Emails: it shows each email and why one was refused.\n'
