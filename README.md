# Personality Traits and Past-Year Drug Use

IDS 702 final project by Kanan Gurbanov, Royce Zhang, and Tiye Ngachoko.

## Research question

We examined how seven personality traits were associated with the number of drug types adults reported using in the past year. We also asked whether the associations for sensation seeking and impulsivity differed by gender.

## Data and methods

We used the UCI *Drug Consumption (Quantified)* survey and analyzed 1,877 adults after excluding eight respondents who reported using Semeron, a fictitious drug. For each respondent, we counted how many of 14 selected drug types they used in the past year. [UCI dataset](https://doi.org/10.24432/C5TC7S)

We fitted a quasi-Poisson regression to account for overdispersion. The model included all seven personality scores, age group, education level, gender, and gender interactions with sensation seeking and impulsivity.

## Main findings

- In the primary log-linear model, a one-unit higher sensation-seeking score was associated with a 55.4% higher expected drug-type count among females and a 17.9% higher count among males. The impulsivity association showed little evidence of a gender difference.
- Adding quadratic terms improved model fit (*p* = 0.00325). The sensation-seeking interaction remained significant (*p* ≈ 0.000020), while the impulsivity interaction remained nonsignificant (*p* = 0.284).
- The study used self-reported data and recruited participants through referrals, which limits how broadly the estimated associations can be applied.

## Repository files

- [Final report PDF](IDS702_Final_Project_Report.pdf)
- [Final report source](IDS702_Final_Project_Report.qmd)
- [Drug consumption dataset](data/drug_consumption.data)
- Course proposal ([PDF](702_Project_Proposal.pdf) and [Quarto source](702_Project_Proposal.qmd))

## Run the final report

Open `IDS702_Report.Rproj` in RStudio, open
`IDS702_Final_Project_Report.qmd`, and click **Render**. The QMD can also be
rendered on its own: it includes a compressed copy of the exact public dataset
and uses that copy if `data/drug_consumption.data` is absent. No internet
connection or separate data download is needed. A checksum verifies the input. A QMD is a Quarto document; do not source it as a plain R script.
The default project render target is the final report.

Required R packages are `tidyverse`, `MASS`, `knitr`, and `rmarkdown`. Install
missing packages once in the R console:

```r
install.packages(c("tidyverse", "MASS", "knitr", "rmarkdown"))
```

PDF rendering requires Quarto and a LaTeX distribution with XeLaTeX. Quarto is
bundled with current RStudio installations. With Quarto available in Terminal:

```sh
quarto render IDS702_Final_Project_Report.qmd --to pdf
```

On macOS, `./RUN_REPORT.command` also checks the standard RStudio-bundled
Quarto and TinyTeX locations. It does not install software automatically.

The final report was successfully rendered and visually checked on December 8,
2026: seven pages total, comprising a two-page stakeholder memo, a three-page
technical appendix, one page of full model estimates, and one page of references. All analysis code is in the single report QMD. Code and console
output are hidden in the PDF. The superseded final-report draft was removed;
the original proposal is retained for reference.

## Individual scrollytelling story

[Read Beyond the Count](https://qurbanovkenan77-tech.github.io/ids702-team-project/)
by Kanan Gurbanov. The story explores personality and the breadth of past-year
drug use, with interactive comparisons and source notes.
[Chart source and reproduction instructions](scrollytelling/README.md).

This website is hosted with free GitHub Pages. Publication is separate from
any CAUSE contest or Canvas submission.

The standalone QMD was tested on December 9, 2026 in a separate folder with
no data file and no network access. It rendered the same seven-page PDF; all
report text, model results, and rendered page images were unchanged. R, the
listed R packages, Quarto, and XeLaTeX are still required.
