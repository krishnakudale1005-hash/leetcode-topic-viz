library(ggplot2)

data <- data.frame(
  topic = c("Array", "Two Pointers", "String", "Hash Table", "Backtracking"),
  count = c(13, 8, 7, 5, 5)
)

# Plot 3: Cleveland Dot Plot
ggplot(data, aes(x = count, y = reorder(topic, count))) +
  geom_segment(aes(x = 0, xend = count, y = topic, yend = topic), color = "lightgrey") +
  geom_point(color = "#e65500", size = 4) +
  labs(
    title = "Clean Topic Counts",
    x = "Count",
    y = "Topic",
    caption = "Source: User Dataset Snippet"
  ) +
  lims(x = c(0, 15)) +
  theme_minimal()

ggsave("output/03_dot_plot.png", width = 8, height = 5, dpi = 150)
