# Author: Julia Liebell-McLean
# Date: 10/24/2025
# Purpose: This script cleans the data for a figure about the UK budget
# Inputs:UK budget data from the Policy Agendas Project
# Outputs: data for a figure, created in a different script

# Read in the UK budget data. This is available at https://www.comparativeagendas.net/project/uk/datasets
# It is referred to as "UK Budgetary Expenditure"
uk_full <- read.csv("data/uk_budget_rounded.csv")

# Select only the necessary columns and filter down to look at 2000-2005
uk <- uk_full |>
  select(year, majorfunction, amount) |>
  filter(year >= 2000 & year <= 2005)

# See how many majorfunctions there are in this dataset
unique(uk$majorfunction)
table(uk$majorfunction)

# So there are entries for the same thirteen categories for each year between 00-05
# The 99 code isn't in the codebook, so let's drop that
uk <- uk |>
  filter(majorfunction!=99)

# Total up the spending on each category for each year
uk <- uk |>
  # Unstack the data to have each row represent a policy function
  pivot_wider(
    names_from = year,
    values_from = amount
  ) |>
   # Total spending across years
  mutate(
    total = rowSums(across(c("2000", "2001", "2002", "2003", "2004", "2005")), na.rm = TRUE)
  ) |>
  # Add a column for function name
  mutate(code = "Macroeconomics")

# Change the codes to reflect the codebook
uk[2,9] <- "Health"
uk[3,9] <- "Agriculture"
uk[4,9] <- "Education"
uk[5,9] <- "Environment"
uk[6,9] <- "Transportation"
uk[7,9] <- "Law and Crime"
uk[8,9] <- "Social Welfare"
uk[9,9] <- "Housing"
uk[10,9] <- "Defense"
uk[11,9] <- "International Affairs"
uk[12,9] <- "Government Operations"
uk[13,9] <- "Culture"

# Divide the total by six to calculate average annual spending
# Divide by 1000 to indicate spending in 1000s and round
uk <- uk |>
  mutate(
    avg = round(total/6000, 2))

# Trim down the data frame to a new one which we'll use to draw the figure
# Drop the last three (which are zero anyway) to make it a top-ten list.
uk_fig <- uk |>
  select(majorfunction, code, avg) |>
  arrange(desc(avg)) |>
  head(10)

