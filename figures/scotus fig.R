# Author: Julia Liebell-McLean
# Date: 10/24/2025
# Purpose: This draws the graph for the Supreme Court data
# Inputs: scotus.R file
# Outputs: ggplot2 figure

# Take the cleaned Supreme Court data and add the percentage of civil rights
# cases overall to each decade
scotus_long_labeled <- civ_sub_clean |>
  left_join(civ_pct, by = "decade_group") |>
  mutate(
    decade_label = paste0(decade_group, "\n(", round(civ_pct * 100, 1), "%)")
  )

# Unstack the previous data frame
scotus_long <- scotus_long_labeled |>
  pivot_longer(
    cols = c(General, Minority, Gender, Age, Handicap, Voting,
             Speech, Privacy, Antigovernment, Other),
    names_to = "subtopic",
    values_to = "percent") |>
  select(-total)
 
# Draw a stacked bar chart using the percentage data for civil rights subtopics
scotusfig <- ggplot(scotus_long, aes(x = decade_label, y = percent, fill = subtopic)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Distribution of Civil Rights Subtopics by Decade",
    x = "Decade",
    y = "Percentage",
    fill = "Subtopic Code",
    caption = "Percentages on x-axis indicate how many of the total cases were about civil rights in each decade.
              \nSource: Bird, Christine et al., Policy Agendas Project: Supreme Court Cases"
  ) +
  scale_fill_brewer(palette = "Paired") +
  theme_minimal()

scotusfig


