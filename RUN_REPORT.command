#!/bin/bash
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/Library/TinyTeX/bin/universal-darwin:/Library/TeX/texbin:$PATH"
quarto_bin="$(command -v quarto || true)"
if [ -z "$quarto_bin" ]; then
  quarto_bin="/Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto"
fi
if [ ! -x "$quarto_bin" ]; then
  echo "Quarto was not found. Open this folder's RStudio project and click Render in the QMD."
  exit 1
fi
"$quarto_bin" render IDS702_Final_Project_Report.qmd --to pdf -M latex-auto-install:false
echo "Finished: IDS702_Final_Project_Report.pdf"
