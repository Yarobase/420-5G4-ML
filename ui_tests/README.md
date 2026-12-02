# Applications de test UI (tkinter)

Petites applications Python à interface graphique, une par sous-dossier.
Chaque application possède son propre environnement virtuel `.venv`, ignoré par git.

## Prérequis

`tkinter` fait partie de la bibliothèque standard Python, mais dépend d'un paquet
système à installer une seule fois, **hors** du venv :

```bash
sudo apt install python3-tk
python3 -c "import tkinter; print(tkinter.TkVersion)"
```

`pip install tkinter` ne fonctionne pas : tkinter ne s'installe pas via pip.
Il faut aussi une session graphique : `echo $DISPLAY` doit renvoyer une valeur.

## fenetre_simple

Fenêtre minimale affichant un label.

```bash
cd ui_tests/fenetre_simple
python3 -m venv .venv          # inutile si .venv existe déjà
.venv/bin/python main.py
```

Vérification automatique (ouvre la fenêtre 0,6 s puis la referme) :

```bash
.venv/bin/python test_smoke.py
```

Sortie attendue : `OK : la fenêtre s'est ouverte puis fermée correctement.`

## Lancement dans le dev container de `agent/`

Le devcontainer de `agent/.devcontainer` fournit déjà `python3-tk`, `python3-venv` et la
redirection X11 (socket monté + `DISPLAY`). Pour rejouer la vérification dedans :

```bash
./ui_tests/verifier-container.sh
```

Le script construit l'image (`atelier-ml-agent-dev`), monte le dépôt dans
`/workspaces/420-5G4-ML`, crée un venv dans le conteneur (`~/venv-tk`) et y exécute
`fenetre_simple/test_smoke.py`. Les étapes elles-mêmes sont dans
`ui_tests/scripts/etapes-container.sh`.

Différences avec l'hôte :

- le conteneur a Python 3.13 (Debian trixie) contre 3.12 sur l'hôte, d'où un venv séparé ;
- le cookie X (`~/.Xauthority`) est monté en lecture seule, car `xhost` de l'hôte est en
  « access control enabled » et `devcontainer.json` ne le prévoit pas.

## Remarques

- Lancer les commandes depuis le dossier de l'application, pas depuis la racine du dépôt.
- Ne pas réutiliser le `.venv` de la racine : il est dédié aux notebooks.
- Aucune dépendance externe pour l'instant, donc pas de `requirements.txt`.
