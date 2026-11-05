# IDS 702 project proposal

Team: Kanan Gurbanov, Royce Zhang, Tiye Ngachoko.

Repository: https://github.com/qurbanovkenan77-tech/ids702-team-project

Open `IDS702_Proposal.Rproj` in RStudio, then open `702_Project_Proposal.qmd`. All R code is in the QMD. Keep the `data` folder beside it.

- Option 1: UCI Student Performance, Portuguese-course file.
- Option 2: UCI Drug Consumption (Quantified), replacing Bike Sharing.

Option 2 plans multiple linear regression with seven personality measures, age group, education, recorded gender, and sensation-seeking-by-gender and impulsivity-by-gender interactions. Its outcome is the number of 14 selected drug types used in the past year. The proposal defines the count and its limitations. No models have been fitted.

The original template structure is retained. The previous page-break typo and missing study-time axis label are corrected. Review the proposed team charter, verify neither dataset was used in class, and arrange access for teammates and the instructor because the repository is private.

Render after review with RStudio's Render button or `quarto render 702_Project_Proposal.qmd --to pdf`. The R code uses `knitr`; PDF rendering also requires Quarto and TeX. Original data and source notes are in `data/raw` and `data/documentation`.
