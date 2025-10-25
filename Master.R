# Author: Julia Liebell-McLean
# Date: 10/24/2025
# Purpose: This script is the master file for the Week 8 Assignment
# Inputs:
# Outputs:

# Load necessary libraries
library(haven)
library(tidyverse)

# Figure 1

# Pull the cleaned Supreme Court data from the scotus script:
source("data/scotus.R")

# Create the graph for civil rights cases by subtopic over the decades
source("figures/scotus fig.R")

# Save the figure
ggsave("figures/scotus.png",
       scotusfig,
       width = 7, height = 10, dpi = 300)

# Figure 2

# Clean the data about the United Kingdom budget
source("data/uk budget.R")

# Create a graph to show the top ten spending functions
source("figures/uk budget fig.R")

# Save the figure
ggsave("figures/ukbudget.png")

# Figure 3

# Clean the Hungarian budget data to create aggregated data for policy function
# between 2000 and 2005
source("data/hun budget.R")

# Draw a graph of the spending
source("figures/hun budget fig.R")

# Save the figure
ggsave("figures/hunbudget.png")