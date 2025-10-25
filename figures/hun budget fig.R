# Author: Julia Liebell-McLean
# Date: 10/25/2025
# Purpose: This script draws a figure about the Hungarian budget
# Inputs:data frame from the Hungarian script
# Outputs: figure made with ggplot2

hunfig <- ggplot(hun_fig, aes(x = reorder(code, avg), y = avg)) +
  geom_bar(stat = "identity", fill = "forestgreen") + 
  geom_text(aes(label = round(avg, 2)), hjust = -0.1, size = 3) +
  labs(
    title = "Hungary: Average Annual Spending for Top 10 Policy Functions (2000–2005)",
    x = "Policy Function",
    y = "Average Spending (in billions of Hungarian Forint (HUF))"
  ) +
  theme_minimal() +
  coord_flip()

hunfig