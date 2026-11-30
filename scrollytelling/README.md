# Beyond the Count

Individual scrollytelling presentation by Kanan Gurbanov, Duke MIDS, based on
the IDS 702 team analysis by Kanan Gurbanov, Royce Zhang, and Tiye Ngachoko.

The website is in `docs/`. GitHub Pages serves it from `main:/docs`.
The group final report remains at the repository root.

From the repository root, regenerate charts with:

```sh
Rscript scrollytelling/build_charts.R
python3 scrollytelling/render_charts.py
```

R dependencies: tidyverse, MASS, knitr, jsonlite. The second command needs
Poppler's `pdftoppm` and converts the R-generated chart PDFs to PNGs.
The data source is UCI Drug Consumption (Quantified),
https://doi.org/10.24432/C5TC7S (CC BY 4.0).

Publishing the website does not submit an entry to CAUSE or Canvas.
