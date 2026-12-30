skip_if_not_installed("ggplot2")
skip_if_not_installed("usmapdata")

# Drawing a chart in a test would otherwise leave a file named Rplots.pdf behind
grDevices::pdf(NULL)

make_areas <- function(names, column = "county_of_residence", value = seq_along(names) * 100) {
  data <- data.frame(
    source_file = "a.xlsx", measure = "Number of Patients", area = names,
    period_start = as.Date("2024-01-01"), period_end = as.Date("2024-12-31"),
    value = value, value_raw = as.character(value), masked = FALSE, row_type = "category"
  )
  names(data)[3] <- column
  data
}
map_layer <- function(chart, i) ggplot2::layer_data(chart, i)

test_that("a map gives each county its own value", {
  chart <- plot_slicer(make_areas(c("FULTON, GA", "DE KALB, GA")), type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(nrow(map_layer(chart, 1)), 159L)
  drawn <- chart$layers[[2]]$data
  expect_identical(drawn$value[drawn$fips == "13121"], 100)
  areas <- usmapdata::us_map("counties", include = "GA")
  expect_equal(drawn$geom[drawn$fips == "13089"], areas$geom[areas$fips == "13089"], ignore_attr = TRUE)
  expect_match(chart$labels$caption, "157 not in the export", fixed = TRUE)
})

test_that("a map colors masked areas gray and leaves blank areas white", {
  data <- make_areas(c("FULTON, GA", "DE KALB, GA", "COBB, GA"), value = c(50, NA, NA))
  data$masked[2] <- TRUE
  chart <- plot_slicer(data, type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(map_layer(chart, 2)$fill, map_masked_color)
  expect_identical(chart$layers[[3]]$data$county_of_residence, "FULTON, GA")
  expect_match(chart$labels$caption, "Cells shown: 3. Masked (10 or fewer): 1. Blank: 1.", fixed = TRUE)
  expect_silent(ggplot2::ggplotGrob(plot_slicer(data[data$masked, ], type = "map")))
})

test_that("a map shows states, and lists names that are not on it", {
  data <- make_areas(c("Georgia", "Alabama", "Ontario"), "state_of_residence")
  expect_warning(chart <- plot_slicer(data, type = "map"), "1 name is not on the map.*Ontario")
  expect_identical(nrow(map_layer(chart, 1)), 51L)
  expect_match(chart$labels$caption, "Cells shown: 2.", fixed = TRUE)
  expect_match(chart$labels$caption, "Names not on the map: 1.", fixed = TRUE)
})

test_that("each period and group gets its own map", {
  years <- make_areas(c("FULTON, GA", "DE KALB, GA"))
  before <- years
  before$period_start <- as.Date("2023-01-01")
  before$period_end <- as.Date("2023-12-31")
  chart <- plot_slicer(rbind(years, before), type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(levels(chart$layers[[2]]$data$group), c("2023", "2024"))
  only_one_year <- plot_slicer(rbind(years, before[1, ]), type = "map")
  expect_match(only_one_year$labels$caption, "315 not in the export", fixed = TRUE)

  chart <- plot_slicer(read_test("two_slices"), type = "map")
  expect_identical(levels(chart$layers[[2]]$data$group), c("Female", "Male"))
})

test_that("a map needs counties or states", {
  data <- make_areas(c("0 to 4", "5 to 9"), "age_group")
  expect_error(plot_slicer(data, type = "map"), "needs a slice of counties.*age_group")
})

test_that("a map of only old Connecticut counties works", {
  chart <- plot_slicer(make_areas(c("HARTFORD, CT", "NEW HAVEN, CT")), type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(nrow(map_layer(chart, 1)), 8L)
})

test_that("codes that look like states are not mapped", {
  codes <- make_areas(c("MD", "NP", "PA"), "provider_type")
  expect_error(plot_slicer(codes, type = "map"), "states with full names")

  areas <- make_areas(rep(c("FULTON, GA", "COBB, GA"), each = 3))
  both <- cbind(areas[1:2], provider_type = codes$provider_type, areas[3:9])
  chart <- plot_slicer(both, type = "map")
  expect_identical(levels(chart$layers[[2]]$data$group), c("MD", "NP", "PA"))
  expect_identical(unique(chart$layers[[2]]$data$fips), c("13121", "13067"))
})

test_that("a period with only blank cells or unknown names still gets a map", {
  years <- rbind(make_areas("FULTON, GA", value = NA_real_), make_areas("FULTON, GA", value = 50))
  years$period_start[1] <- as.Date("2023-01-01")
  years$period_end[1] <- as.Date("2023-12-31")
  n_maps <- function(chart) nrow(ggplot2::ggplot_build(chart)$layout$layout)
  chart <- plot_slicer(years, type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(n_maps(chart), 2L)
  expect_identical(nrow(map_layer(chart, 1)), 318L)

  unknown <- years
  unknown$county_of_residence[1] <- "FULTN, GA"
  expect_warning(chart <- plot_slicer(unknown, type = "map"), "FULTN, GA")
  expect_identical(n_maps(chart), 2L)

  years$value <- NA_real_
  expect_identical(n_maps(plot_slicer(years, type = "map")), 2L)
})

test_that("a map draws negative values, and says when a county was chosen over a city", {
  data <- make_areas(c("RICHMOND, VA", "NORFOLK, VA"), value = c(-5, 5))
  expect_message(chart <- plot_slicer(data, type = "map"), "RICHMOND, VA")
  expect_false("grey50" %in% map_layer(chart, 2)$fill)
  expect_match(chart$labels$caption, "Matched to the county, not the city: RICHMOND, VA.", fixed = TRUE)
})

test_that("a county map outlines each state, and a state map does not", {
  chart <- plot_slicer(make_areas(c("FULTON, GA", "MOBILE, AL")), type = "map")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_setequal(chart$layers[[3]]$data$abbr, c("AL", "GA"))
  expect_true(all(is.na(map_layer(chart, 3)$fill)))
  expect_length(plot_slicer(make_areas("Georgia", "state"), type = "map")$layers, 2)
})

test_that("a map uses the chosen colors and breaks, and keeps masked areas gray", {
  data <- make_areas(c("FULTON, GA", "COBB, GA", "DE KALB, GA"), value = c(50, 500, NA))
  data$masked[3] <- TRUE
  chart <- plot_slicer(data, type = "map", colors = c("yellow", "darkred"), breaks = 100)
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(map_layer(chart, 2)$fill, map_masked_color)
  expect_identical(toupper(map_layer(chart, 3)$fill), c("#FFFF00", "#8B0000"))
  expect_identical(as.character(chart$layers[[3]]$data$shade), c("Under 100", "100 or more"))
  expect_identical(chart$theme$legend.box, "vertical")
})

test_that("a map can show a rate, and says what gray and white mean", {
  data <- make_areas(c("FULTON, GA", "DE KALB, GA", "COBB, GA"), value = c(50, NA, 70))
  data$masked[2] <- TRUE
  data$rate <- c(-1.5, 9, NA)
  expect_warning(chart <- plot_slicer(data, type = "map", show = "rate"), "1 cell with a masked count")
  expect_silent(ggplot2::ggplotGrob(chart))
  expect_identical(chart$layers[[3]]$data$value, -1.5)
  expect_identical(map_layer(chart, 2)$fill, map_masked_color)
  scales <- ggplot2::ggplot_build(chart)$plot$scales
  expect_identical(scales$get_scales("alpha")$get_limits(), "Masked")
  expect_match(chart$labels$caption, "Masked: 1. No number: 1.", fixed = TRUE)
  expect_match(chart$labels$caption, "White areas have no number or are not in the export (156", fixed = TRUE)
  expect_identical(chart$labels$title, "Number of Patients: rate")
})

grDevices::dev.off()
