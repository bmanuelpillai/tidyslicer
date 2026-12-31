# Changes the cells that are read, in place of making another workbook
with_changed_cells <- function(change, code) {
  read_original <- read_cells
  local_mocked_bindings(
    read_cells = function(path, password = NULL) change(read_original(path, password), basename(path))
  )
  code
}
copy_as <- function(name) {
  copy <- file.path(tempfile("exports"), name)
  dir.create(dirname(copy))
  file.copy(fixture("no_password"), copy)
  copy
}
replace_cell <- function(cells, old, new, number = NA_real_) {
  is_old <- trimws(cells$value) == old
  cells[is_old, "value"] <- new
  cells[is_old, "number"] <- number
  cells[is_old, "type"] <- if (is.na(number)) "string" else "number"
  cells
}

test_that("counts and percentages with the same measure do not go in one table", {
  counts <- fixture("no_password")
  percent <- copy_as("percent.xlsx")
  as_percent <- function(cells, file) {
    if (file == "percent.xlsx") replace_cell(cells, "77", "77%") else cells
  }
  with_changed_cells(as_percent, {
    e <- expect_error(
      read_slicer(c(a = counts, b = percent)), class = "tidyslicer_different_units"
    )
    expect_match(conditionMessage(e), "Percentages: percent.xlsx\nPlain numbers: no_password.xlsx", fixed = TRUE)
    expect_no_match(conditionMessage(e), "77")
    e <- expect_error(compare_exports(percent, counts), class = "tidyslicer_different_units")
    expect_match(
      conditionMessage(e), "Percentages: percent.xlsx (old)\nPlain numbers: no_password.xlsx (new)",
      fixed = TRUE
    )
  })
})

test_that("a zero, a masked cell or a blank does not show whether a file holds percentages", {
  table <- function(value_raw, measure = "M") {
    data.frame(
      source_file = "x.xlsx", measure = measure,
      value = suppressWarnings(as.numeric(sub("%", "", value_raw))), value_raw = value_raw
    )
  }
  expect_silent(stop_if_units_differ(list(table(c("91.5%", "0")), table("0"), table(NA), table("10 or fewer"))))
  expect_silent(stop_if_units_differ(list(table("91.5%"), table("91.5", measure = "Another"))))
  expect_error(stop_if_units_differ(list(table("91.5%"), table("1"))), class = "tidyslicer_different_units")
})

test_that("read_slicer names the periods that go past the Session Date Range", {
  read <- function(...) read_slicer(fixture(...), password = "test-only")
  expect_message(x <- read("extra_year"), "year or quarter: 2021.", fixed = TRUE)
  expect_identical(max(x$period_end), as.Date("2021-12-31"))
  expect_silent(read("slice_by_year"))
  expect_silent(read("no_password"))

  ends_early <- function(cells, file) {
    replace_cell(cells, "1/1/2018 - 12/31/2020", "1/1/2018 - 2/3/2020")
  }
  with_changed_cells(ends_early, expect_message(read("slice_by_year"), "year or quarter: 2020.", fixed = TRUE))
})

test_that("read_slicer says when a total includes rows that are not in the export", {
  read <- function(...) read_slicer(fixture(...), password = "test-only")
  expect_message(read("total_note_top"), "not displayed.*Files: total_note_top.xlsx")
  expect_silent(read("two_slices"))
})

test_that("percentages stored as small numbers give a warning, and are not changed", {
  as_share <- function(cells, file) {
    replace_cell(replace_cell(cells, "Number of Patients", "Vaccinated (%)"), "77", "0.77", 0.77)
  }
  with_changed_cells(as_share, {
    expect_warning(x <- read_slicer(fixture("no_password")), "100 times too small")
    expect_identical(x$value, 0.77)
  })
  expect_silent(read_slicer(fixture("no_password")))
  expect_silent(read_slicer(fixture("one_slice_wording")))
})

test_that("a total shows the unit when every category is masked", {
  old <- fixture("one_slice_wording")
  new <- file.path(tempfile("exports"), "one_slice_wording.xlsx")
  dir.create(dirname(new))
  file.copy(old, new)
  read_original <- read_cells
  local_mocked_bindings(read_cells = function(path, password = NULL) {
    cells <- read_original(path, password)
    if (path == old) return(cells)
    replace_cell(replace_cell(cells, "90.5%", "10 or fewer"), "85.25%", "25", 25)
  })
  expect_error(compare_exports(old, new), class = "tidyslicer_different_units")
})

test_that("read_slicer warns when files read together have different filters", {
  women <- copy_as("women.xlsx")
  men <- copy_as("men.xlsx")
  own_filter_and_county <- function(cells, file) {
    if (file == "men.xlsx") cells <- replace_cell(cells, "BIRCH, TN", "MAPLE, TN")
    replace_cell(cells, "Seen: yes", if (file == "men.xlsx") "Sex: Male" else "Sex: Female")
  }
  with_changed_cells(own_filter_and_county, {
    w <- expect_warning(x <- read_slicer(c(women, men)), "do not all have the same filters")
    expect_match(conditionMessage(w), "only some files have: Sex: Female, Sex: Male.", fixed = TRUE)
    expect_match(conditionMessage(w), "Files that have them: women.xlsx, men.xlsx.", fixed = TRUE)
    expect_no_match(conditionMessage(w), "Age: 5 to 6")
    expect_identical(nrow(x), 2L)
    expect_silent(read_slicer(c(women = women, men = men)))
    # Two files with one name are meant to belong together
    expect_warning(read_slicer(c(all = women, all = men)), "do not all have the same filters")
  })
  expect_silent(read_slicer(folder_of("batch_1", "batch_2"), password = "test-only"))
})

test_that("a filter that only one file has is found, and a long one is shortened", {
  export <- function(file, ...) list(table = data.frame(source_file = file), filters = c(...))
  one <- list(export("a.xlsx", "Age"), export("b.xlsx"))
  expect_warning(warn_different_filters(one, ""), "some files have: Age.\nFiles that have them: a.xlsx.", fixed = TRUE)
  expect_silent(warn_different_filters(list(export("a.xlsx", "B", "A"), export("b.xlsx", "A", "B")), ""))
  long <- lapply(1:9, function(i) export(strrep("f", 200), strrep(i, 500)))
  w <- expect_warning(warn_different_filters(long, ""))
  expect_lt(nchar(conditionMessage(w)), 1000)
})

test_that("dates set to All Time get advice that works", {
  all_time <- function(cells, name) {
    is_range <- cells$row %in% find_label_rows(cells, "Session Date Range") & cells$col > 1
    replace_cell(cells, trimws(cells$value[is_range]), "All Time")
  }
  with_changed_cells(all_time, {
    e <- expect_error(read_slicer(fixture("no_password")), class = "tidyslicer_unknown_layout")
    expect_match(conditionMessage(e), "set to All Time.*choose a Start Date and an End Date")
  })
})

test_that("an average is named as one, so it is not used as a count", {
  as_average <- function(cells, name) {
    replace_cell(cells, "Made-up session", "Average Number of Patients by County of Residence")
  }
  counts <- read_slicer(fixture("no_password"))
  with_changed_cells(as_average, {
    averages <- read_slicer(fixture("no_password"))
    expect_identical(slicer_info(fixture("no_password"))$measure, "Average Number of Patients")
  })
  expect_identical(unique(averages$measure), "Average Number of Patients")
  same <- setdiff(names(counts), "measure")
  expect_identical(averages[same], counts[same])
  expect_true(all(is_count(counts)))
  expect_false(any(is_count(averages[!is.na(averages$value), ])))
  expect_error(add_rate(averages, counts), "not counts, such as percentages, averages or medians")
})

test_that("the title's word for a calculation is kept with the measure", {
  expect_identical(name_measure("Patient Age", "Average  patient age by County"), "Average Patient Age")
  expect_identical(name_measure("Age (Current)", "Median Age (Current) by County"), "Median Age (Current)")
  # "Max" is a guess from "Min". The rest is how Slicer Dicer words them.
  titles <- c(
    "Average Patient Age", "Median Patient Age", "90th Percentile Patient Age", "Min Patient Age",
    "Max Patient Age", "Patient Age Deviation", "Patient Age Variance"
  )
  for (title in titles) {
    expect_identical(name_measure("Patient Age", paste(title, "by County")), title)
    expect_identical(name_measure("Patient Age", title), title)
    expect_true(is_calculation(title))
  }
  others <- c(
    NA, "Patient Age by County", "Average risk patients", "Patient Age by SVI Percentile",
    "Asthma: Patient Age by County", "Patient Age by Variance Group", ""
  )
  for (title in others) expect_identical(name_measure("Patient Age", title), "Patient Age")
  expect_identical(name_measure("Average Patient Age", "Average Patient Age by County"), "Average Patient Age")
})

test_that("a count is still a count when its name has one of those words", {
  counts <- c("Number of Patients", "Number of Patients at Maximum Dose", "Medianoche Visits", NA)
  expect_identical(is_calculation(counts), rep(FALSE, 4))
  expect_identical(is_calculation(c("Average Number of Visits", "Median Age")), c(TRUE, TRUE))
})
