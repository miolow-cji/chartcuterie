# charcuterie
This is CJI's internal package for consistent, branded plots in ggplot2. 
It provides palettes, color scales, and a theme using our official colors.

## Installation
```r

## RUN THIS CHUNK TO INSTALL ##
# install.packages("devtools")
devtools::install_github(miolow-cji/chartcuterie')

# Quick start
library(chartcuterie)
library(ggplot2)
###############################

## THIS IS THE TESTING EXAMPLES ##
# example data and plots
df <- data.frame(x = c("A", "B", "C"), y = c(3, 7, 5))

# brand chart (discrete colors + our theme)
ggplot(df, aes(x, y, fill = x)) +
geom_col() + 
scale_fill_chart() +
theme_chart()

# continuous gradient
ggplot(mtcars, aes(mpg, wt, color = hp)) +
geom_point(size = 3) + 
scale_color_chart_gradient("dark_blue", n = 7) + theme_chart()
###################################

## COLORS and PALETTES
chart_pal_primary
# "#002f5b" - dark_blue
# "#96243e" - crj_red
# "#167a9c" - turquoise
# "#c8912b" - yellow
# "#bbbbbb" - light_grey
# "#1c1c1c" - black

# gradient from white to dark blue
chart_ramp_simple("dark_blue", 5)

# the gradient shortcut for red
chart_ramp_red(7) 

# 9 step blue gradient
chart_pal_blues_gradient

theme_chart(base_family = "sans")

