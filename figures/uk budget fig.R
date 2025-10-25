# Author: Julia Liebell-McLean
# Date: 10/24/2025
# Purpose: This script draws a figure about the UK budget
# Inputs:data frame from the uk script
# Outputs: figure made with ggplot2

ukfig <- ggplot(uk_fig, aes(x = reorder(code, avg), y = avg)) +
  geom_bar(stat = "identity", fill = "steelblue") + 
  geom_text(aes(label = round(avg, 2)), hjust = -0.1, size = 3) +
  labs(
    title = "UK: Average Annual Spending for Top 10 Policy Functions (2000–2005)",
    x = "Policy Function",
    y = "Average Spending (in billions of constant 2003 pounds)"
  ) +
  theme_minimal() +
  coord_flip()

ukfig