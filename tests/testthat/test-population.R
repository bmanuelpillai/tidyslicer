skip_if_not_installed("tidycensus", "1.8.1")

counts <- data.frame(
  county_of_residence = c("FULTON, GA", "DEKALB, GA", "Total"),
  period_start = as.Date("2024-01-01"), period_end = as.Date("2024-12-31"),
  value = c(50, NA, 80), fips = c("13121", "13089", NA)
)

# One place's groups hold 1 to 18 people, the next place's 2 to 36, and so on
use_estimates <- function(fips = c("13089", "13121"), extra = "All ages", env = parent.frame()) {
  labels <- paste("Age", sub("^85 and older$", "85 years and older", age_groups))
  labels[1:17] <- paste(labels[1:17], "years")
  table <- data.frame(
    GEOID = rep(fips, each = 18), AGEGROUP = labels,
    value = rep(1:18, length(fips)) * rep(seq_along(fips), each = 18)
  )
  if (length(extra)) table <- rbind(table, data.frame(GEOID = fips, AGEGROUP = extra, value = 9999))
  testthat::local_mocked_bindings(
    get_estimates = function(...) table, .package = "tidycensus", .env = env
  )
}

use_survey <- function(env = parent.frame()) {
  old_key <- Sys.getenv("CENSUS_API_KEY")
  Sys.setenv(CENSUS_API_KEY = "made-up-key")
  restore <- bquote(Sys.setenv(CENSUS_API_KEY = .(old_key)))
  do.call(on.exit, list(restore, add = TRUE), envir = env)
  testthat::local_mocked_bindings(
    get_acs = function(geography, variables, year, survey) {
      data.frame(GEOID = "13121", variable = variables, estimate = 10, moe = 3)
    }, .package = "tidycensus", .env = env
  )
}

test_that("add_population adds the right number to each row and keeps their order", {
  use_estimates()
  x <- expect_silent(add_population(counts, 2024, "5 to 9"))
  expect_identical(x[names(counts)], counts)
  expect_equal(x$population, c(4, 2, NA))
  expect_identical(x$population_source[1], "Population Estimates Program, 2024, ages 5 to 9")
  expect_equal(add_population(counts, 2024)$population, c(342, 171, NA))
  both <- add_population(counts, 2024, c("5 to 9", "85 and older"))
  expect_equal(both$population, c(40, 20, NA))
})

test_that("add_population works for states, whose table has no row for all ages", {
  use_estimates(c("01", "13"), extra = NULL)
  states <- data.frame(state = c("Georgia", "Alabama"), fips = c("13", "01"))
  expect_equal(add_population(states, 2024)$population, c(342, 171))
})

test_that("add_population stops if a place is missing an age group", {
  use_estimates()
  table <- tidycensus::get_estimates()
  local_mocked_bindings(get_estimates = function(...) table[-2, ], .package = "tidycensus")
  expect_error(add_population(counts, 2024), "does not have each of the ages")
})

test_that("the survey adds up both sexes and combines their margins", {
  use_survey()
  expect_warning(x <- add_population(counts, 2024, "15 to 19", "acs"), "1 place is.*13089")
  expect_identical(x$population, c(40, NA, NA))
  expect_equal(x$population_margin, c(6, NA, NA))
  expect_match(x$population_source[1], "American Community Survey, 2020 to 2024")
})

test_that("the survey codes cover every age group for both sexes", {
  expect_identical(unique(unname(survey_codes)), c("all", age_groups))
  expect_identical(names(survey_codes)[survey_codes == "5 to 9"], c("B01001_004", "B01001_028"))
  expect_identical(
    names(survey_codes)[survey_codes == "85 and older"], c("B01001_025", "B01001_049")
  )
})

test_that("margins are combined the way the Census Bureau does", {
  expect_equal(combine_margins(c(3, 4), c(10, 10)), 5)
  expect_equal(combine_margins(c(3, 4, 2), c(10, 0, 0)), 5)
  expect_identical(combine_margins(c(3, NA), c(10, 10)), NA_real_)
})

test_that("add_population says when periods are outside the census year", {
  use_estimates()
  expect_message(add_population(counts, 2023), "1 of the 1 periods.*2023")
})

test_that("add_population stops when Connecticut's areas do not match", {
  use_estimates("09110")
  counts$fips[1:2] <- c("09001", "09003")
  expect_error(add_population(counts, 2024), "old counties.*2021 or earlier")
  use_estimates("09001")
  counts$fips[1:2] <- c("09110", "09120")
  expect_error(add_population(counts, 2024), "new planning regions.*2022 or later")
})

test_that("add_population explains input that it cannot use", {
  expect_error(add_population("my_exports", 2024), "not the name of a file")
  expect_error(add_population(counts["value"], 2024), "add_fips")
  expect_error(add_population(counts), "one census year")
  expect_error(add_population(counts, 2019), "starts in 2020.*acs")
  expect_error(add_population(counts, 2024, source = "census"), "Population Estimates Program")
  expect_error(add_population(counts, 2024, "5 to 6"), "no age group named 5 to 6")
  expect_error(add_population(cbind(counts, population = 1), 2024), "already has a column named population")
  counts$fips <- c("13", "13121", NA)
  expect_error(add_population(counts, 2024), "only counties")
})

test_that("a failed download never shows the census key", {
  use_survey()
  local_mocked_bindings(
    get_acs = function(...) stop("bad address: key=made-up-key"), .package = "tidycensus"
  )
  error <- expect_error(add_population(counts, 2024, source = "acs"), "could not be downloaded")
  expect_no_match(conditionMessage(error), "made-up-key")
  Sys.unsetenv("CENSUS_API_KEY")
  expect_error(add_population(counts, 2024, source = "acs"), "needs a free census key")
})

test_that("add_population stops if the census table lists a place's people twice", {
  use_estimates()
  table <- tidycensus::get_estimates()
  local_mocked_bindings(get_estimates = function(...) rbind(table, table), .package = "tidycensus")
  expect_error(add_population(counts, 2024, "5 to 9"), "exactly once")

  use_survey()
  complete <- tidycensus::get_acs("county", names(survey_codes), 2024, "acs5")
  local_mocked_bindings(get_acs = function(...) rbind(complete, complete), .package = "tidycensus")
  expect_error(add_population(counts, 2024, "5 to 9", source = "acs"), "exactly once")
  # Every place lacks the row for girls, so the places agree with each other
  boys_only <- complete[complete$variable != "B01001_028", ]
  local_mocked_bindings(get_acs = function(...) boys_only, .package = "tidycensus")
  expect_error(add_population(counts, 2024, "5 to 9", source = "acs"), "exactly once")
})

test_that("dates that became text in a CSV file still work", {
  use_estimates()
  as_text <- transform(counts, period_start = as.character(period_start), period_end = as.character(period_end))
  expect_silent(x <- add_population(as_text, 2024, "5 to 9"))
  expect_equal(x$population, c(4, 2, NA))
  expect_message(add_population(as_text, 2023, "5 to 9"), "outside the census year")
})
