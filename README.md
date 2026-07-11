# LeetCode Topic Visualizations (R / ggplot2)

5 ggplot2 charts built on a small "Top 5 LeetCode Topics" dataset — extracted from a Gamma deck into standalone, runnable R scripts.

## Project structure

```
leetcode-topic-viz/
├── data/
│   └── leetcode_topics.csv     # shared dataset
├── scripts/
│   ├── 01_bar_chart.R          # horizontal bar chart
│   ├── 02_pie_chart.R          # pie chart (topic share)
│   ├── 03_dot_plot.R           # Cleveland dot plot
│   ├── 04_lollipop_chart.R     # vertical lollipop chart
│   ├── 05_line_chart.R         # simple line + point chart
│   └── run_all.R               # runs all 5 and saves PNGs
├── output/                     # generated PNGs land here (gitignored)
└── README.md
```

## Requirements

- R (>= 4.0)
- `ggplot2` package: `install.packages("ggplot2")`

## Usage

Clone the repo, open it as your working directory in R/RStudio, then:

```r
source("scripts/run_all.R")
```

Or run any single chart:

```r
source("scripts/01_bar_chart.R")
```

Each script also writes a PNG to `output/`.

## Dataset

| Topic        | Count |
|--------------|-------|
| Array        | 13    |
| Two Pointers | 8     |
| String       | 7     |
| Hash Table   | 5     |
| Backtracking | 5     |

## Notes

- The original slide labels (bar / stacked bar / line / scatter / box plot) didn't all match the underlying chart type in the code — file names here reflect what the code actually draws (bar, pie, dot plot, lollipop, line).
