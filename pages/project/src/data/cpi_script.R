################################################################################
# Script Name: get_cpi.R
# Author: Leo Furr
# GitHub: leofurr
#
# Purpose: Downloads monthly CPI-U (headline, seasonally adjusted; FRED series
# CPIAUCSL) and saves it as a raw file for data_cleaning.R to use when
# converting nominal Zillow prices to real dollars.
#
# This script only needs to be run ONCE (or when you want newer CPI data).
# It requires a FRED API key stored as FRED_API_KEY in your .Renviron file.
# Anyone running data_cleaning.R does NOT need to run this script or have a
# key, because the saved CSV is included in the project.
#
################################################################################
library(here)
library(tidyverse)
library(fredr)  # reads FRED_API_KEY from .Renviron

cpi_raw <- fredr(series_id = "CPIAUCSL") |>
  select(date, cpi = value)

write.csv(
  cpi_raw,
  "C:/Users/leofu/Downloads/fred_cpiaucsl.csv",
  row.names = FALSE
)

################################################################################
# End of script
