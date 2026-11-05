# IDS 702 proposal — original template structure

Team: Kanan Gurbanov, Royce Zhang, Tiye Ngachoko.

Open `IDS702_Proposal.Rproj` in RStudio, then open `702_Project_Proposal.qmd`. All EDA code is R and lives in that QMD. The supplied template's YAML format, headings, numbering (including the duplicate 4.2), section order, instructions, and table headers are preserved. Responses and required EDA chunks have been inserted where needed.

## Data included

- `data/raw/student-por.csv`: 649 student records, 33 original variables. Original source: https://archive.ics.uci.edu/dataset/320/student+performance
- `data/raw/day.csv`: 731 daily bike-sharing records, 16 original variables. Original source: https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset
- `data/documentation/`: original dictionaries and download provenance with SHA-256 hashes.

Both are UCI datasets. UCI was not one of the instructor's suggested sources, but the assignment permits other sources. You chose to retain these two datasets. Confirm neither was used in class before submission. The proposal contains descriptive EDA and planned models; no models have been fitted. The charter answers are proposed agreements for team review.

## Render after reviewing

Keep the QMD and `data` folder together. Click Render in RStudio, double-click `render.command`, or run:

```sh
quarto render 702_Project_Proposal.qmd --to pdf
```

The only R package used by the EDA is `knitr`. If needed: `install.packages("knitr")`. A PDF render also requires Quarto and a TeX installation. The current QMD preserves `format: pdf` exactly as in the supplied template. No newly rendered PDF is included in this revised ZIP. Any PDF left in the earlier working folder is the previous layout, not this revised QMD.

## GitHub repository

https://github.com/qurbanovkenan77-tech/ids702-team-project

The repository is private. The owner must invite teammates and the instructor as needed using their GitHub usernames. All analysis code is in the QMD; data files are in `data/raw/`.

## Final checks

- Review both research questions and the statistical plans.
- Confirm class eligibility of the two datasets.
- Agree on meeting times, attendance policy, communication channel, and uploader.
- Verify that teammates and the instructor have repository access.
- Render and inspect the PDF, confirming that EDA is at most three pages per option.
- Submit one proposal for the correct Canvas group by November 8, 11:59 PM, verifying the course time zone.
