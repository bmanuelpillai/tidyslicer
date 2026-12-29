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
  x <- slicer_masking(read_test("batch_1", "batch_2"))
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
