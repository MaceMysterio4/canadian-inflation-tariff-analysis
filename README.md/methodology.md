# Methodology

## Data Source

This project uses monthly Consumer Price Index (CPI) data obtained from Statistics Canada's Consumer Price Index database. The dataset covers the period from January 2023 to May 2026 and includes the overall CPI (All-items) as well as several major CPI categories, including Food, Energy, Goods, and Services

## Data Preparation

The data were imported into R using RStudio and cleaned using the `dplyr` package. The analysis focused on the All-items CPI for the main inflation calculations. The date variable (`REF_DATE`) was converted into a date format using the `lubridate` package to allow for time-series analysis.

A year-over-year inflation rate was calculated by comparing each month's CPI with the CPI from the same month in the previous year:

Inflation (%) = ((Current CPI ÷ CPI 12 months earlier) − 1) × 100

The first twelve months of the dataset do not have inflation values because there are no observations from the previous year for comparison.

## Analysis

Several descriptive statistical methods were used to examine Canadian inflation before and after the beginning of the 2025 Canada–U.S. tariff dispute.

These methods included:

- Time-series graph of the overall Consumer Price Index.
- Time-series graph of year-over-year inflation.
- Summary statistics (mean, minimum and maximum inflation).
- Boxplot comparing inflation before and after the tariff dispute.
- Comparisons of major CPI categories (All-items, Food, Energy, Goods and Services).
- Percentage change calculations for each CPI category.
- Comparisons with the Bank of Canada's 2% inflation target.
- Welch two-sample t-test comparing mean inflation before and after the tariff dispute.
## Limitations

This analysis is descriptive and is intended to identify patterns in Canadian inflation over the study period. It does not establish a causal relationship between the tariff dispute and changes in inflation, as many other economic factors—including monetary policy, energy prices and global economic conditions—may also have influenced inflation.
