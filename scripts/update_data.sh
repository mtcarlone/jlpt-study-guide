#!/bin/sh
# Copies the quiz data built by the sibling language-quiz-me repo (npm run build:ja) into docs/.
set -e
here=$(cd "$(dirname "$0")/.." && pwd)
src="$here/../language-quiz-me/public/content/ja/jlpt.json"
[ -f "$src" ] || { echo "Not found: $src (build it with 'npm run build:ja' in language-quiz-me)"; exit 1; }
# This site only offers N5 / N4, so N3–N1 vocabulary is left out to keep the page light.
node -e '
const fs = require("fs"); const d = JSON.parse(fs.readFileSync(process.argv[1], "utf8"));
d.words = d.words.filter((w) => w.level === "N5" || w.level === "N4");
fs.writeFileSync(process.argv[2], JSON.stringify(d));' "$src" "$here/docs/data.json"
echo "Updated docs/data.json"
