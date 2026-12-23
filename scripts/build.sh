#!/usr/bin/env sh
# Compile every template and refresh the README previews, then compile resume/.
# Needs a TeX distribution with latexmk (TeX Live or MiKTeX) and pdftoppm
# (Poppler; ships with MiKTeX and most Linux distributions).
set -eu
cd "$(dirname "$0")/.."

for dir in templates/*/; do
  name=$(basename "$dir")
  latexmk -pdf -cd -interaction=nonstopmode -halt-on-error -quiet "$dir/resume.tex"
  pdftoppm -png -r 120 -singlefile "$dir/resume.pdf" "previews/$name"
  echo "built $name"
done

latexmk -pdf -cd -interaction=nonstopmode -halt-on-error -quiet resume/resume.tex
echo "built resume"
