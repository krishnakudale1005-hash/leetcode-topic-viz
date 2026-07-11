library(ggplot2)

# Minimal data
df <- data.frame(
  topic = c("Array", "Two Pointers", "String", "Hash Table", "Backtracking"),
  count = c(13, 8, 7, 5, 5)
)

# Shortest code for a basic line graph with labels & limits
ggplot(df, aes(x = topic, y = count, group = 1)) +
  geom_line(color = "blue") +
  geom_point() +
  labs(title = "Topic Count", x = "Topic", y = "Total", caption = "Source: Data") +
  annotate("text", x = "Array", y = 14, label = "Top!") +
  theme_minimal()

ggsave("output/05_line_chart.png", width = 8, height = 5, dpi = 150)
