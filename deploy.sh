#!/usr/bin/env bash
# Ostoja — budowa statycznej strony i publikacja do katalogu serwowanego przez nginx.
# Buduje w jednorazowym kontenerze (node_modules nie zostaje na dysku hosta).
# Wynik: /srv/www/stowarzyszenieostoja.pl; poprzednia wersja: …/stowarzyszenieostoja.pl.prev
# Cofnięcie: rm -rf $DEST && mv $DEST.prev $DEST
set -euo pipefail
cd "$(dirname "$0")"
DEST=/srv/www/stowarzyszenieostoja.pl
OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT

docker run --rm -v "$PWD/ostoja-strona:/src:ro" -v "$OUT:/out" node:20-alpine sh -c '
  cp -r /src /app && cd /app && rm -rf node_modules .next out &&
  yarn install --frozen-lockfile --network-timeout 600000 --silent &&
  yarn build && cp -r out/. /out/'

[ -f "$OUT/index.html" ] || { echo "✗ brak index.html — build nieudany" >&2; exit 1; }
mkdir -p "$(dirname "$DEST")"
rm -rf "$DEST.new" && cp -r "$OUT" "$DEST.new" && chmod -R a+rX "$DEST.new"
if [ -d "$DEST" ]; then rm -rf "$DEST.prev" && mv "$DEST" "$DEST.prev"; fi
mv "$DEST.new" "$DEST"
echo "✓ opublikowano: $DEST ($(du -sh "$DEST" | cut -f1))"
