# HubSpot Marketing Blog: Web Scraping & Text Mining

An end-to-end text-analytics project in Python: scrape ~8,000 articles from the HubSpot Marketing blog, build a structured dataset, then apply sentiment classification, clustering and topic modelling.

## Pipeline

| Notebook                                          | What it does                                                                                                                                                                                                                                                                                                                                                                                             |
| ------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `notebooks/01_scrape_articles.ipynb`            | Walks listing pages 1–413 of `blog.hubspot.com/marketing` with `requests` + `BeautifulSoup`, saves each article's HTML, then extracts title, publish date, body text and author into a tab-separated `data/htmlInfo.csv`. Sleeps 1 s after each saved article.                                                                                                                                  |
| `notebooks/02_sentiment_classification.ipynb`   | Splits articles into sentences (NLTK), keeps sentences with TextBlob subjectivity ≥ 0.95, randomly samples 2,000 for hand-labelling (`neutral` / `positive` / `negative`), vectorises with TF-IDF and compares 8 classifiers (k-NN, logistic regression, multinomial NB, decision tree, random forest, linear SVM, RBF SVM, MLP) on raw, class-balanced and reduced versions of the labelled set. |
| `notebooks/03_clustering_topic_modelling.ipynb` | TF-IDF on the article bodies, K-means (k = 5) with sampled-article and top-word inspection per cluster, then LDA topic modelling (2 topics) visualised with pyLDAvis.                                                                                                                                                                                                                                    |

```
01 scrape  ->  data/htmlInfo.csv  ->  02 sentiment classification
                                  ->  03 clustering + LDA
```

## Results (stated plainly)

- **Dataset:** ~8,000 articles after dropping rows with missing fields.
- **Sentiment classification:** the labelled sample is imbalanced (after de-duplication: 1,191 neutral, 642 positive, 162 negative). The best test accuracy across models is about **0.60**, which is roughly what always predicting "neutral" gives (~0.60). Several models reach ~0.999 train accuracy, i.e. they overfit. Balancing the classes lowered accuracy (0.35–0.50) because the test sets are small. Treat this notebook as a model-comparison exercise, not a usable sentiment model; more labelled data and a better labelling protocol would be the next step.
- **Clustering:** K-means with k = 5 gives one dominant cluster (~4,300 articles) and four smaller ones; clusters are interpreted by sampling articles and counting top nouns/terms.
- **Topics:** with 2 LDA topics the main split is content/social-media/email marketing vocabulary versus the remainder; more topics would be needed for finer themes. The number of clusters/topics was chosen by hand, not by a metric.
- Figures above are from my original full run of the notebooks; outputs are cleared in this repository, so a fresh run will give slightly different numbers (especially the clustering and topics, which depend on the scraped articles).

## Run it

Setup (Python 3.11 recommended; the pinned library versions are older):

```bash
bash setup_env.sh            # macOS/Linux   (Windows: .\setup_env.ps1)
source .venv/bin/activate    # Windows: .\.venv\Scripts\Activate.ps1
jupyter lab                  # pick the kernel "Python (hubspot-text-mining)"
```

The script creates `.venv`, installs `requirements.txt`, installs pyLDAvis 3.3.1 with `--no-deps`, registers the Jupyter kernel and downloads the NLTK data.

Run notebook 01 first (a full scrape takes hours because of the 1-second delay; stop early if you only want a sample), then 02 and 03. Data is written to `data/` (git-ignored). NLTK resources are downloaded by the notebooks.

Notebook 02 also reads `data/labelled_sentences.csv` (the hand-labelled sample). That file is not included; see `data/README.md`. Cells before the labelling step run without it.

| `labelled_sentences.csv` | included | 2,000 hand-labelled sentences (`neutral` / `positive` / `negative`), sampled from the scraped articles. Included as a worked example so notebook 02 can run without scraping or labelling. |

**Attribution:** the sentences in `labelled_sentences.csv` are excerpts from articles on the HubSpot Marketing blog (blog.hubspot.com/marketing). The text belongs to HubSpot and is included only for research and educational purposes. The labels were added by me.

`pyLDAvis.sklearn` was removed in pyLDAvis 3.4, so pyLDAvis is pinned to 3.3.1, which needs the older scikit-learn/pandas pinned in `requirements.txt`.

## Data and ethics

The article text belongs to HubSpot, so the scraped data (`htmlInfo.csv`) and saved HTML are **not** in this repository, and only code is published. The one exception is `data/labelled_sentences.csv`: 2,000 short sentences from the blog, which I labelled by hand, included as an example of the labelled data format and so that notebook 02 can be run without scraping. These excerpts remain HubSpot's text and are shared for research and educational purposes only. If you re-run the scraper, check the site's `robots.txt` and terms of use first, keep the delay, and use the data for personal learning/research only. 

The labelled sentences come from my original scrape, so a fresh scrape will sample different sentences.

## Layout

```
notebooks/   the three notebooks
data/        git-ignored; created at run time
requirements.txt
```

## Known limitations

- Scraper depends on HubSpot's CSS class names at the time it was written; if the markup has changed, the selectors will need updating.
- No error handling or retries around `requests.get`; the 1 s delay applies only after saved articles.
- Labels cover a 2,000-sentence sample only.
