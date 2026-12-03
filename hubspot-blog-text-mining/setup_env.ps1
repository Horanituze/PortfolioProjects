# Windows PowerShell: creates .venv, installs dependencies, registers the Jupyter kernel.
# Needs Python 3.11 (py launcher). Usage: .\setup_env.ps1
$ErrorActionPreference = "Stop"
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
pip install --no-deps "pyLDAvis==3.3.1"
python -m ipykernel install --user --name hubspot-text-mining --display-name "Python (hubspot-text-mining)"
python -c "import nltk; [nltk.download(p) for p in ['punkt','stopwords','averaged_perceptron_tagger']]"
python -c "import sklearn, pandas, pyLDAvis, pyLDAvis.sklearn; print('OK:', sklearn.__version__, pandas.__version__, pyLDAvis.__version__)"
Write-Host "Done. Run: jupyter lab (select kernel 'Python (hubspot-text-mining)')"
