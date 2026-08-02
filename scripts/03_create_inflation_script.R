# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Create a year-over-year inflation variable using the
# Consumer Price Index (CPI).
# ==========================================================

library(readr)
library(dplyr)
library(lubridate)

# Import cleaned dataset
cpi_data <- read_csv("data/canada_cpi.csv")

all_items <- cpi_data |>
  filter(`Products and product groups` == "All-items") |>
  select(
    REF_DATE,
    `Products and product groups`,
    VALUE
  ) |>
  mutate(Date = ym(REF_DATE))

# ----------------------------------------------------------
# Create year-over-year inflation variable
# ----------------------------------------------------------

all_items <- all_items |>
  arrange(Date) |>
  mutate(
    Inflation = ((VALUE / lag(VALUE, 12)) - 1) * 100
  )

# ----------------------------------------------------------
# Inspect the inflation variable
# ----------------------------------------------------------

# Display the first 15 rows
head(all_items, 15)

# Verify the CPI values used in the calculation
all_items |>
  select(REF_DATE, VALUE) |>
  head(20)

# Count missing inflation values
sum(is.na(all_items$Inflation))

# Display the first observations with calculated inflation
all_items |>
  filter(!is.na(Inflation)) |>
  head()