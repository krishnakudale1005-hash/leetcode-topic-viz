# Runs every visualization script in order and saves PNGs to /output
scripts <- c(
  "01_bar_chart.R",
  "02_pie_chart.R",
  "03_dot_plot.R",
  "04_lollipop_chart.R",
  "05_line_chart.R"
)

for (s in scripts) {
  cat("Running:", s, "\n")
  source(file.path("scripts", s))
}

cat("Done. Check the output/ folder for PNGs.\n")
