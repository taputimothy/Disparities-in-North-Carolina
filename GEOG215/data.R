# data.R

# Load libraries
library(tidyverse) # Data manipulation and visualization
library(tidycensus) # Accessing Census data

# Set your Census API key
census_api_key <- "e08f10b653ec3d4b72fce1752167a23f0fa11408"

# Download North Carolina income data using tidycensus
nc_income_data <- get_acs(geography = "block group",
                          variables = "B19013_001",
                          state = "NC",
                          geometry = TRUE,
                          key = census_api_key)

# Save the main data to a CSV file
write_csv(nc_income_data, "nc_income_data.csv")

nc_income_data <- nc_income_data %>%
  select(GEOID, NAME, estimate, geometry) %>% 
  rename(county_id = GEOID, county_name = NAME, income_estimate = estimate) %>%
  filter(!is.na(income_estimate))

