# JLPT Study Tool

> **There's a newer version:** [pleasequizme.com](https://pleasequizme.com/ja), with N5–N1 vocabulary, more question types
> and community stats. This page stays up as it is.

An interactive N5 / N4 grammar and vocabulary quiz, hosted on GitHub Pages.

**Live quiz:** https://mtcarlone.github.io/jlpt-study-guide/

## Quiz modes

- Sentence → grammar point (skips points found in almost every sentence, like particles; wrong options never include grammar the sentence also uses)
- Japanese → English
- English → Japanese
- Definition → grammar point
- Study notes: term → meaning
- Study notes: word → reading
- Vocabulary: word → meaning, kanji → reading, meaning → word (N5 + N4 vocabulary; use the Level chips to pick one or both)
- Mix & match: tick any combination of the modes above in a popup that shows two examples of each
- Everything: a random mix of all of the above

Missed questions are re-asked at the end of each quiz until answered correctly, and are remembered in the browser for "Only questions I've missed".

Keys: `1`–`4` answer, `Space` (or tapping anywhere outside the buttons) shows/hides furigana, `Enter` goes to the next question.

## Content and credits

| What | Source | License |
| --- | --- | --- |
| Example sentences, translations, furigana | [Tatoeba](https://tatoeba.org) | CC BY 2.0 FR |
| N5 / N4 vocabulary | [Open Anki JLPT Decks](https://github.com/jamsinclair/open-anki-jlpt-decks), based on Jonathan Waller's JLPT lists | MIT / CC BY |
| Grammar explanations | Written for this project | — |
| Study notes | The author's own | — |

Each grammar point links to its full lesson on [J-nihongo](https://j-nihongo.com) ("Learn more"), and each sentence links to its Tatoeba source.

## Updating the questions

`docs/data.json` is generated in the sibling [language-quiz-me](../language-quiz-me) repo. Build it there, then copy it here:

```sh
(cd ../language-quiz-me && npm run build:ja)
./scripts/update_data.sh
```

Commit and push `docs/data.json`; GitHub Pages redeploys automatically.

## Running locally

```sh
python3 -m http.server -d docs
```

Then open http://localhost:8000. (Opening `docs/index.html` directly from disk won't work, because the browser blocks it from loading `data.json`.)

## GitHub Pages setup

Settings → Pages → Source: **Deploy from a branch**, Branch: `main`, Folder: `/docs`.
