---
name: chart
description: Create charts with Slow Boring aesthetic - clean, minimal design with teal accent color and logo watermark. Use for data visualizations.
---

# Slow Boring Chart Generator

Create publication-ready charts with consistent Slow Boring styling.

## Setup

Before creating the chart, copy the theme files to the working directory:

```bash
cp ~/.claude/skills/chart/slowboring_chart_theme.R .
cp ~/.claude/skills/chart/Slow_Boring_logo.png .
```

## R Script Structure

```r
library(dplyr)
library(ggplot2)
source("slowboring_chart_theme.R")

# Create your data frame
data <- data.frame(
  x = ...,
  y = ...
)

# Build the plot
p <- ggplot(data, aes(x = x, y = y)) +
  geom_line(color = slowboring_colors$teal, linewidth = 1.5) +
  # For area charts, add:
  # geom_area(fill = slowboring_colors$teal, alpha = 0.3) +
  labs(
    title = "Chart Title",
    subtitle = "Subtitle | Data source",
    x = NULL,
    y = "Y-axis label"
  ) +
  theme_slowboring() +
  scale_x_continuous(breaks = seq(...), minor_breaks = NULL) +
  scale_y_continuous(breaks = seq(...), limits = c(...))

# Save with logo watermark
save_slowboring_chart(p, "chart_name", width = 10, height = 6)
```

## Brand Colors

- **Primary (teal)**: `slowboring_colors$teal` (#04B2A5)
- **Secondary (dark gray)**: `slowboring_colors$gray_dark` (#505050)
- **Tertiary (medium gray)**: `slowboring_colors$gray_medium` (#808080)
- **Background**: `slowboring_colors$background` (#f5f5f5)
- **Text**: `slowboring_colors$text_dark` (#161718)

## Multi-series Charts

```r
scale_color_manual(values = c(
  "Series 1" = slowboring_colors$teal,
  "Series 2" = slowboring_colors$gray_dark,
  "Series 3" = slowboring_colors$gray_medium
))
```

## Annotations

```r
# Text annotation
annotate("text", x = ..., y = ..., label = "Label",
         color = slowboring_colors$text_gray, size = 3)

# Shaded region (e.g., recession, war)
annotate("rect", xmin = ..., xmax = ..., ymin = 0, ymax = Inf,
         fill = slowboring_colors$gray_dark, alpha = 0.15)

# Reference line
annotate("segment", x = ..., y = ..., xend = ..., yend = ...,
         color = slowboring_colors$gray_medium, linewidth = 0.5, linetype = "dashed")
```

## Design Principles

1. **Minimal visual elements**: Remove unnecessary gridlines and borders
2. **Clear typography**: Teal title, gray subtitle
3. **One accent color**: Use teal for the main data, grays for secondary
4. **Light background**: #f5f5f5 matches slowboring.com
5. **Logo watermark**: Automatically added at 75% opacity in top-right

## Output

`save_slowboring_chart()` creates:
- `{name}.png` - with logo watermark (for web/social)
- `{name}.pdf` - without logo (for print/editing)
