# Slow Boring Chart Theme and Utilities
# Source this file to apply consistent Slow Boring styling to all charts

library(ggplot2)
library(magick)

# Slow Boring brand colors
slowboring_colors <- list(
  teal = "#04B2A5",           # Primary brand color
  gray_dark = "#505050",       # Secondary color
  gray_medium = "#808080",     # Tertiary color
  background = "#f5f5f5",      # Light gray background
  text_dark = "#161718",       # Near black for text
  text_gray = "#666666"        # Medium gray for labels
)

# Function to create Slow Boring theme
theme_slowboring <- function(base_size = 11) {
  theme_minimal(base_size = base_size) +
    theme(
      # Typography matching Slow Boring's system font stack
      text = element_text(family = "sans", color = slowboring_colors$text_dark),
      plot.title = element_text(size = 16, face = "bold",
                               margin = margin(b = 8),
                               color = slowboring_colors$teal),
      plot.subtitle = element_text(size = 11, color = slowboring_colors$text_gray,
                                  margin = margin(b = 20)),

      # Axis styling
      axis.title.y = element_text(size = 10, color = slowboring_colors$text_gray,
                                 margin = margin(r = 10)),
      axis.title.x = element_text(size = 10, color = slowboring_colors$text_gray,
                                 margin = margin(t = 10)),
      axis.text = element_text(size = 10, color = slowboring_colors$text_gray),
      axis.text.x = element_text(margin = margin(t = 5)),

      # Legend styling
      legend.position = "bottom",
      legend.text = element_text(size = 11, color = slowboring_colors$text_dark),
      legend.margin = margin(t = 15),
      legend.box.spacing = unit(0.5, "cm"),

      # Grid and background
      panel.background = element_rect(fill = slowboring_colors$background, color = NA),
      plot.background = element_rect(fill = slowboring_colors$background, color = NA),
      panel.grid.major.y = element_line(color = "white", linewidth = 0.8),
      panel.grid.major.x = element_line(color = "#e0e0e0", linewidth = 0.4),
      panel.grid.minor = element_blank(),

      # Overall plot margins
      plot.margin = margin(20, 20, 15, 15)
    )
}

# Function to get color palette for multiple groups
get_slowboring_colors <- function(n = 1) {
  colors <- c(
    slowboring_colors$teal,
    slowboring_colors$gray_dark,
    slowboring_colors$gray_medium
  )
  if (n <= 3) {
    return(colors[1:n])
  } else {
    # If more than 3 colors needed, generate additional shades
    warning("More than 3 colors requested. Consider using only 3 groups for clarity.")
    return(colorRampPalette(colors)(n))
  }
}

# Function to add Slow Boring logo to a saved chart
add_slowboring_logo <- function(chart_path,
                                logo_path = "Slow_Boring_logo.png",
                                logo_size = 0.08,
                                logo_opacity = 0.75,
                                padding_x = 30,
                                padding_y = 20) {

  # Read the chart and logo
  logo <- image_read(logo_path)
  chart <- image_read(chart_path)

  # Get dimensions
  chart_info <- image_info(chart)

  # Resize logo to specified proportion of chart width
  logo_width <- round(chart_info$width * logo_size)
  logo <- image_resize(logo, geometry_size_pixels(width = logo_width))

  # Make logo semi-transparent
  logo <- image_fx(logo, expression = paste0(logo_opacity, "*a"), channel = "alpha")

  # Position logo in top right corner with padding
  logo_x <- chart_info$width - image_info(logo)$width - padding_x
  logo_y <- padding_y

  # Composite logo onto chart
  chart_with_logo <- image_composite(chart, logo,
                                     offset = paste0("+", logo_x, "+", logo_y))

  # Save the version with logo
  image_write(chart_with_logo, chart_path)

  invisible(chart_with_logo)
}

# Helper function to save chart with Slow Boring styling
save_slowboring_chart <- function(plot,
                                  filename_base,
                                  width = 10,
                                  height = 6,
                                  dpi = 300,
                                  add_logo = TRUE) {

  # Save PNG
  png_path <- paste0(filename_base, ".png")
  ggsave(png_path, plot = plot,
         width = width, height = height, dpi = dpi,
         bg = slowboring_colors$background)

  # Save PDF
  pdf_path <- paste0(filename_base, ".pdf")
  ggsave(pdf_path, plot = plot,
         width = width, height = height)

  # Add logo to PNG if requested
  if (add_logo) {
    add_slowboring_logo(png_path)
    cat(paste0("Saved ", png_path, " (with logo)\n"))
  } else {
    cat(paste0("Saved ", png_path, "\n"))
  }

  cat(paste0("Saved ", pdf_path, "\n"))
}

# Helper function for GSS x-axis (4-year intervals)
scale_x_gss <- function(data, year_col = "year") {
  min_year <- min(data[[year_col]], na.rm = TRUE)
  max_year <- max(data[[year_col]], na.rm = TRUE)
  x_breaks <- seq(floor(min_year/4)*4, ceiling(max_year/4)*4, 4)
  scale_x_continuous(breaks = x_breaks, minor_breaks = NULL)
}

cat("Slow Boring chart theme loaded successfully!\n")
cat("Available functions:\n")
cat("  - theme_slowboring(): Apply Slow Boring theme to ggplot\n")
cat("  - get_slowboring_colors(n): Get color palette\n")
cat("  - add_slowboring_logo(chart_path): Add logo to existing chart\n")
cat("  - save_slowboring_chart(plot, filename): Save chart with logo\n")
cat("  - scale_x_gss(data): GSS 4-year x-axis intervals\n")
