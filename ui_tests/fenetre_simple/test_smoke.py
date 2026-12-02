"""Vérification automatique : la fenêtre se construit puis se ferme sans erreur.

Lancement :
    .venv/bin/python test_smoke.py

La fenêtre est refermée après 600 ms pour ne pas bloquer le terminal.
Code de sortie 0 et message « OK » = tkinter et l'affichage graphique fonctionnent.
"""
import sys

import main


def verifier_ouverture_fermeture() -> None:
    fenetre = main.creer_fenetre()
    fenetre.after(600, fenetre.destroy)
    fenetre.mainloop()


if __name__ == "__main__":
    try:
        verifier_ouverture_fermeture()
    except Exception as erreur:  # diagnostic simple, pas de framework de test
        print(f"ECHEC : {erreur}", file=sys.stderr)
        sys.exit(1)
    print("OK : la fenêtre s'est ouverte puis fermée correctement.")
