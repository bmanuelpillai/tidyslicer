skip_if_not_installed("usmapdata")

fips_of <- function(names) suppressMessages(add_fips(data.frame(county_of_residence = names))$fips)

test_that("add_fips ignores differences in spelling that do not change the place", {
  expect_identical(
    fips_of(c("FULTON, GA", "DE KALB, GA", "Saint Louis County, MO", "DO\u00d1A ANA, NM")),
    c("13121", "13089", "29189", "35013")
  )
  expect_identical(fips_of("DeKalb County, Georgia"), "13089")
  expect_identical(fips_of(c("ORLEANS, LA", "JUNEAU, AK", "DISTRICT OF COLUMBIA, DC")), c("22071", "02110", "11001"))
})

test_that("add_fips keeps counties and independent cities apart", {
  expect_identical(
    fips_of(c("BALTIMORE, MD", "BALTIMORE CITY, MD", "NORFOLK, VA", "JAMES CITY, VA", "CARSON CITY, NV")),
    c("24005", "24510", "51710", "51095", "32510")
  )
  unclear <- data.frame(county_of_residence = "RICHMOND, VA")
  expect_message(x <- add_fips(unclear), "both a county and a city.*RICHMOND, VA")
  expect_identical(x$fips, "51159")
  expect_no_message(add_fips(data.frame(county_of_residence = c("RICHMOND, VA", "RICHMOND CITY, VA"))))
})

test_that("add_fips matches the same county name in the right state", {
  expect_identical(fips_of(c("WASHINGTON, GA", "WASHINGTON, AL")), c("13303", "01129"))
})

test_that("add_fips uses the right boundaries for Connecticut", {
  expect_identical(fips_of(c("HARTFORD, CT", "FULTON, GA")), c("09003", "13121"))
  expect_identical(fips_of("CAPITOL PLANNING REGION, CT"), "09110")
})

test_that("add_fips matches states and leaves totals empty without a warning", {
  x <- expect_silent(add_fips(data.frame(state = c("Georgia", "al", "Total", NA)), "state"))
  expect_identical(x$fips, c("13", "01", NA, NA))
})

test_that("add_fips lists names that do not match and never guesses", {
  data <- data.frame(county_of_residence = c("FULTON, GA", "FULTN, GA", "FULTON"))
  expect_warning(x <- add_fips(data), "2 names do not match.*FULTN, GA, FULTON")
  expect_identical(x$fips, c("13121", NA, NA))
})

test_that("add_fips stops for input that it cannot use safely", {
  expect_error(fips_of(c("DEKALB, GA", "DE KALB, GA")), "same place.*DEKALB, GA; DE KALB, GA")
  expect_error(add_fips(data.frame(a = 1)), "no column named county_of_residence")
  expect_error(add_fips(data.frame(a = 1), c("a", "b")), "name of one column")
  expect_error(add_fips(data.frame(a = "GA", fips = 1), "a"), "already has a column named fips")
})

test_that("a state never matches the county that shares its name", {
  expect_warning(x <- fips_of(c("FULTON, GA", "NEW YORK")), "1 name does.*NEW YORK")
  expect_identical(x, c("13121", NA))
  states <- data.frame(state = c("Georgia", "New York", "Washington, DC"))
  expect_warning(x <- add_fips(states, "state"), "1 name does.*Washington, DC")
  expect_identical(x$fips, c("13", "36", NA))
})

test_that("only independent cities can leave out the word city", {
  expect_warning(x <- fips_of(c("CHARLES, VA", "JAMES, VA", "NORFOLK, VA")), "2 names")
  expect_identical(x, c(NA, NA, "51710"))
  expect_identical(fips_of(c("CHARLES CITY, VA", "James City County, VA")), c("51036", "51095"))
})

test_that("old Connecticut counties match alone, but not next to the new regions", {
  expect_identical(fips_of(c("HARTFORD, CT", "NEW HAVEN, CT")), c("09003", "09009"))
  expect_error(fips_of(c("HARTFORD, CT", "CAPITOL PLANNING REGION, CT")), "both kinds of Connecticut")
  expect_warning(x <- fips_of(c("HARTFRD, CT", "CAPITOL PLANNING REGION, CT")), "HARTFRD")
  expect_identical(x, c(NA, "09110"))
})

test_that("add_fips matches Puerto Rico, Alaska and names with extra spaces", {
  expect_identical(
    fips_of(c("SAN JUAN, PR", "MAYAG\u00dcEZ, PR", "BETHEL CENSUS  AREA, AK", "Fulton\tCounty, GA")),
    c("72127", "72097", "02050", "13121")
  )
})

test_that("add_fips says how to use another column, or that it needs a table", {
  expect_error(add_fips(data.frame(state_of_residence = "Georgia")), "name the column to use")
  expect_error(add_fips("my_exports"), "not the name of a file or folder")
})
