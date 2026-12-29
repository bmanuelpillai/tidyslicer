# Compares every function's results with those saved in _snaps/baseline.md before
# the code was simplified. Inputs are the made-up test files, plus tables and
# names changed at random with a fixed seed.

readable <- c(
  "one_slice", "one_slice_id", "slice_by_year", "slice_by_year_id",
  "two_slices", "two_slices_id", "year_turned", "year_turned_id",
  "quarter_turned", "quarter_turned_id", "single_turned", "single_turned_id",
  "extra_year", "masked", "blank_percent", "batch_1", "batch_2", "no_password"
)
unreadable <- c("unknown_layout", "bad_cell", "not_a_workbook")

fix_seed <- function() set.seed(20261229, "Mersenne-Twister", "Inversion", "Rejection")

# Shows quotes, so that NA and "NA", or 1 and "1", look different
show_values <- function(x) {
  if (is.list(x)) return(vapply(x, function(v) paste(show_values(v), collapse = " + "), ""))
  if (is.character(x)) return(encodeString(x, quote = "\""))
  if (is.double(x) && !inherits(x, "Date")) return(sprintf("%.15g", x))
  as.character(x)
}

show_table <- function(table) {
  types <- vapply(table, function(x) paste(typeof(x), class(x)[1]), "")
  c(
    paste(class(table), collapse = ", "),
    paste0(names(table), " <", types, ">", collapse = " | "),
    do.call(paste, c(unname(lapply(table, show_values)), sep = " | "))
  )
}

show_result <- function(name, code) {
  shown <- tryCatch(show_table(code), error = function(e) {
    c(paste(class(e), collapse = ", "), conditionMessage(e))
  })
  c(paste0("## ", name), shown, "")
}

show_each <- function(files, fun) {
  unlist(lapply(files, function(f) show_result(f, fun(fixture(f)))))
}

damage <- function(cells) {
  junk <- c(
    "Year", "Quarter", "Total", "None of the above", "2019", "10 or fewer",
    "5%", "Value", "***", "Jan 1 - Mar 31", "Feb 1 - Feb 302019"
  )
  for (i in seq_len(sample(3, 1))) {
    r <- sample(nrow(cells), 1)
    how <- sample(c("remove", "overwrite", "move down", "move right"), 1)
    if (how == "remove") cells <- cells[-r, ]
    if (how == "overwrite") {
      cells$value[r] <- sample(junk, 1)
      cells$type[r] <- "string"
      cells$number[r] <- NA
    }
    if (how == "move down") cells$row[r] <- cells$row[r] + 1
    if (how == "move right") cells$col[r] <- cells$col[r] + 1
  }
  # Two cells cannot share a place, so keep the first.
  cells[!duplicated(cells[c("row", "col")]), ]
}

test_that("read_cells() is unchanged", {
  expect_snapshot(writeLines(show_each(readable, function(f) read_cells(f, "test-only"))))
})

test_that("read_slicer() is unchanged on each file", {
  expect_snapshot(writeLines(
    show_each(c(readable, unreadable), function(f) read_slicer(f, "test-only"))
  ))
})

test_that("read_slicer() is unchanged on several files", {
  several <- list(
    batches = c("batch_1", "batch_2"),
    `same slices, other order` = c("two_slices", "two_slices_id"),
    `different slices` = c("batch_1", "slice_by_year", "two_slices", "batch_2"),
    repeats = c("year_turned", "year_turned_id", "batch_2"),
    `some unreadable` = c("batch_1", unreadable)
  )
  shown <- lapply(names(several), function(n) {
    show_result(n, read_slicer(fixture(several[[n]]), "test-only"))
  })
  expect_snapshot(writeLines(unlist(shown)))
})

test_that("the parser is unchanged on damaged tables", {
  fix_seed()
  all_cells <- lapply(c(readable, "unknown_layout", "bad_cell"), function(f) {
    read_cells(fixture(f), "test-only")
  })
  shown <- lapply(1:200, function(i) {
    cells <- damage(all_cells[[sample(length(all_cells), 1)]])
    show_result(i, parse_table(cells, parse_header(cells), "file.xlsx"))
  })
  expect_snapshot(writeLines(unlist(shown)))
})

test_that("slicer_info() is unchanged", {
  expect_snapshot(writeLines(c(
    show_result("files", slicer_info(fixture(readable), "test-only")),
    show_result("with user", slicer_info(fixture("batch_1"), "test-only", include_user = TRUE)),
    show_result("unreadable", slicer_info(fixture("not_a_workbook"), "test-only"))
  )))
})

test_that("slicer_masking() is unchanged", {
  fix_seed()
  n <- 60
  masked <- sample(c(TRUE, FALSE), n, replace = TRUE)
  data <- tibble::tibble(
    source_file = sample(c("a.xlsx", "b.xlsx"), n, replace = TRUE),
    county_of_residence = sample(c("MAPLE, GA", "CEDAR, AL", NA), n, replace = TRUE),
    period_start = as.Date("2018-01-01") + 365 * sample(0:2, n, replace = TRUE),
    period_end = period_start + 364,
    value = ifelse(masked, NA, sample(c(NA, 0, 50), n, replace = TRUE)),
    masked = masked,
    row_type = sample(c("category", "total", "none_of_above"), n, replace = TRUE, prob = c(4, 1, 1))
  )
  expect_snapshot(writeLines(c(
    show_result("default", slicer_masking(data)),
    show_result("by county", slicer_masking(data, "county_of_residence")),
    show_result("by county and file", slicer_masking(data, c("county_of_residence", "source_file"))),
    show_result("no rows", slicer_masking(data[0, ])),
    show_result("missing column", slicer_masking(data, "nope")),
    show_result("no column", slicer_masking(data, character()))
  )))
})

test_that("split_county() is unchanged", {
  fix_seed()
  parts <- c("FULTON", "ST. MARY", "GA", "TX", ",", ", ", " ", "Total", "None of the above")
  names <- replicate(100, paste(sample(parts, sample(4, 1), replace = TRUE), collapse = ""))
  data <- tibble::tibble(county_of_residence = c(names, NA, ""))
  expect_snapshot(writeLines(c(
    show_result("names", split_county(data)),
    show_result("missing column", split_county(data, "nope")),
    show_result("already split", split_county(split_county(data)))
  )))
})

test_that("bad arguments and missing files are unchanged", {
  empty <- tempfile("empty")
  dir.create(empty)
  hide <- function(x) gsub(empty, "<empty folder>", x, fixed = TRUE)
  old <- Sys.getenv("SLICER_PASSWORD", NA)
  Sys.unsetenv("SLICER_PASSWORD")
  on.exit(if (!is.na(old)) Sys.setenv(SLICER_PASSWORD = old))
  expect_snapshot(writeLines(hide(c(
    show_result("path not text", read_slicer(1)),
    show_result("path missing", read_slicer(NA_character_)),
    show_result("not found", read_slicer(c("nowhere.xlsx", "nope.xlsx"))),
    show_result("empty folder", read_slicer(empty)),
    show_result("password not text", read_slicer(fixture("batch_1"), 1)),
    show_result("password missing", read_slicer(fixture("batch_1"), NA_character_)),
    show_result("no password saved", read_slicer(fixture("batch_1"))),
    show_result("wrong passwords", read_slicer(fixture("batch_1"), c("wrong", "hunter2"))),
    show_result("second password", read_slicer(fixture("batch_1"), c("wrong", "test-only")))
  ))))
})
