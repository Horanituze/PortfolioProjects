#!/usr/bin/env bash
# Creates .venv, installs dependencies and registers a Jupyter kernel named "hubspot-text-mining".
# Needs Python 3.11 (or 3.9/3.10). Usage: bash setup_env.sh [python-executable]
set -euo pipefail
PY="${1:-python3.11}"
"$PY" -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
pip install --no-deps "pyLDAvis==3.3.1"
python -m ipykernel install --user --name hubspot-text-mining --display-name "Python (hubspot-text-mining)"
python -c "import nltk; [nltk.download(p) for p in ['punkt','stopwords','averaged_perceptron_tagger']]"
python -c "import sklearn, pandas, pyLDAvis, pyLDAvis.sklearn; print('OK:', sklearn.__version__, pandas.__version__, pyLDAvis.__version__)"
echo "Done. Run: source .venv/bin/activate && jupyter lab   (select kernel 'Python (hubspot-text-mining)')"
