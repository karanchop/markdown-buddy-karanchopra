> **AI Assistance Declaration**: I used Claude (Sonnet 5.5, Anthropic) to draft and format the README, the R Markdown file and the reflection layout. I verified outputs using the GitHub preview, knitting in RStudio and a comparison with the dplyr README. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

# Sales Data Cleaning in R

A small R project that cleans a synthetic sales dataset with base R and summarises it by product.

## Overview

The raw file has missing products, missing quantities, zero and negative quantities, and duplicate rows. The script fixes these and saves a clean file. All data is synthetic.

## Project Structure

```text
markdown-buddy-karanchopra/
├── README.md
├── Reflection.md
├── clean_sales.Rmd
├── data/
│   └── sales_data_dirty.csv
└── scripts/
    └── clean_sales.R
```

## Installation

Install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/). No extra packages are needed.

## Example Usage

Run the script from the project folder:

```r
source("scripts/clean_sales.R")
```

Or open `clean_sales.Rmd` in RStudio and click **Knit** to see the explained version.

## Dependencies

Base R only. The script uses `read.csv`, `aggregate` and `write.csv`, so there is nothing to install.

## License

MIT License. Free to use for learning.

## AI Assistance Disclosure

- **Tool:** Claude, Sonnet 5.5, Anthropic.
- **Changes after review:** I checked the code chunks, fixed file paths, and confirmed the README renders on GitHub.
