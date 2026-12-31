test_that("slicer_info reads each header", {
  x <- slicer_info(fixture("no_password", "one_slice_id"), "test-only")
  expect_named(x, c(
    "source_file", "session_title", "session_id", "data_model", "population_base",
    "filters", "date_start", "date_end", "date_basis", "measure", "export_date"
  ))
  expect_identical(x$session_id, c(NA, "12345"))
  expect_identical(x$filters[[1]], c("Age: 5 to 6", "Seen: yes"))
  expect_identical(x$date_start, as.Date(c("2022-01-01", "2018-01-01")))
  expect_identical(x$date_basis, c("Based On Arrival Date", NA))
  expect_identical(x$measure[1], "Number of Patients")
  expect_identical(x$export_date[1], as.Date("2026-02-03"))
  with_user <- slicer_info(fixture("no_password"), include_user = TRUE)
  expect_identical(with_user$export_user, "Test Person")
})

test_that("slicer_masking counts category rows only", {
  expect_warning(x <- slicer_masking(read_test("batch_1", "batch_2")), "can be worked out")
  expect_identical(x$source_file, c("batch_1.xlsx", "batch_2.xlsx"))
  expect_identical(x$cells, c(1L, 1L))
  expect_identical(x$masked, c(0L, 1L))
  expect_identical(x$pct_missing, c(0, 100))

  x <- slicer_masking(read_test("blank_percent"), by = "county_of_residence")
  expect_identical(x$blank, c(1L, 1L))
  expect_identical(x$masked, c(0L, 0L))
  expect_identical(x$pct_missing, c(50, 50))
  expect_error(slicer_masking(read_test("masked"), by = "nope"), "nope")
})

test_that("split_county splits at the last comma", {
  x <- split_county(tibble::tibble(
    county_of_residence = c("FULTON, GA", "A, B, TX", "Total", "None of the above")
  ))
  expect_identical(x$county, c("FULTON", "A, B", NA, NA))
  expect_identical(x$state, c("GA", "TX", NA, NA))
})

test_that("slicer_masking accepts plain data frames and missing row types", {
  # This table has no totals, so its masked cells cannot be checked
  count_cells_by_county <- function(data) {
    suppressWarnings(slicer_masking(data, by = "county_of_residence"))
  }
  x <- read_test("masked")
  expected <- count_cells_by_county(x)
  expect_identical(count_cells_by_county(as.data.frame(x)), expected)
  x[nrow(x) + 1, "row_type"] <- NA
  expect_identical(count_cells_by_county(x), expected)
})

test_that("slicer_masking keeps missing labels apart from the text NA", {
  x <- data.frame(county = c("NA", NA), value = 1, masked = FALSE, row_type = "category")
  expect_identical(slicer_masking(x, by = "county")$cells, c(1L, 1L))
})

test_that("slicer_masking does not overwrite its own columns", {
  for (name in c("masked", "cells", "blank", "pct_missing", "can_work_out")) {
    expect_error(slicer_masking(read_test("masked"), by = name), paste("cannot include", name))
  }
})

test_that("split_county gives text columns for an empty table", {
  x <- split_county(data.frame(county_of_residence = character()))
  expect_identical(x$county, character())
  expect_identical(x$state, character())
})

test_that("split_county needs the name of one column", {
  x <- data.frame(county_of_residence = "MAPLE, GA")
  for (bad in list(character(), NULL, NA_character_, 1, c("county_of_residence", "b"))) {
    expect_error(split_county(x, column = bad), "must be the name of one column")
  }
})

test_that("slicer_info needs include_user to be TRUE or FALSE", {
  for (bad in list(NA, NULL, "yes", c(TRUE, FALSE))) {
    expect_error(slicer_info(fixture("batch_1"), "test-only", include_user = bad), "must be TRUE or FALSE")
  }
})

test_that("an export with no filters has none", {
  cells <- data.frame(
    row = c(1, 1, 2, 2, 3, 3), col = c(1, 2, 1, 2, 1, 2),
    value = c("Session Date Range", "1/1/2020 - 12/31/2020", "Measure", "Patients", "Date of Export", "2/3/2026")
  )
  info <- make_info_row(cells, parse_header(cells), "x.xlsx")
  expect_identical(info$filters[[1]], character())
})
