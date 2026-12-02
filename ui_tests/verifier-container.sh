#!/usr/bin/env bash
# Vérifie l'application tkinter de test à l'intérieur du dev container de agent/.
#
# Le devcontainer est décrit dans agent/.devcontainer :
#   - l'image installe déjà python3-tk et python3-venv ;
#   - le socket X11 de l'hôte est monté et DISPLAY transmis.
# On reproduit ces réglages avec docker directement (sans VS Code) :
#   - socket /tmp/.X11-unix monté ;
#   - cookie X (XAUTHORITY) monté en lecture seule, nécessaire car le serveur X
#     de l'hôte est en « access control enabled » ;
#   - --net=host, comme dans devcontainer.json.
set -euo pipefail

RACINE="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="atelier-ml-agent-dev"

echo "== Construction de l'image (agent/.devcontainer) =="
docker build -t "$IMAGE" -f "$RACINE/agent/.devcontainer/Dockerfile" "$RACINE/agent/.devcontainer"

echo "== Exécution des étapes dans le conteneur =="
docker run --rm \
  --net=host \
  -e DISPLAY="${DISPLAY:-:0}" \
  -e XAUTHORITY=/tmp/.Xauthority \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v "$HOME/.Xauthority:/tmp/.Xauthority:ro" \
  -v "$RACINE:/workspaces/420-5G4-ML" \
  -w /workspaces/420-5G4-ML \
  --user vscode \
  "$IMAGE" bash ui_tests/scripts/etapes-container.sh
