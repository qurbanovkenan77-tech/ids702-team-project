# IDS 702 proposal

GitHub: https://github.com/qurbanovkenan77-tech/ids702-team-project

## Open and render

1. Extract the whole ZIP. Keep the QMD, `_quarto.yml`, and `data` folder together.
2. Open `IDS702_Proposal.Rproj` in RStudio, then open `702_Project_Proposal.qmd`.
3. Click **Render** and wait until RStudio reports that the PDF was created.

The checked PDF is also included for your group to read immediately. **Run All** executes the R chunks and produces their results; it does not assemble the PDF. Setup chunks are intentionally hidden. A final `>` prompt means R is ready for another command.

Required software: R, RStudio/Quarto, the R package `knitr`, and a TeX installation that provides XeLaTeX. If a groupmate has not set up PDF rendering, run `install.packages("knitr")` in R and `quarto install tinytex` in a terminal. No extra data downloads are needed.

The document explicitly uses XeLaTeX, and the Quarto project uses this folder for data paths. In RStudio, the first chunk also uses the saved QMD's folder for Run All. There are no personal absolute paths in the shared files.

Both datasets, the original template sections, basic R EDA, and the planned interaction models are retained. No models are fitted. Confirm the team charter and class eligibility of both datasets before submission. The GitHub repository is private, so teammates and the instructor need access.
