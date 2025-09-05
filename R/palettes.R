## CJI Chartcuterie brand colors and palettes ----------------------------------
#' @keywords internal

# make sure we are in the right working directory
# usethis::proj_get()

# Setting base color swatches based on CJI colors
# We create our master color dictionary with all CJI brand colors
.chart_cols <- c(
  dark_blue = '#002f5b',
  crj_red = '#96243e',
  turquoise = '#167a9c',
  yellow = '#c8912b',
  light_grey = '#bbbbbb',
  black = '#1c1c1c')

## Get brand colors by name
#' Create color gradient from white to CJI brand color
#'
#' This function creates a smooth color gradient from white to any CJI brand color.
#'
#'@param color_name One of \code{dark_blue}, \code{crj_red}, \code{turquoise},
#'   \code{yellow}, \code{light_grey}, \code{black}.
# Documents which color names users can choose from

#' @param n Integer; number of colors to return.
#' @return Character vector of hex colors of length \code{n}.
# Documents that users specify how many color shades they want

#' @examples
#' chart_ramp_simple("dark_blue", 7)
# this is an example of getting 7 shades of dark_blue

#' @export

# Create a function that makes color gradients from white to CJI color
# Start off by checking if the user typed a valid color name
chart_ramp_simple <- function(color_name, n = 10) {

  # if invalid color name is specified, stop and show error message
  if (!color_name %in% names(.chart_cols)) {
    stop("`color_name` must be one of: ", paste(names(.chart_cols), collapse = ", "), call. = FALSE)
  }

  # converts n to integer and checks if its valid
  n <- as.integer(n)
  if (is.na(n) || n < 1) stop("`n` must be a positive integer.", call. = FALSE)

  # gets the hex code for the requested color from our color dictionary
  base_color <- .chart_cols[[color_name]]

  # creates a gradient from white to the chosen color with n steps
  grDevices::colorRampPalette(c("#FFFFFF", base_color))(n)
}

## MAKING DISCRETE COLORS -----------------------------------------------------
#' Primary qualitative palette (6 colors)
#' @return Character vector of 6 hex colors. # title for our main palette
#' @examples # explains this returns 6 color codes
#' chart_pal_primary # shows how to use it, just by typing the name
#' @export

# Creates our main 6-color palette by selecting specific colors from our dictionary
chart_pal_primary <- unname(.chart_cols[c(
  "dark_blue", "crj_red", "turquoise", "yellow", "light_grey", "black"
)])
# unname() removes the name, leaving just the hex color codes, it gives us a clean vector of 6 colors in the order we want

## MAKING COLOR GRADIENT -------------------------------------------------------
#' Convenience: dark blue ramp
#' @param n Integer; number of colors.
#' @return Character vector of hex colors.
#' @examples
#' chart_ramp_darkblue(7)
#' @export

# shortcut function that calls chart_ramp_simple with "dark_blue" specified
chart_ramp_darkblue <- function(n = 10) chart_ramp_simple("dark_blue", n)


#' Convenience: red ramp
#' @param n Integer; number of colors.
#' @return Character vector of hex colors.
#' @examples
#' chart_ramp_red(5)
#' @export

# shortcut function that calls chart_ramp_simple with "crj_red" specified
chart_ramp_red <- function(n = 10) chart_ramp_simple("crj_red", n)


# Continuous gradient object example (blue multistep)
#' Pre-made blue gradient (light to dark)
#' @return Character vector of hex colors (length 9).
#' @examplesIf requireNamespace("scales", quietly = TRUE)
#' scales::show_col(chart_pal_blues_gradient)
#' @export

# Creates a 9-step gradeint using specific blue shades
chart_pal_blues_gradient <- grDevices::colorRampPalette(
  c("#e6eef6", "#c4d7ea", "#9fbedc", "#799fcb", "#557fb9", "#3563a5", "#1f4c92", "#0f3a7f", "#002f5b")
)(9)
