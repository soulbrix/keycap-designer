#!/bin/zsh
# Publishes the latest keycap designer to https://soulbrix.github.io/keycap-designer/
# Usage: run  ./update-site.sh  from this folder, or drag it into Terminal and press Return.
set -e
cd "$(dirname "$0")"
SRC="../Artwork Overlays/keycap-designer.html"
sed 's#<title>Elektron Keycap Designer</title>#<title>Keycap Designer for Elektron devices</title>#' "$SRC" > index.html
if git diff --quiet -- index.html README.md; then echo "Nothing changed; the site is already up to date."; exit 0; fi
git add index.html README.md
git commit -q -m "Update keycap designer ($(date +%Y-%m-%d))"
git push -q
echo "Pushed. The site updates in a minute or two: https://soulbrix.github.io/keycap-designer/"
