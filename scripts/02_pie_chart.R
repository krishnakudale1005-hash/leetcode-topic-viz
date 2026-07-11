library(ggplot2)

data <- data.frame(
  topic = c("Array", "Two Pointers", "String", "Hash Table", "Backtracking"),
  count = c(13, 8, 7, 5, 5)
)

# Plot 2: Pie Chart
ggplot(data, aes(x = "", y = count, fill = topic)) +
  geom_bar(stat = "identity", width = 1, color = "white") +
  coord_polar("y", start = 0) +
  labs(
    title = "Topic Share Proportions",
    fill = "Topics",
    caption = "Source: User Dataset Snippet"
  ) +
  annotate("text", x = 1, y = 15, label = "Array dominates\nthe selection", size = 3) +
  theme_void()

ggsave("output/02_pie_chart.png", width = 8, height = 5, dpi = 150)
