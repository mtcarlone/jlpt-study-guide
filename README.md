# JLPT Study Tool

An interactive N5 / N4 grammar and vocabulary quiz built from `_quiz_bank.md`, hosted on GitHub Pages.

**Live quiz:** https://mtcarlone.github.io/jlpt-study-guide/

## Quiz modes

- Sentence → grammar point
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

## Updating the questions

Edit `_quiz_bank.md`, then regenerate the quiz data:

```sh
python3 scripts/build_quiz.py
```

This writes `docs/data.json`. Commit and push both files; GitHub Pages redeploys automatically.

The `## Vocabulary` section is generated from the j-nihongo.com N5 and N4 vocabulary lists, copied exactly as the site gives them. To refresh it:

```sh
python3 scripts/import_vocabulary.py && python3 scripts/build_quiz.py
```

## Running locally

```sh
python3 -m http.server -d docs
```

Then open http://localhost:8000. (Opening `docs/index.html` directly from disk won't work, because the browser blocks it from loading `data.json`.)

## GitHub Pages setup

Settings → Pages → Source: **Deploy from a branch**, Branch: `main`, Folder: `/docs`.
