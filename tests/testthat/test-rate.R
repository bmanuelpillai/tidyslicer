# A made-up table. A value of NA is masked unless `blank` says otherwise.
make_counts <- function(value, county = LETTERS[seq_along(value)], year = 2020, file = "a.xlsx",
                        blank = FALSE, measure = "Number of Patients") {
  masked <- is.na(value) & !blank
  row_type <- ifelse(county == "Total", "total",
                     ifelse(county == "None of the above", "none_of_above", "category"))
  tibble::tibble(
    source_file = file, measure = measure, county = county,
    period_start = as.Date(paste0(year, "-01-01")), period_end = as.Date(paste0(year, "-12-31")),
    value = value, value_raw = ifelse(masked, "10 or fewer", as.character(value)),
    masked = masked, row_type = row_type
  )
}
rate <- function(...) suppressMessages(add_rate(...))

test_that("add_rate divides matching rows and keeps the table as it was", {
  cases <- make_counts(c(20, 0, 50))
  everyone <- make_counts(c(50, 400, 200), county = c("C", "B", "A"))
  x <- rate(cases, everyone, per = 1000)
  expect_identical(x[names(cases)], cases)
  expect_identical(setdiff(names(x), names(cases)), rate_columns)
  expect_identical(x$denominator, c(200, 400, 50))
  expect_equal(x$rate, c(100, 0, 1000))
  expect_equal(x$rate_min, x$rate)
  expect_equal(x$rate_max, x$rate)
  expect_equal(rate(cases, everyone)$rate, c(10, 0, 100))
})

test_that("the confidence interval agrees with R's own", {
  value <- c(0, 1, 37, 499, 500)
  x <- rate(make_counts(value), make_counts(rep(500, 5)))
  own <- vapply(value, function(n) {
    100 * suppressWarnings(stats::prop.test(n, 500, correct = FALSE))$conf.int[1:2]
  }, c(0, 0))
  expect_equal(x$ci_low, own[1, ])
  expect_equal(x$ci_high, own[2, ])
  expect_true(all(x$ci_low >= 0 & x$ci_high <= 100))
})

test_that("masked counts get a range and no rate", {
  cases <- make_counts(rep(NA_real_, 4))
  x <- rate(cases, make_counts(c(100, 5, 0, NA)), per = 1000)
  expect_true(all(is.na(x[c("rate", "ci_low", "ci_high")])))
  expect_equal(x$rate_min, c(0, 0, NA, NA))
  expect_equal(x$rate_max, c(100, 1000, NA, NA))
  expect_identical(x$value, cases$value)
})

test_that("blank counts, masked denominators and denominators of zero have no rate or range", {
  cases <- make_counts(c(NA, 5, 0), blank = c(TRUE, FALSE, FALSE))
  x <- rate(cases, make_counts(c(100, NA, 0)))
  expect_true(all(is.na(x[c("rate", "ci_low", "ci_high", "rate_min", "rate_max")])))
})

test_that("rows with no match are counted and named, and never dropped", {
  cases <- make_counts(c(20, 30))
  everyone <- make_counts(c(200, 300, 400), county = c("A", "X", "Y"))
  expect_message(
    expect_warning(x <- add_rate(cases, everyone), "1 row has no match.*: B \\(2020\\)"),
    "Only in the second table: 2.*does not mean zero"
  )
  expect_equal(x$rate, c(10, NA))
  expect_error(rate(cases, make_counts(300, county = "Z")), "no rows in common")
})

test_that("totals need the same categories in the same file", {
  ends <- c("Total", "None of the above")
  cases <- make_counts(c(10, 100, 90), county = c("A", ends))
  everyone <- make_counts(c(200, 1400, 1200), county = c("A", ends))
  expect_equal(rate(cases, everyone)$rate, 100 * c(10 / 200, 100 / 1400, 90 / 1200))

  other <- make_counts(c(200, 300, 1400, 80), county = c("A", "B", ends))
  x <- rate(cases, other)
  expect_identical(x$denominator, c(200, NA, NA))

  # One batch has totals and the other does not, so "None of the above" means different people
  batches <- rbind(cases, make_counts(80, county = "B", file = "b.xlsx"))
  x <- rate(batches, other)
  expect_identical(x$denominator, c(200, NA, NA, 300))

  repeated <- rbind(cases, make_counts(c(80, 100, 20), county = c("B", ends), file = "b.xlsx"))
  both <- rbind(everyone, make_counts(c(300, 1400, 1100), county = c("B", ends), file = "b.xlsx"))
  expect_identical(rate(repeated, both)$denominator, c(200, NA, NA, 300, NA, NA))
})

test_that("totals are compared one period at a time", {
  county <- c("A", "B", "Total")
  everyone <- rbind(make_counts(c(200, 300, 900), county), make_counts(c(200, 300, 900), county, 2021))
  cases <- rbind(make_counts(c(20, 30, 90), county), make_counts(c(20, 90), c("A", "Total"), 2021))
  expect_identical(rate(cases, everyone)$denominator, c(200, 300, 900, 200, NA))
})

test_that("add_rate stops when the tables are the wrong way round", {
  cases <- make_counts(c(20, 30))
  everyone <- make_counts(c(200, 300))
  expect_error(rate(everyone, cases), "2 counts in the first table are larger.*right way round")
  expect_error(rate(everyone, make_counts(c(NA_real_, NA))), "right way round")
})

test_that("add_rate stops when the tables do not go together", {
  cases <- make_counts(c(20, 30))
  sexes <- cases
  names(sexes)[3] <- "sex"
  expect_error(rate(cases, sexes), "different slices")
  expect_error(rate(cases, make_counts(c(200, 300), measure = "Encounters")), "measure different things")
  expect_error(rate(rbind(cases, cases), cases), "2 rows in the first table repeat")
  expect_error(rate(cases, rbind(cases, cases)), "2 rows in the second table repeat")
  expect_error(rate(rate(cases, cases), cases), "already has a column")
  expect_error(rate(rbind(cases, make_counts(1, measure = "B")), cases), "first table has 2 measures")
})

test_that("add_rate accepts only counts", {
  cases <- make_counts(c(20, 30))
  for (bad in c(20.5, -1)) expect_error(rate(make_counts(c(bad, 30)), cases), "first table has values that are not counts")
  percent <- cases
  percent$value_raw <- c("20%", "30%")
  expect_error(rate(cases, percent), "second table has values that are not counts")
  expect_error(rate("cases.xlsx", cases), "needs a table from read_slicer")
  expect_error(rate(cases, cases[-6]), "no column named value")
  expect_error(rate(cases[cases$value > 99, ], cases), "no rows for categories")
  for (bad in list(0, -1, NA_real_, Inf, "100", c(1, 2), NULL)) {
    expect_error(rate(cases, cases, per = bad), "`per` must be one number above 0")
  }
})

test_that("groups, two slices in another order and extra columns all match", {
  cases <- rbind(make_counts(c(20, 30)), make_counts(c(40, 60), file = "b.xlsx"))
  cases <- tibble::add_column(cases, group = rep(c("women", "men"), each = 2), sex = "x", .after = "measure")
  everyone <- cases[nrow(cases):1, c("source_file", "measure", "county", "sex", "group", names(cases)[6:11])]
  everyone$value <- 200
  cases$fips <- "13121"
  expect_equal(rate(cases, everyone)$rate, c(10, 15, 20, 30))
  expect_equal(rate(cases[cases$group == "men", ], everyone)$rate, c(20, 30))
  women <- everyone
  women$group <- "women"
  expect_error(rate(cases[cases$group == "men", ], women[1:2, ]), "no rows in common")
})

test_that("the message counts rows and shows no values", {
  shown <- expect_message(add_rate(make_counts(c(123, NA)), make_counts(c(4567, 4567))))
  expect_match(conditionMessage(shown), "categories: 2. With a rate: 1. Masked, with only a lowest and highest rate: 1", fixed = TRUE)
  expect_no_match(conditionMessage(shown), "123|4567")
})

test_that("when no rows match, the message shows how the names or dates differ", {
  everyone <- make_counts(c(4567, 4567), county = c("FULTON, GA", "COBB, GA"))
  shown <- expect_error(rate(make_counts(123, county = "Fulton County, Georgia"), everyone))
  expect_match(conditionMessage(shown), "first table: Fulton County, Georgia (2020)\nA row in the second table: FULTON, GA (2020)", fixed = TRUE)
  expect_no_match(conditionMessage(shown), "123|4567")

  later <- make_counts(123, county = "FULTON, GA", year = 2021)
  expect_error(rate(later, everyone), "FULTON, GA \\(2021\\).*FULTON, GA \\(2020\\)")

  long <- make_counts(1, county = strrep("A LONG NAME ", 60))
  shown <- expect_error(rate(long, everyone))
  expect_lt(nchar(conditionMessage(shown)), 1000)
  expect_match(conditionMessage(shown), "To fix it")
})

test_that("a value that is not a real number is not a count", {
  expect_error(rate(make_counts(c(20, Inf)), make_counts(c(50, 400))), "not counts")
})
