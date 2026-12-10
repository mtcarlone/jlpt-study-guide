#!/bin/sh
# Copies the quiz data built by the sibling language-quiz-me repo (npm run build:ja) into docs/.
set -e
here=$(cd "$(dirname "$0")/.." && pwd)
src="$here/../language-quiz-me/public/content/ja/jlpt.json"
[ -f "$src" ] || { echo "Not found: $src (build it with 'npm run build:ja' in language-quiz-me)"; exit 1; }
cp "$src" "$here/docs/data.json"
echo "Updated docs/data.json"
