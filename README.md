# Stowarzyszenie Ostoja — strona

Statyczna strona (Next.js `output: "export"`) w `ostoja-strona/`, serwowana bezpośrednio przez host-nginx
z `/srv/www/stowarzyszenieostoja.pl` — bez kontenera i bez procesu Node.

- **Wdrożenie:** `./deploy.sh` — buduje w jednorazowym kontenerze `node:20-alpine` (zależności nie zostają na dysku),
  podmienia katalog atomowo; poprzednia wersja zostaje w `…/stowarzyszenieostoja.pl.prev`.
- **Cofnięcie:** `rm -rf /srv/www/stowarzyszenieostoja.pl && mv /srv/www/stowarzyszenieostoja.pl.prev /srv/www/stowarzyszenieostoja.pl`
- **nginx:** `/etc/nginx/sites-available/stowarzyszenie-ostoja` (`root` + `try_files`, długi cache dla `/_next/static/`).
- Lokalnie: `cd ostoja-strona && yarn dev` (port 4001).

Do 2026-12-02 strona działała jako kontener `next start` (obraz 3,3 GB, port 2000 wystawiony publicznie).
