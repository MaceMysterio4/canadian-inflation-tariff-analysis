# ==========================================================
# Project: Canadian Inflation and the 2025 Canada–U.S. Tariff Dispute
# Author: Mason Cooper
# Purpose:
# Import the Statistics Canada CPI dataset inspect the raw data.
# ==========================================================


# Load required packages
library(readr)


# Import Statistics Canada CPI dataset
cpi_data <- read_csv("data/canada_cpi.csv")


# ----------------------------------------------------------
# Inspect the raw dataset
# ----------------------------------------------------------

# Display initial 6 rows
head(cpi_data)

# Display column names
colnames(cpi_data)

# Display dataset dimensions
dim(cpi_data)

# Display available CPI categories
unique(cpi_data$`Products and product groups`)