# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Clean the raw CPI dataset by selecting the All-items CPI,
# keeping the required variables, converting the date and
# checking the cleaned dataset.
# ==========================================================

library(readr)
library(dplyr)
library(lubridate)


# Import Statistics Canada CPI dataset
cpi_data <- read_csv("data/canada_cpi.csv")


# ----------------------------------------------------------
# Clean the dataset
# ----------------------------------------------------------

# Keep only the All-items CPI observations
all_items <- cpi_data |>
  filter(`Products and product groups` == "All-items") |>
  select(
    REF_DATE,
    `Products and product groups`,
    VALUE
  )


# Convert REF_DATE into a date variable
all_items <- all_items |>
  mutate(
    Date = ym(REF_DATE)
  )


# ----------------------------------------------------------
# Inspect the cleaned dataset
# ----------------------------------------------------------

# Display the first six rows
head(all_items)

# Display dataset dimensions
dim(all_items)

# Check for missing values
sum(is.na(all_items$VALUE))