#!/bin/sh
# Comprueba, antes de que arranque nada, que WIKI_BRANCH es una rama del monorepo. Si no lo es, sale
# con error y docker compose no levanta la wiki.
#
# Mira las ramas locales del monorepo, no las del remoto (GitHub): Wiki.js lee de esta copia, así que
# una rama que solo está en origin todavía no existe para él.

rama="${WIKI_BRANCH:-main}"
repo=/repos/orbita

ramas() {
  git -c safe.directory='*' -C "$repo" for-each-ref --format='%(refname:short)' refs/heads
}

if git -c safe.directory='*' -C "$repo" show-ref --verify --quiet "refs/heads/$rama"; then
  echo "verificar-rama: rama $rama"
  exit 0
fi

echo "verificar-rama: ERROR: la rama \"$rama\" no existe en el monorepo." >&2
echo "verificar-rama: ramas disponibles: $(ramas | tr '\n' ' ')" >&2
if git -c safe.directory='*' -C "$repo" show-ref --verify --quiet "refs/remotes/origin/$rama"; then
  echo "verificar-rama: está en origin; créala en local con: git switch $rama" >&2
fi
exit 1
