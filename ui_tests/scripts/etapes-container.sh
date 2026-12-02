#!/usr/bin/env bash
# Étapes exécutées À L'INTÉRIEUR du dev container de agent/.
# Appelé par ui_tests/verifier-container.sh ; peut aussi être lancé à la main :
#   docker run --rm ... atelier-ml-agent-dev bash ui_tests/scripts/etapes-container.sh
set -euo pipefail

echo "== 0. Contexte =="
python3 --version
echo "DISPLAY=${DISPLAY:-<vide>}"

echo "== 1. tkinter fourni par l'image (python3-tk du Dockerfile) =="
python3 -c "import tkinter; print('tkinter système OK', tkinter.TkVersion)"

echo "== 2. Environnement virtuel dédié dans le conteneur =="
python3 -m venv ~/venv-tk
~/venv-tk/bin/python -c "import tkinter; print('tkinter venv OK', tkinter.TkVersion)"

echo "== 3. Fenêtre réelle (ouverte 0,6 s puis refermée) =="
cd "$(dirname "$0")/../fenetre_simple"
~/venv-tk/bin/python test_smoke.py
