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

- [Final report source](IDS702_Final_Project_Report.qmd)
- [Report draft](IDS702_Final_Project_Draft.qmd)
- [Drug consumption dataset](data/drug_consumption.data)
- Course proposal ([PDF](702_Project_Proposal.pdf) and [Quarto source](702_Project_Proposal.qmd))
