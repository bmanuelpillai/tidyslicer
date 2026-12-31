skip_if_not_installed("ggplot2")

# Drawing a chart in a test would otherwise leave a file named Rplots.pdf behind
grDevices::pdf(NULL)

note_of <- function(chart) chart$labels$caption
layer <- function(chart, i) suppressWarnings(ggplot2::layer_data(chart, i))
expect_draws <- function(chart) expect_silent(ggplot2::ggplotGrob(chart))

make_counts <- function(counties, years = 2024, value = seq_along(counties) * 100) {
  cells <- expand.grid(county_of_residence = counties, year = years, stringsAsFactors = FALSE)
  data.frame(
    source_file = "a.xlsx", measure = "Number of Patients", cells[1],
    period_start = as.Date(paste0(cells$year, "-01-01")),
    period_end = as.Date(paste0(cells$year, "-12-31")),
    value = value, value_raw = as.character(value), masked = FALSE, row_type = "category"
  )
}

test_that("one period gives bars with the right values", {
  chart <- plot_slicer(read_test("one_slice"))
  expect_draws(chart)
  bars <- layer(chart, 1)
  expect_identical(sort(bars$x), c(45, 120))
  expect_match(note_of(chart), "Left out: \"Total\".", fixed = TRUE)
})

test_that("bars name masked and blank cells and real zeros", {
  data <- make_counts(c("A", "B", "C", "D"), value = c(50, NA, NA, 0))
  data$masked[2] <- TRUE
  chart <- plot_slicer(data)
  expect_draws(chart)
  expect_identical(chart$data$label, c("", "10 or fewer", "blank", "0"))
  expect_match(note_of(chart), "Cells shown: 4. Masked (10 or fewer): 1. Blank: 1.", fixed = TRUE)
})

test_that("several periods give lines that do not cross masked cells", {
  data <- make_counts("A", 2018:2022, c(50, 60, NA, 70, 80))
  data$masked[3] <- TRUE
  chart <- plot_slicer(data)
  expect_draws(chart)
  lines <- layer(chart, 1)
  expect_identical(lines$y, c(50, 60, 70, 80))
  expect_length(unique(lines$group), 2)
  expect_identical(layer(chart, 3)$y, -Inf)
})

test_that("lines do not cross blank cells or absent periods", {
  blank <- make_counts("A", 2018:2020, c(50, NA, 70))
  absent <- blank[-2, ]
  for (data in list(blank, absent)) {
    chart <- plot_slicer(data)
    expect_draws(chart)
    expect_identical(nrow(layer(chart, 1)), 0L)
    expect_identical(layer(chart, 2)$y, c(50, 70))
  }
})

test_that("lines join quarters only when they are next to each other", {
  chart <- plot_slicer(read_test("quarter_turned"))
  expect_draws(chart)
  expect_identical(layer(chart, 1)$y, c(90, 91, 80, 81))
  expect_identical(nrow(layer(chart, 2)), 6L)
})

test_that("a chart with only masked cells has no numbers on its scale", {
  data <- make_counts(c("A", "B"), 2018:2019, NA_real_)
  data$masked <- TRUE
  chart <- plot_slicer(data)
  expect_draws(chart)
  expect_null(chart$scales$get_scales("y")$breaks)
  expect_draws(plot_slicer(data[data$period_start == as.Date("2018-01-01"), ]))
})

test_that("two slices use panels, colors or pairs", {
  bars <- plot_slicer(read_test("two_slices"))
  expect_draws(bars)
  expect_length(unique(layer(bars, 1)$PANEL), 2)

  data <- make_counts(c("A", "B", "C", "D", "E"), 2018:2019)
  add_groups <- function(groups) {
    with_group <- lapply(groups, function(group) {
      cbind(data[1:3], age_group = group, data[4:9])
    })
    do.call(rbind, with_group)
  }
  colors <- plot_slicer(add_groups(c("x", "y")))
  expect_draws(colors)
  expect_length(unique(layer(colors, 1)$colour), 2)
  expect_length(unique(layer(colors, 1)$PANEL), 5)

  pairs <- plot_slicer(add_groups(c("w", "x", "y", "z")))
  expect_draws(pairs)
  expect_length(unique(layer(pairs, 1)$colour), 1)
  expect_length(unique(layer(pairs, 1)$PANEL), 20)

  grid <- plot_slicer(add_groups(c("x", "y")), type = "heatmap")
  expect_draws(grid)
  expect_identical(nlevels(grid$data$category), 10L)
  expect_identical(levels(grid$data$group), c("2018", "2019"))
})

test_that("bars and heatmaps of several periods keep each value with its period", {
  data <- make_counts(c("A", "B"), c(2019, 2018), c(30, 40, 10, 20))
  for (type in c("bar", "heatmap")) {
    chart <- plot_slicer(data, type = type)
    expect_draws(chart)
    expect_identical(levels(chart$data$group), c("2018", "2019"))
    expect_identical(chart$data$value[chart$data$group == "2018"], c(10, 20))
  }
  expect_length(unique(layer(plot_slicer(data, type = "bar"), 1)$PANEL), 2)
})

test_that("a heatmap colors only cells that have a value", {
  data <- make_counts(c("A", "B"), 2018:2019, c(50, NA, NA, 0))
  data$masked[2] <- TRUE
  chart <- plot_slicer(data, type = "heatmap")
  expect_draws(chart)
  expect_identical(nrow(layer(chart, 1)), 2L)
  expect_identical(unique(layer(chart, 2)$fill), masked_color)
  expect_identical(nrow(layer(chart, 3)), 1L)
  expect_draws(plot_slicer(data[data$masked, ], type = "heatmap"))
  expect_draws(plot_slicer(read_test("blank_percent"), type = "heatmap"))
  expect_draws(plot_slicer(read_test("two_slices"), type = "heatmap"))
})

test_that("the type of chart is checked", {
  data <- make_counts("A")
  for (bad in list("pie", NA, 1, c("bar", "line"))) {
    expect_error(plot_slicer(data, type = bad), "must be one of these")
  }
  expect_error(plot_slicer(data, type = "line"), "only one period")
})

test_that("only the largest categories are shown, and the note says so", {
  chart <- plot_slicer(make_counts(paste("County", 1:159)))
  expect_draws(chart)
  expect_identical(sort(chart$data$value), 140:159 * 100)
  expect_match(note_of(chart), "County of residence: 20 of 159 shown, with the largest values.", fixed = TRUE)
  expect_identical(nrow(plot_slicer(make_counts(c("A", "B", "C")), max_categories = 2)$data), 2L)
  for (bad in list(0, 1.5, NA, "a", c(1, 2))) {
    expect_error(plot_slicer(make_counts("A"), max_categories = bad), "whole number")
  }
})

test_that("extra columns are not mistaken for slices", {
  chart <- plot_slicer(split_county(read_test("one_slice")))
  expect_identical(levels(chart$data$category), c("MAPLE, GA", "CEDAR, AL"))
})

test_that("periods are named by year, quarter or dates", {
  start <- as.Date(c("2018-01-01", "2018-04-01", "2018-01-01"))
  end <- as.Date(c("2018-12-31", "2018-06-30", "2020-12-31"))
  expect_identical(describe_period(start, end), c("2018", "2018 Q2", "2018-01-01 to 2020-12-31"))
})

test_that("long dates under a line chart are split over two lines", {
  expect_identical(
    split_label(c("2018", "2018 Q2", "2018-08-01 to 2019-07-31")),
    c("2018", "2018\nQ2", "2018-08-01\nto\n2019-07-31")
  )
  expect_identical(leave_room("2018\nQ2"), 2)
  expect_identical(leave_room("2018-08-01\nto\n2019-07-31"), 4)
})

test_that("tables that would give a wrong chart stop", {
  data <- make_counts(c("A", "B"), 2018:2019)
  expect_error(plot_slicer(rbind(data, data)), "4 rows repeat")

  two_measures <- data
  two_measures$measure[1] <- "Vaccinated (%)"
  expect_error(plot_slicer(two_measures), "2 measures")

  overlap <- data
  overlap$period_end[1:2] <- as.Date("2019-06-30")
  expect_error(plot_slicer(overlap), "2018-01-01 to 2019-06-30 and 2019")

  expect_error(plot_slicer(data[0, ]), "nothing to draw")
  expect_error(plot_slicer(data[names(data) != "masked"]), "no column named masked")
  expect_error(plot_slicer(data[rev(names(data))]), "this table has 0")
})

test_that("a missing ggplot2 gives the steps to install it", {
  local_mocked_bindings(requireNamespace = function(...) FALSE, .package = "base")
  expect_error(check_package("ggplot2", "Charts need"), "install.packages(\"ggplot2\")", fixed = TRUE)
})

test_that("negative values are drawn, and small decimals fill the scale", {
  data <- make_counts(c("A", "B"), value = c(-15, 20))
  expect_setequal(layer(plot_slicer(data, type = "bar"), 1)$x, c(-15, 20))
  expect_false("grey50" %in% layer(plot_slicer(data, type = "heatmap"), 1)$fill)
  over_time <- plot_slicer(make_counts("A", 2018:2019, c(-15, 20)))
  expect_identical(layer(over_time, 2)$y, c(-15, 20))
  expect_identical(start_at_zero(c(0.1, 0.4)), c(0, 0.4))
  expect_identical(start_at_zero(c(0, 0)), c(0, 1))
})

test_that("masked marks are not hidden in the first or last period", {
  cells <- rbind(make_counts(c("A", "B"), 2018:2020), make_counts(c("A", "B"), 2018:2020))
  data <- cbind(cells[1:3], sex = rep(c("Female", "Male"), each = 6), cells[4:9])
  data$masked <- data$period_start != as.Date("2019-01-01")
  data$value[data$masked] <- NA
  marks <- layer(plot_slicer(data), 3)
  expect_identical(nrow(marks), 8L)
  expect_false(anyNA(marks$x))
})

test_that("a line chart keeps every period when small categories are left out", {
  data <- rbind(make_counts(c("A", "B"), 2020, c(500, 600)), make_counts("C", 2019:2020, 1:2))
  chart <- plot_slicer(data, max_categories = 2)
  expect_draws(chart)
  years <- ggplot2::ggplot_build(chart)$layout$panel_params[[1]]$x$get_labels()
  expect_identical(years, c("2019", "2020"))
})

test_that("bar charts and heatmaps also keep every period", {
  data <- rbind(make_counts(c("A", "B"), 2020, c(500, 600)), make_counts("C", 2019, 1))
  heatmap <- plot_slicer(data, type = "heatmap", max_categories = 2)
  expect_draws(heatmap)
  expect_identical(ggplot2::ggplot_build(heatmap)$layout$panel_params[[1]]$x$get_labels(), c("2019", "2020"))
  bars <- plot_slicer(data, type = "bar", max_categories = 2)
  expect_draws(bars)
  expect_identical(as.character(ggplot2::ggplot_build(bars)$layout$layout$group), c("2019", "2020"))
  expect_null(heatmap$labels$subtitle)
})

test_that("a file name in place of a table gets a clear message", {
  expect_error(plot_slicer("my_exports"), "not the name of a file or folder")
  expect_error(split_county("my_exports"), "not the name of a file or folder")
  expect_error(split_county(data.frame(state = "Georgia")), "name the column to use")
})

test_that("colors change every type of chart", {
  one_year <- make_counts(c("A", "B"), value = c(10, 20))
  expect_identical(unique(layer(plot_slicer(one_year, colors = "darkred"), 1)$fill), "darkred")
  tiles <- layer(plot_slicer(one_year, type = "heatmap", colors = c("#ffffff", "#b30000")), 1)
  expect_identical(toupper(tiles$fill[tiles$y == 1]), "#B30000")
  two_years <- make_counts("A", 2018:2019)
  expect_identical(unique(layer(plot_slicer(two_years, colors = "darkred"), 2)$colour), "darkred")
})

test_that("breaks put a value that equals a break in the higher group", {
  data <- make_counts(c("A", "B", "C", "D"), value = c(79.9, 80, 94, 95))
  data$value_raw <- paste0(data$value_raw, "%")
  chart <- plot_slicer(data, type = "heatmap", breaks = c(95, 80), colors = c("red", "green", "blue"))
  expect_draws(chart)
  names <- c("Under 80%", "80% to under 95%", "95% or more")
  expect_identical(as.character(chart$data$shade), names[c(1, 2, 2, 3)])
  tiles <- layer(chart, 1)
  expect_identical(toupper(tiles$fill[order(-tiles$y)]), c("#FF0000", "#00FF00", "#00FF00", "#0000FF"))
  expect_identical(levels(shade_values(data, 1000)), c("Under 1,000%", "1,000% or more"))
})

test_that("masked cells never get a color group", {
  data <- make_counts(c("A", "B", "C"), value = c(50, NA, 500))
  data$masked[2] <- TRUE
  chart <- plot_slicer(data, type = "heatmap", breaks = 100)
  expect_draws(chart)
  expect_identical(nrow(layer(chart, 1)), 2L)
  expect_identical(layer(chart, 2)$fill, masked_color)
})

test_that("colors and breaks that cannot be used stop with advice", {
  data <- make_counts(c("A", "B"))
  expect_error(plot_slicer(data, colors = "bleu"), "R does not know: bleu")
  expect_error(plot_slicer(data, colors = 1), "must be color names")
  expect_error(plot_slicer(data, colors = character()), "must be color names")
  expect_error(plot_slicer(data, type = "heatmap", colors = "red"), "heatmap needs at least 2 colors")
  expect_error(plot_slicer(data, breaks = 100), "only with maps and heatmaps")
  for (breaks in list("80%", NA_real_, numeric(), c(80, 80))) {
    expect_error(plot_slicer(data, type = "heatmap", breaks = breaks), "different numbers")
  }
})

with_rates <- function(value, rate, masked = FALSE, years = 2024) {
  counties <- LETTERS[seq_len(length(value) / length(years))]
  data <- make_counts(counties, years, value = value)
  data$masked <- masked
  data$rate <- rate
  data
}

test_that("show draws another column in every type of chart", {
  data <- with_rates(c(100, 200, 300, 400), c(1.5, 2.5, 3.5, 4.5), years = 2023:2024)
  line <- plot_slicer(data, show = "rate")
  expect_setequal(layer(line, 2)$y, data$rate)
  bar <- plot_slicer(data, type = "bar", show = "rate")
  expect_setequal(layer(bar, 1)$x, data$rate)
  heatmap <- plot_slicer(data, type = "heatmap", show = "rate", breaks = 3)
  expect_setequal(heatmap$layers[[1]]$data$value, data$rate)
  expect_setequal(levels(heatmap$layers[[1]]$data$shade), c("Under 3", "3 or more"))
  for (chart in list(line, bar, heatmap)) {
    expect_draws(chart)
    expect_identical(chart$labels$title, "Number of Patients: rate")
  }
})

test_that("leaving out show, or naming value, gives the same chart", {
  data <- with_rates(c(100, NA, NA), 1:3, masked = c(FALSE, TRUE, FALSE))
  for (type in c("bar", "heatmap")) {
    without <- plot_slicer(data, type = type)
    named <- plot_slicer(data, type = type, show = "value")
    expect_identical(named$labels, without$labels)
    expect_equal(layer(named, 1), layer(without, 1))
    expect_match(note_of(named), "Masked (10 or fewer): 1. Blank: 1.", fixed = TRUE)
  }
})

test_that("cells without a rate are named for what they are", {
  data <- with_rates(
    c(100, NA, NA, 50, 60), c(5, NA, NA, NA, Inf), masked = c(FALSE, TRUE, FALSE, FALSE, NA)
  )
  chart <- expect_silent(plot_slicer(data, show = "rate"))
  expect_draws(chart)
  expect_identical(layer(chart, 2)$label, c("", "masked", rep("no number", 3)))
  expect_match(note_of(chart), "Cells shown: 5. Masked: 1. No number: 3.", fixed = TRUE)
  expect_no_match(note_of(chart), "10 or fewer|Blank")

  heatmap <- plot_slicer(data, type = "heatmap", show = "rate")
  scales <- ggplot2::ggplot_build(heatmap)$plot$scales
  expect_identical(scales$get_scales("shape")$get_limits(), "Masked")
})

test_that("a masked cell never gets a number, and a warning says so", {
  data <- with_rates(c(100, NA, NA), c(5, 0, 9), masked = c(FALSE, TRUE, TRUE))
  expect_warning(chart <- plot_slicer(data, show = "rate"), "rate has a number for 2 cells with a masked count")
  expect_identical(layer(chart, 2)$label, c("", "masked", "masked"))
  expect_identical(which(!is.na(chart$data$value)), 1L)
  # Only the error, because no chart was made
  expect_no_warning(expect_error(plot_slicer(data, type = "line", show = "rate"), "only one period"))
})

test_that("show drops the percent sign of the export and starts at zero", {
  data <- with_rates(c(80, 90, 85, 95), c(80, 90, 85, 95), years = 2023:2024)
  data$value_raw <- paste0(data$value, "%")
  lowest <- function(chart) ggplot2::ggplot_build(chart)$layout$panel_scales_y[[1]]$get_limits()[1]
  expect_identical(lowest(plot_slicer(data)), 80)
  expect_identical(lowest(plot_slicer(data, show = "rate")), 0)
  labels <- plot_slicer(data, type = "heatmap", show = "rate", breaks = 85)$layers[[1]]$data$shade
  expect_identical(levels(labels), c("Under 85", "85 or more"))
})

test_that("labels are not cut off when every bar goes left", {
  data <- with_rates(c(100, 200, NA), c(-500, -200, NA), masked = c(FALSE, FALSE, TRUE))
  expect_identical(unique(layer(plot_slicer(data, show = "rate"), 2)$hjust), 1.1)
  data$rate <- c(-200, 500, NA)
  expect_identical(unique(layer(plot_slicer(data, show = "rate"), 2)$hjust), -0.1)
})

test_that("show stops with advice, and other messages stay the same", {
  data <- with_rates(c(100, 200), c(1, 2))
  for (bad in list(1, NA_character_, c("rate", "value"), character())) {
    expect_error(plot_slicer(data, show = bad), "`show` must be the name of one column")
  }
  expect_error(plot_slicer(data, show = "rates"), "no column named rates")
  for (column in c("county_of_residence", "period_start", "masked")) {
    expect_error(plot_slicer(data, show = column), "does not hold numbers")
  }
  expect_error(plot_slicer("counts.xlsx", show = "rate"), "needs a table from read_slicer")
  expect_error(plot_slicer(data[0, ], show = "rate"), "nothing to draw")
  other <- rbind(data, transform(data, measure = "Encounters"))
  expect_error(plot_slicer(other, show = "rate"), 'measure == "Number of Patients"', fixed = TRUE)
})

test_that("a table from add_rate can be drawn", {
  cases <- read_test("masked")
  everyone <- cases
  everyone$value <- 100000
  everyone$value_raw <- "100000"
  everyone$masked <- FALSE
  rates <- suppressMessages(add_rate(cases, everyone))
  expect_draws(expect_silent(plot_slicer(rates, show = "rate")))
  expect_warning(plot_slicer(rates, show = "rate_max"), "rate_max has a number")
})

test_that("show works for one group of a table with two slices", {
  cells <- read_test("two_slices")
  cells$rate <- seq_len(nrow(cells)) / 10
  both <- rbind(add_group(cells, "women"), add_group(cells, "men"))
  expect_error(plot_slicer(both, show = "rate"), "To fix it, keep one group")
  chart <- plot_slicer(both[both$group == "men", ], show = "rate")
  expect_draws(chart)
  drawn <- cells$rate[cells$row_type == "category" & !cells$masked]
  expect_setequal(chart$data$value[!is.na(chart$data$value)], drawn)
})

grDevices::dev.off()
