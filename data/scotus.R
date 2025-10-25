# Author: Julia Liebell-McLean
# Date: October 24, 2025
# Purpose: Cleans and structures the data from Supreme Court cases to make the graphic
# Inputs: Supreme Court Data

library(haven)
library(tidyverse)

# Read in the data set
# For this, I am using the Supreme Court cases data set
scotus_full <- read.csv("data/judiciary-supremecourt-dataset.csv")

# List the variable names
names(scotus_full)

# Select for the variables that are of interest
scotus <- scotus_full |>
  select(id, year, majortopic, subtopic) |>
  # Add a variable to indicate decade
  mutate(decade = (year %/% 10) * 10)

# See how many entries there are for each decade
table(scotus$decade)

# Drop the values for 1900, let's limit the scope to 1940s-2020s
# Also, combine the 40s and 50s together into a "decade group"
# Drop the decade column
scotus <- scotus |>
  filter(decade!=1900) |>
  mutate(decade_group = case_when(
    year %in% c(1940:1959) ~ "1940/50",
    TRUE ~ paste0((year %/% 10) * 10)
  )) |>
  select(-decade)

# Add a dummy variable to indicate if the case is a civil rights case.
# The codebook tells us that civil rights' major topic code is 2
scotus <- scotus |>
  mutate(civ = case_when(
    majortopic == 2 ~ 1,
    TRUE ~ 0
  ))

# Collapse the data by decade group to calculate what percentage of 
# each decade's cases were about civil rights.
civ_pct <- scotus |>
  group_by(decade_group) |>
  summarize(
    civ_pct = mean(civ)
  ) |>
  # Get rid of the weird 2060 value which doesn't make any sense
  filter(decade_group != 2060)

# Filter down the scotus cases to only the cases coded for civil rights
scotus <- scotus |>
  filter(majortopic == 2) |>
  # Create dummy variables for the different civil rights subtopics
  # Find the codebook for subtopics at: https://www.comparativeagendas.net/pages/master-codebook
  mutate(
    general = case_when(
      subtopic == 200 ~ 1,
      TRUE ~ 0),
    minority = case_when(
      subtopic == 201 ~ 1,
      TRUE ~ 0),
    gender = case_when(
      subtopic == 202 ~ 1,
      TRUE ~ 0),
    age = case_when(
      subtopic == 204 ~ 1,
      TRUE ~ 0),
    handicap = case_when(
      subtopic == 205 ~ 1,
      TRUE ~ 0),
    voting = case_when(
      subtopic == 206 ~ 1,
      TRUE ~ 0),
    speech = case_when(
      subtopic == 207 ~ 1,
      TRUE ~ 0),
    privacy = case_when(
      subtopic == 208 ~ 1,
      TRUE ~ 0),
    antigov = case_when(
      subtopic == 209 ~ 1,
      TRUE ~ 0),
    other = case_when(
      subtopic == 299 ~ 1,
      TRUE ~ 0),
    )
    
# Collapse down the data to get percentages of subtopics for each decade
civ_sub <- scotus |>
  group_by(decade_group) |>
  summarize(
    general = mean(general),
    minority = mean(minority),
    gender = mean(gender),
    age = mean(age),
    handicap = mean(handicap),
    voting = mean(voting),
    speech = mean(speech),
    privacy = mean(privacy),
    antigov = mean(antigov),
    other = mean(other)) |>
  # Check the percentages
  mutate(total = general + minority + gender + age + handicap +
          voting + speech + privacy + antigov + other)

# 2010 looks weird. It doesn't add up to 100%

# Isolate 2010 cases
ten <- scotus |>
  filter(decade_group == 2010)
# List the subtopics
table(ten$subtopic)
# There are three cases with subtopics of 210, 1204, and 2009:
# 210 doesn't exist in the codebook; 1204 deals with court
# administration; 2009 is tax administration

# Let's just drop those cases from the overall data set and to make it cleaner
scotus_clean <- scotus |>
  filter(subtopic %in% c(200,201, 202, 204, 205, 206, 207, 208, 209, 299))

# And now do the collapse again and check the sums
civ_sub_clean <- scotus_clean |>
  group_by(decade_group) |>
  summarize(
    General = mean(general),
    Minority = mean(minority),
    Gender = mean(gender),
    Age = mean(age),
    Handicap = mean(handicap),
    Voting = mean(voting),
    Speech = mean(speech),
    Privacy = mean(privacy),
    Antigovernment = mean(antigov),
    Other = mean(other)) |>
  # Check the percentages
  mutate(total = General + Minority + Gender + Age + Handicap +
           Voting + Speech + Privacy + Antigovernment + Other)
# The total column is equal to 1 for all the decades, so that looks good.

civ_sub_clean

  