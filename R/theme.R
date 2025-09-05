#' Chartcuterie ggplot theme
# This is the title of our main theme function that will appear in help documentation


#' A ggplot2 theme with CJI's brand font (Calibri) and default color palettes.
# this describes what our theme does, which is to apply CJI branding to plots

#' @param base_size Base font size.
# Documents that users can control the overall font size

#' @param base_family Font family for all text (default: "Calibri").
# Documents that users can change the font family, but calibri is the default

#' @return A ggplot2 theme object.
# Explains what this function gives back, which is a theme that can be added to ggplot

#' @examplesIf interactive()
# The following lines show example code, but only if someone is using R interactively

#' ggplot2::ggplot(mtcars, ggplot2::aes(mpg, wt, color = factor(cyl))) +
#'   ggplot2::geom_point(size = 3) +
#'   theme_chart()
# Example: this creates a scatterplot using built-in car data and applies our custom theme

#' @export
# this makes the function available to users when they install our package
theme_chart <- function(base_size = 12, base_family = "Calibri") {
  # this defines our main theme function with default font size 12 and Calibri font

  # Base theme
  # the following lines set default colors for different types of graph elements
  ggplot2::update_geom_defaults("point", list(colour = chart_pal_primary[1])) # point will use the first color from our palette
  ggplot2::update_geom_defaults("line",  list(colour = chart_pal_primary[1])) # line will use the first color from our palette
  ggplot2::update_geom_defaults("bar",   list(fill   = chart_pal_primary[1])) # bar will use the first color from our palette

  # here, we create our custom theme by starting with ggplot2's minimal theme and then modifying it
  th <- ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      plot.title      = ggplot2::element_text(face = "bold"), # makes plot titles bold
      axis.title      = ggplot2::element_text(face = "bold"), # makes axis labels bold
      legend.title    = ggplot2::element_text(face = "bold"), # makes legend titles bold
      panel.grid.minor= ggplot2::element_blank() # remove minor grid lines
    )

  th # returns our finished theme
}

## DISCRETE COLORS -------------------------------------------------------------
#' CJI discrete fill scale
#' @param palette Color palette to use (default: chart_pal_primary).
#' @param ... Passed through to ggplot2::scale_fill_manual().
# documents that users can specify which color palette to use
#' @export
# Makes this function available to package users

scale_fill_chart <- function(palette = chart_pal_primary, ...) {
  # create a function for applying our own colors to filled shapes
  ggplot2::scale_fill_manual(values = palette, ...) # utilizes' ggplot2's manual scaling
}

#' CJI discrete color (line/point) scale
#' @param palette Color palette to use (default: chart_pal_primary).
#' @param ... Passed through to ggplot2::scale_color_manual().
# Documents the palette parameter
#' @export
# Make this function available to users

scale_color_chart <- function(palette = chart_pal_primary, ...) {
  # creates a function for applying our colors to lines, points, and outlines
  ggplot2::scale_color_manual(values = palette, ...)
}

## COLOR GRADIENT --------------------------------------------------------------
#' CJI continuous gradient fill scale
#' @param color_name Brand color name (e.g. "dark_blue").
# Documents that users specify which CJI color to use as the base

#' @param n Number of steps.
# Documents that users can control how many color steps in the gradient
#' @param ... Passed through to ggplot2::scale_fill_gradientn().

#' @export
scale_fill_chart_gradient <- function(color_name = "dark_blue", n = 10, ...) {
  # Create gradients for filled areas, defaulting to dark blue with 10 color steps
  ggplot2::scale_fill_gradientn(colors = chart_ramp_simple(color_name, n), ...)
}
  # Uses our chart_ramp_function to create the gradient colors

#' CJI continuous gradient color scale
#' @param color_name Brand color name (e.g. "dark_blue").
#' @param n Number of steps.
#' @param ... Passed through to ggplot2::scale_color_gradientn().
#' @export
scale_color_chart_gradient <- function(color_name = "dark_blue", n = 10, ...) {
  # Creates gradients for lines and points, defaulting to dark blue with 10 color steps
  ggplot2::scale_color_gradientn(colors = chart_ramp_simple(color_name, n), ...)
}
