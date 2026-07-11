library(ggplot2)

data <- data.frame(
  topic = c("Array", "Two Pointers", "String", "Hash Table", "Backtracking"),
  count = c(13, 8, 7, 5, 5)
)

# Plot 1: Horizontal Bar Chart
ggplot(data, aes(x = count, y = reorder(topic, count))) +
  geom_bar(stat = "identity", fill = "#3182bd", width = 0.6) +
  labs(
    title = "Top 5 LeetCode Topics in Dataset",
    x = "Number of Occurrences",
    y = "Topic Name",
    caption = "Source: User Dataset Snippet"
  ) +
  lims(x = c(0, 15)) +
  scale_x_continuous(breaks = seq(0, 15, by = 3)) +
  annotate("text", x = 11, y = "Array", label = "Most Frequent!", color = "darkblue") +
  theme_minimal()

ggsave("output/01_bar_chart.png", width = 8, height = 5, dpi = 150)
