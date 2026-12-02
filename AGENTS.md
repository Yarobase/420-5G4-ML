# AGENTS.md

School project ("Atelier ML") with three independent parts. There is no repo-wide build, test, lint, or CI setup; verify each part on its own.

## Layout

- `agent/` — C++17 console app `bibliotheque` (CMake); the only compiled code.
- `apprentissage/` — Pokémon win-rate notebooks (pandas, scikit-learn, joblib).
- `analyse_image/` — Fashion-MNIST CNN notebooks (TensorFlow/Keras).

## C++ app (`agent/`)

```bash
cmake -S agent -B agent/build
cmake --build agent/build
./agent/build/bibliotheque -d agent/data
```

- `-d` / `--data-dir <dir>` is the only CLI option; there is no `--help`.
- The data dir must contain `books.txt` and `users.txt`. Without `-d`, filenames are empty: loading reports missing files and saving fails.
- Paths are relative to the current directory: from `agent/build`, use `-d ../data`.
- Menu option `0` saves both data files. Use a temporary copy of `agent/data/` for smoke tests so the tracked sample data stays clean.
- `CMakeLists.txt` globs `*.cpp`; after adding/removing a source file, re-run the `cmake -S ... -B ...` configure step or the new file is ignored.
- Persistence is pipe-delimited (`Book::toFileFormat`, `User::toFileFormat`); keep the parsers and sample data in sync when changing the format.
- No test suite; successful compilation with `-Wall -Wextra -Wpedantic` is the main automated check.

## Notebooks

- Run notebooks from their own directory. All data/model paths are relative (`datas/...`, `modele/...`); starting Jupyter at the repo root breaks them.
- Use the local `.venv` (Python 3.12, gitignored, registered as the `.venv` Jupyter kernel). There is no `requirements.txt` or lockfile.
- Key packages: pandas, numpy, matplotlib, seaborn, scikit-learn, joblib, tensorflow/keras, pillow.
- `apprentissage/modele/modele_pokemon.mod` is a joblib-serialized sklearn model.
- `analyse_image/modele/` stores split Keras state: `modele.json` (loaded with `model_from_json`) plus `modele.weights.h5` (loaded separately with `load_weights`). Both are required.
- Training cells overwrite tracked model files and `apprentissage/datas/dataset.csv`; only run them when regeneration is intended.

## Conventions and gotchas

- User-facing text, comments, and docs are in French; keep that style.
- Root `.gitignore` ignores `*.csv`, but existing datasets are tracked. New CSV data needs `git add -f` to be committed.
- `agent/build/` is gitignored; do not commit build output.
- `agent/.devcontainer/` provides CMake plus X11/Ollama setup; the C++ app itself is console-only.
