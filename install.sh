#!/bin/bash
# Installe la skill « atelier-pub » pour Claude Code et pour Codex, sur Mac ou Linux.
#   curl -fsSL https://raw.githubusercontent.com/Nolllaan/atelier-pub-ia/main/install.sh | bash
set -euo pipefail
DEPOT="${ATELIER_DEPOT:-Nolllaan/atelier-pub-ia}"
NOM="atelier-pub"
TMP="$(mktemp -d)"
if [ -n "${ATELIER_SOURCE_LOCALE:-}" ]; then SRC="$ATELIER_SOURCE_LOCALE/skills/$NOM"; else
  curl -fsSL "https://codeload.github.com/$DEPOT/tar.gz/refs/heads/main" | tar -xz -C "$TMP"
  SRC="$(find "$TMP" -maxdepth 3 -type d -path "*/skills/$NOM" | head -1)"; fi
[ -f "$SRC/SKILL.md" ] || { echo "La skill n'a pas pu être téléchargée. Vérifie ta connexion et réessaie."; exit 1; }
ANCIENNES="$HOME/.atelier-pub-anciennes-versions"
for DOSSIER in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$DOSSIER"
  if [ -e "$DOSSIER/$NOM" ]; then mkdir -p "$ANCIENNES"; mv "$DOSSIER/$NOM" "$ANCIENNES/$(basename "$(dirname "$DOSSIER")")-$NOM-$(date +%Y%m%d-%H%M%S)"; fi
  cp -R "$SRC" "$DOSSIER/$NOM"
done
mkdir -p "$HOME/Documents/atelier-pub"
cat <<FIN

  ✓ La skill « atelier-pub » est installée pour Claude Code et pour Codex.

  Pour commencer :
    Claude Code : ouvre une nouvelle session et tape   /atelier-pub
    Codex       : ouvre une nouvelle session et tape   \$atelier-pub   (ou écris « lance l'atelier pub »)

  Tes fichiers seront rangés dans Documents/atelier-pub.
FIN
