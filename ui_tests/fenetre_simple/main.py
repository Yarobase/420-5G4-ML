"""Fenêtre tkinter minimale — application de test.

Lancement :
    .venv/bin/python main.py
"""
import tkinter as tk

TITRE = "Fenêtre de test"
LARGEUR = 480
HAUTEUR = 320


def creer_fenetre() -> tk.Tk:
    """Construit et renvoie la fenêtre principale, sans lancer la boucle."""
    fenetre = tk.Tk()
    fenetre.title(TITRE)
    fenetre.geometry(f"{LARGEUR}x{HAUTEUR}")
    fenetre.minsize(320, 200)
    tk.Label(fenetre, text="Bonjour !").pack(expand=True)
    return fenetre


def main() -> None:
    fenetre = creer_fenetre()
    fenetre.mainloop()


if __name__ == "__main__":
    main()
