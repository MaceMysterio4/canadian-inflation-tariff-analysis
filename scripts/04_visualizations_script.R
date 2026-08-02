# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Create and save visualizations used throughout the project.
# ==========================================================

library(readr)
library(dplyr)
library(ggplot2)
library(lubridate)

cpi_data <- read_csv("data/canada_cpi.csv")

# All-items dataset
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
      Date < as.Date("2025-02-01"),
      "Before",
      "After"
    )
  )

# ----------------------------------------------------------
# Figure 1: Overall CPI Trend
# ----------------------------------------------------------

cpi_plot <- ggplot(all_items,
                   aes(x = Date,
                       y = VALUE)) +
  geom_line() +
  labs(
    title = "Canadian Consumer Price Index (All-items), 2023–2026",
    x = "Date",
    y = "CPI Index"
  )

cpi_plot

ggsave(
  "figures/01_cpi_trend.png",
  plot = cpi_plot,
  width = 8,
  height = 5
)

# ----------------------------------------------------------
# Figure 2: Year-over-Year Inflation
# ----------------------------------------------------------

inflation_plot <- ggplot(all_items,
                         aes(x = Date,
                             y = Inflation)) +
  geom_line() +
  geom_hline(
    yintercept = 2,
    linetype = "dashed"
  ) +
  labs(
    title = "Canadian Inflation Rate (Year-over-Year)",
    x = "Date",
    y = "Inflation (%)"
  )

inflation_plot

geom_vline(
  xintercept = as.Date("2025-03-01"),
  linetype = "dotted"
)

ggsave(
  "figures/02_inflation_rate.png",
  plot = inflation_plot,
  width = 8,
  height = 5
)

# ----------------------------------------------------------
# Figure 3: CPI Categories
# ----------------------------------------------------------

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
  mutate(
    Date = ym(REF_DATE)
  )

category_plot <- ggplot(
  category_data,
  aes(
    x = Date,
    y = VALUE,
    colour = `Products and product groups`
  )
) +
  geom_line() +
  labs(
    title = "Canadian Consumer Price Index by Category",
    x = "Date",
    y = "CPI Index",
    colour = "Category"
  )

category_plot

# Indicating Beginning of Tariffs in March 2025
ggplot(category_data,
       aes(x = Date,
           y = VALUE,
           colour = `Products and product groups`)) +
  geom_line(linewidth = 1) +
  geom_vline(
    xintercept = as.Date("2025-03-01"),
    linetype = "dashed"
  ) +
  labs(
    title = "Canadian CPI by Category (2023–2026)",
    subtitle = "Dashed line indicates the beginning of the 2025 Canada–U.S. tariff dispute",
    x = "Date",
    y = "CPI Index",
    colour = "Category"
  )

ggsave(
  "figures/03_cpi_categories.png",
  width = 8,
  height = 5
)

# ----------------------------------------------------------
# Figure 4: Inflation Before and After Tariffs
# ----------------------------------------------------------

boxplot <- ggplot(
  all_items,
  aes(
    x = Tariff_Period,
    y = Inflation
  )
) +
  geom_boxplot() +
  labs(
    title = "Canadian Inflation Before and After the 2025 Tariff Dispute",
    x = "Tariff Period",
    y = "Inflation (%)"
  )

boxplot

ggsave(
  "figures/04_boxplot.png",
  plot = boxplot,
  width = 8,
  height = 5
)
