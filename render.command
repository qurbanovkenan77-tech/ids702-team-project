#!/bin/zsh
set -euo pipefail
cd -- "$(dirname -- "$0")"
export PATH="/Users/user/Library/TinyTeX/bin/universal-darwin:$PATH"
if command -v quarto >/dev/null 2>&1; then
  quarto render 702_Project_Proposal.qmd --to pdf
elif [[ -x /Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto ]]; then
  /Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto render 702_Project_Proposal.qmd --to pdf
else
  print 'Install Quarto or open this project in a recent RStudio and click Render.'
  exit 1
fi
