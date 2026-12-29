compare <- function(old, new) {
  suppressMessages(compare_exports(fixture(old), fixture(new), password = "test-only"))
}

test_that("compare_exports keeps masked cells apart from numbers", {
  x <- compare("year_turned", "masked")
  expect_named(x, c(
    "measure", "county_of_residence", "period_start", "period_end", "old", "new", "change",
    "old_masked", "new_masked", "status"
  ))
  expect_identical(x$county_of_residence, rep(c("MAPLE, GA", "CEDAR, AL"), 2))
  expect_identical(x$old, c(100, 40, 110, 41))
  expect_identical(x$new, c(100, NA, NA, 0))
  expect_identical(x$change, c(0, NA, NA, -41))
  expect_identical(x$new_masked, c(FALSE, TRUE, TRUE, FALSE))
  expect_identical(
    x$status, c("same", "masked or blank in one", "masked or blank in one", "changed")
  )
})

test_that("two masked or two blank cells are the same, but masked and blank are not", {
  expect_identical(compare("masked", "masked")$status, rep("same", 4))
  expect_identical(compare("blank_percent", "blank_percent")$status, rep("same", 4))
  cells <- data.frame(old = NA_real_, new = NA_real_, change = NA_real_, old_masked = TRUE, new_masked = FALSE)
  expect_identical(find_status(cells, FALSE, FALSE), "masked or blank in one")
})

test_that("compare_exports lists cells that are in only one export", {
  x <- compare("quarter_turned", "blank_percent")
  expect_identical(x$status[5:6], rep("only in old", 2))
  expect_identical(x$new[5:6], c(NA_real_, NA_real_))
  x <- compare("blank_percent", "quarter_turned")
  expect_identical(x$status[5:6], rep("only in new", 2))
  expect_identical(x$new[5:6], c(92, 82))
})

test_that("cells match whichever way round the table is", {
  x <- compare("quarter_turned", "quarter_and_slice")
  expect_identical(x$status, c("same", "same", "same", "masked or blank in one", "same", "same"))
})

test_that("the message counts changes and shows no values", {
  files <- fixture("year_turned", "masked")
  shown <- expect_message(
    compare_exports(files[1], files[2], "test-only"),
    "value in both: 2. Higher in new: 0. Lower in new: 1", fixed = TRUE
  )
  expect_match(conditionMessage(shown), "exported 2026-02-03", fixed = TRUE)
  expect_no_match(conditionMessage(shown), "41|MAPLE")
  cells <- data.frame(change = c(0, -1.5, 6, 20, 30, NA), is_percent = c(TRUE, TRUE, TRUE, TRUE, FALSE, TRUE))
  expect_match(describe_sizes(cells), "1 percentage point: 3, more than 5: 2, more than 10: 1", fixed = TRUE)
  expect_identical(describe_sizes(cells[5, ]), "")
})

test_that("compare_exports warns when the settings differ", {
  info <- slicer_info(fixture("masked"), "test-only")
  expect_no_warning(warn_different_settings(info, info))
  other <- info
  other$filters <- list(c("Age: 6 to 6", "Seen: yes"))
  other$date_basis <- "Based On Arrival Date"
  shown <- conditionMessage(expect_warning(warn_different_settings(info, other), "different settings"))
  expect_match(shown, "Filters only in old: Age: 5 to 6\nFilters only in new: Age: 6 to 6", fixed = TRUE)
  expect_match(shown, "Date basis only in old: (none)", fixed = TRUE)
  expect_no_match(shown, "Seen: yes")
})

test_that("compare_exports stops when nothing can be matched", {
  stops <- function(old, new) {
    conditionMessage(expect_error(compare(old, new), class = "tidyslicer_not_comparable"))
  }
  expect_match(stops("two_slices", "one_slice"), "different slices")
  expect_match(stops("batch_1", "batch_2"), "no cells in common.*Number of Patients, 2018-01-01")
  expect_error(compare_exports(read_test("masked"), "x"), "`old` must be the name of a file")
  expect_error(compare_exports(fixture("masked"), 1), "`new` must be the name of a file")
})
