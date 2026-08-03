# Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute

**Author:** Mason Cooper

**Project Type:** Data Analytics Portfolio Project

**Software:** R & RStudio

## Project Overview

This project analyzes Canadian inflation before and after the 2025 Canada–U.S. tariff dispute using monthly Consumer Price Index (CPI) data from Statistics Canada. The analysis focuses on overall inflation trends, compares inflation before and after the tariff dispute, examines changes across major CPI categories and evaluates inflation relative to the Bank of Canada's 2% inflation target

------------------------------------------------------------------------

## Research Questions

1. How has Canadian inflation changed since the beginning of the 2025 Canada–U.S. tariff dispute?

2. Did average Canadian inflation differ before and after the tariff dispute?

3. How did major CPI categories respond over the study period?

4. How did inflation compare with the Bank of Canada's 2% inflation target?

------------------------------------------------------------------------

## Data Source

Source: Statistics Canada Consumer Price Index (CPI)

Time period: January 2023 – May 2026

Frequency: Monthly observations

------------------------------------------------------------------------

## Tools Used

- R
- RStudio
- dplyr
- ggplot2
- lubridate

------------------------------------------------------------------------

## Progress

## Project Status

✅ Imported CPI data

✅ Cleaned and prepared the dataset

✅ Calculated year-over-year inflation

✅ Created multiple data visualizations

✅ Compared inflation before and after the tariff dispute

✅ Compared major CPI categories

✅ Compared inflation with the Bank of Canada's 2% target

✅ Conducted a Welch two-sample t-test

✅ Produced summary statistics and interpretation

------------------------------------------------------------------------

## Key Findings So Far

- Overall CPI increased throughout the study period.
- Average inflation was slightly lower after the tariff dispute than before.
- Energy prices were substantially more volatile than the other CPI categories.
- Food and Services followed relatively steady upward trends.
- The Welch two-sample t-test found no statistically significant difference in average inflation before and after the tariff dispute.

------------------------------------------------------------------------

## Future Improvements

- Perform formal statistical tests comparing the pre- and post-tariff periods.
- Investigate individual CPI categories in greater detail.
- Produce a final written report summarizing the results.

# Comparison With Bank of Canada's Inflation Target

- Bank of Canada's inflation target is a useful benchmark to evaluate inflation during the study period
- Prior to the 2025 Canada–U.S. tariff dispute, inflation exceeded the 2% target in 8 of 13 observed months (\~62%)
- Following the tariff dispute, inflation exceeded the target in 10 of 16 months (\~63%)
- The similarity in proportions suggests that inflation remained above the BoC's target comparable rate before and after
- While inflation fluctuated over time, the descriptive evidence does not indicate a substantial change in how often inflation exceeded the target

# Future Work

Possible future extensions include:

- Analyze a longer time period.
- Examine monthly inflation rates alongside year-over-year inflation.
- Include exchange rates or interest rates as additional explanatory variables.
- Estimate a regression model to explore the relationship between tariffs and inflation while controlling for other economic factors.
- Expand the analysis to compare Canada with other countries affected by the tariff dispute.

## Repository Structure

data/
    canada_cpi.csv

scripts/
    01_load_data.R
    02_clean_data.R
    03_create_inflation.R
    04_visualizations.R
    05_summary_analysis.R
    06_statistical_tests.R

figures/
    01_cpi_trend.png
    02_inflation_rate.png
    03_cpi_categories.png
    04_boxplot_before_after.png

report/
    methodology.md
    results.md
    conclusion.md

README.md
Canadian_Inflation_Report.docx


Skills demonstrated: Data cleaning, exploratory data analysis, data visualization, descriptive statistics, hypothesis testing and reproducible research using R
