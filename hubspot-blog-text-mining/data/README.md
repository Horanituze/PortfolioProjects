# data/

Generated at run time and git-ignored, except for `labelled_sentences.csv`.

| File                       | Produced by | Notes                                                                                                                                                                                            |
| -------------------------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `projectHTMLs/`          | notebook 01 | one saved HTML file per article                                                                                                                                                                  |
| `htmlInfo.csv`           | notebook 01 | tab-separated: file_name, article_title, article_datePublished, article_bodyText, article_author                                                                                                 |
| `random_output.csv`      | notebook 02 | 2,000 random sentences to label (`sentence\|classification`)                                                                                                                                    |
| `labelled_sentences.csv` | included    | 2,000 hand-labelled sentences (`neutral` / `positive` / `negative`), sampled from the scraped articles. Included as a worked example so notebook 02 can run without scraping or labelling. |

**Attribution:** the sentences in `labelled_sentences.csv` are excerpts from articles on the HubSpot Marketing blog (blog.hubspot.com/marketing). The text belongs to HubSpot and is included only for research and educational purposes. The labels were added by me.
