# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Perform statistical tests comparing Canadian inflation
# before and after the 2025 Canada–U.S. tariff dispute.
# ==========================================================

library(readr)
library(dplyr)
library(lubridate)

cpi_data <- read_csv("data/canada_cpi.csv")

all_items <- cpi_data |>
  filter(`Products and product groups` == "All-items") |>
  select(
    REF_DATE,
    `Products and product groups`,
    VALUE
  ) |>
  mutate(
    Date = ym(REF_DATE)
  ) |>
  arrange(Date) |>
  mutate(
    Inflation = ((VALUE / lag(VALUE, 12)) - 1) * 100,
    Tariff_Period = if_else(
      Date < as.Date("2025-03-01"),
      "Before",
      "After"
    )
  )


# ----------------------------------------------------------
# Welch Two-Sample t-test
# ----------------------------------------------------------

t_test_results <- t.test(
  Inflation ~ Tariff_Period,
  data = all_items
)

t_test_results