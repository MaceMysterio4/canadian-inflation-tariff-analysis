# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Produce summary statistics and comparison tables for
# inflation before and after the 2025 tariff dispute.
# ==========================================================

library(readr)
library(dplyr)
library(lubridate)

cpi_data <- read_csv("data/canada_cpi.csv")

# All-items dataset with inflation and tariff-period variables
all_items <- cpi_data |>
  filter(`Products and product groups` == "All-items") |>
  select(
    REF_DATE,
    `Products and product groups`,
    VALUE
  ) |>
  mutate(Date = ym(REF_DATE)) |>
  arrange(Date) |>
  mutate(
    Inflation = ((VALUE / lag(VALUE, 12)) - 1) * 100,
    Tariff_Period = if_else(
      Date < as.Date("2025-02-01"),
      "Before",
      "After"
    )
  )

# Category dataset
categories <- c(
  "All-items",
  "Food",
  "Energy",
  "Goods",
  "Services"
)

category_data <- cpi_data |>
  filter(`Products and product groups` %in% categories) |>
  select(
    REF_DATE,
    `Products and product groups`,
    VALUE
  ) |>
  mutate(Date = ym(REF_DATE))

# ----------------------------------------------------------
# 1. Overall inflation summary
# ----------------------------------------------------------

overall_summary <- all_items |>
  summarise(
    Average_Inflation = mean(Inflation, na.rm = TRUE),
    Min_Inflation = min(Inflation, na.rm = TRUE),
    Max_Inflation = max(Inflation, na.rm = TRUE),
    Observations = sum(!is.na(Inflation))
  )

print(overall_summary)

# ----------------------------------------------------------
# 2. Inflation before vs. after tariffs
# ----------------------------------------------------------

before_after_summary <- all_items |>
  group_by(Tariff_Period) |>
  summarise(
    Average_Inflation = mean(Inflation, na.rm = TRUE),
    Min_Inflation = min(Inflation, na.rm = TRUE),
    Max_Inflation = max(Inflation, na.rm = TRUE),
    Observations = sum(!is.na(Inflation)),
    .groups = "drop"
  )

print(before_after_summary)

# ----------------------------------------------------------
# 3. Inflation relative to the Bank of Canada target
# ----------------------------------------------------------

target_summary <- all_items |>
  filter(!is.na(Inflation)) |>
  group_by(Tariff_Period) |>
  summarise(
    Months_Above_Target = sum(Inflation > 2),
    Months_At_or_Below_Target = sum(Inflation <= 2),
    Total_Months = n(),
    .groups = "drop"
  )

print(target_summary)

# ----------------------------------------------------------
# 4. Percentage change in CPI categories
# ----------------------------------------------------------

category_summary <- category_data |>
  group_by(`Products and product groups`) |>
  summarise(
    Start_CPI = first(VALUE),
    End_CPI = last(VALUE),
    Percent_Change = ((End_CPI - Start_CPI) / Start_CPI) * 100,
    .groups = "drop"
  )

print(category_summary)



