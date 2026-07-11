library(ggplot2)

data <- data.frame(
  topic = c("Array", "Two Pointers", "String", "Hash Table", "Backtracking"),
  count = c(13, 8, 7, 5, 5)
)

# Plot 4: Lollipop Chart (Vertical)
ggplot(data, aes(x = topic, y = count)) +
  geom_segment(aes(x = topic, xend = topic, y = 0, yend = count), color = "grey70", linewidth = 1) +
  geom_point(color = "#2ca02c", size = 5) +
  labs(
    title = "Lollipop View of Topic Frequencies",
    x = "Topic Name",
    y = "Frequency",
    caption = "Source: User Dataset Snippet"
  ) +
  lims(y = c(0, 15)) +
  annotate("text", x = "Two Pointers", y = 10, label = "Runner Up", color = "darkgreen") +
  theme_minimal()

ggsave("output/04_lollipop_chart.png", width = 8, height = 5, dpi = 150)
