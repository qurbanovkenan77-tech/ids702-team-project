# Drug Consumption (Quantified)

Source and full dictionary: https://archive.ics.uci.edu/dataset/373/drug+consumption+quantified
Study methods: https://arxiv.org/html/1506.06297
Download date: November 5, 2026. License: CC BY 4.0, as listed by UCI.

The original file is comma-separated with no header: 1,885 rows and 32 columns. The QMD assigns column names in the documented source order. It contains all transformations and EDA.

Outcome: number of 14 selected drug types used in the past year; CL3-CL6 count as use. Excludes alcohol, caffeine, chocolate, nicotine, and fictitious Semeron. `Meth` is methadone, not methamphetamine. This derived outcome measures breadth of reported use, not dose, frequency, addiction severity, or harm.

Exclude 8 respondents with Semer other than CL0, leaving 1,877. Source gender: +0.48246 female; -0.48246 male. Age and education are decoded to factors; all mappings are in the proposal. Personality measures use the source's quantified numeric scale, centered in the analysis sample.
