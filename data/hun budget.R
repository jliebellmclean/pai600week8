# Author: Julia Liebell-McLean
# Date: 10/24/2025
# Purpose: This script cleans the data for a figure about the Hungary budget
# Inputs: Hungary budget data from the Policy Agendas Project
# Outputs: data for a figure, created in a different script

# Use the data about the Hungarian budget. This is available here: https://www.comparativeagendas.net/project/hungary/datasets
# The set spans from 1868-2018, but we will use only data from the early 2000s.
hun_full <- read.csv("data/hungary_budget_18682018.csv")

# Keep the year, function, and amount of money. Filter to 2000-2005
hun <- hun_full |>
  select(year, majorfunction, amount) |>
  filter(year >= 2000 & year <= 2005)

# Check to see how many majorfunction we're working with
unique(hun$majorfunction)
table(hun$majorfunction)

# This is a bit more messy than the UK data because there are multiple entries
# for different policy functions for a single year. Let's drop the 9999 values
hun <- hun |>
  filter(majorfunction != 9999)

# Group the data by majorfunction and then sum all the values for each year
hun <- hun |>
  group_by(majorfunction) |>
  summarize(
    amount = sum(amount)) |>
  # Add a column for function name
  mutate(code = "Macroeconomics") |>
  # Find the average annual amount spent billions of HUF
  mutate(avg = round(amount/6000, 2))
  
# Replace the code for each function to reflect the codebook
hun[2,3] <- "Civil Rights"
hun[3,3] <- "Health"
hun[4,3] <- "Agriculture"
hun[5,3] <- "Labor"
hun[6,3] <- "Education"
hun[7,3] <- "Environment"
hun[8,3] <- "Energy"
hun[9,3] <- "Immigration"
hun[10,3] <- "Transportation"
hun[11,3] <- "Law and Crime"
hun[12,3] <- "Social Welfare"
hun[13,3] <- "Housing"
hun[14,3] <- "Domestic Commerce"
hun[15,3] <- "Defense"
hun[16,3] <- "Technology"
hun[17,3] <- "Foreign Trade"
hun[18,3] <- "International Affairs"
hun[19,3] <- "Government Operations"
hun[20,3] <- "Public Lands"
hun[21,3] <- "Culture"


# Trim down the data frame to a new one which we'll use to draw the figure
# Pick only the top ten functions
hun_fig <- hun |>
  arrange(desc(avg)) |>
  select(-amount) |>
  head(10)

