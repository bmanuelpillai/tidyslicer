set.seed(1)

# NA means masked
counts_of <- function(..., total, file = "a.xlsx") {
  value <- c(..., total)
  county <- c(LETTERS[seq_len(length(value) - 1)], "Total")
  tibble::tibble(
    source_file = file, measure = "Number of Patients", county = county,
    period_start = as.Date("2020-01-01"), period_end = as.Date("2020-12-31"),
    value = value, value_raw = ifelse(is.na(value), "10 or fewer", as.character(value)),
    masked = is.na(value), row_type = ifelse(county == "Total", "total", "category")
  )
}
revealed <- function(...) which(find_revealed_cells(counts_of(...)))

test_that("one masked part is found from the total", {
  expect_identical(revealed(100, NA, total = 107), 2L)
  expect_identical(revealed(100, NA, total = 100), 2L)
  expect_identical(revealed(100, NA, total = 110), 2L)
})

test_that("a gap that cannot be a masked count is not reported", {
  expect_identical(revealed(100, NA, total = 111), integer())
  expect_identical(revealed(100, NA, total = 95), integer())
  expect_identical(revealed(100, 20, total = 120), integer())
})

test_that("several masked parts are found only when all are 0 or all are 10", {
  expect_identical(revealed(100, NA, NA, total = 107), integer())
  expect_identical(revealed(100, NA, NA, total = 110), integer())
  expect_identical(revealed(100, NA, NA, total = 100), 2:3)
  expect_identical(revealed(100, NA, NA, total = 120), 2:3)
})

test_that("a masked total is found from its parts", {
  expect_identical(revealed(3, 4, total = NA), 3L)
  expect_identical(revealed(3, NA, total = NA), integer())
  expect_identical(revealed(10, NA, total = NA), 2:3)
  expect_identical(revealed(8, 9, total = NA), integer())
})

test_that("every result agrees with trying all possible counts", {
  for (i in 1:300) {
    parts <- sample(c(0:12, 20), 3, replace = TRUE)
    value <- c(parts, sum(parts))
    hide <- value <= 10 & sample(c(TRUE, FALSE), 4, replace = TRUE, prob = c(3, 1))
    options <- Map(function(v, h) if (h) 0:10 else v, value, hide)
    tries <- as.matrix(do.call(expand.grid, options))
    tries <- tries[rowSums(tries[, 1:3, drop = FALSE]) == tries[, 4], , drop = FALSE]
    only_one <- apply(tries, 2, function(x) length(unique(x)) == 1)
    shown <- ifelse(hide, NA, value)
    found <- find_revealed(shown, hide, c(FALSE, FALSE, FALSE, TRUE))
    expect_identical(found, unname(hide & only_one), info = paste(shown, collapse = " "))
  }
})

test_that("None of the above is one of the parts", {
  x <- counts_of(100, NA, NA, total = 105)
  x$county[3] <- "None of the above"
  x$row_type[3] <- "none_of_above"
  expect_identical(suppressWarnings(slicer_masking(x))$can_work_out, 0L)

  x <- counts_of(100, 40, NA, total = 145)
  x$county[3] <- "None of the above"
  x$row_type[3] <- "none_of_above"
  expect_warning(result <- slicer_masking(x), "1 masked cell can be worked out.*None of the above")
  expect_identical(result$can_work_out, 0L)
})

test_that("blank cells, percentages and averages are not worked out", {
  blank <- counts_of(100, NA, 5, total = 108)
  blank[3, c("value", "value_raw")] <- list(NA, NA)
  expect_identical(which(find_revealed_cells(blank)), integer())
  percent <- counts_of(50, NA, total = 55)
  percent$value_raw <- c("50%", "10 or fewer", "55%")
  expect_silent(expect_identical(slicer_masking(percent)$can_work_out, NA_integer_))
  expect_silent(expect_identical(slicer_masking(counts_of(45.2, NA, total = 48.7))$can_work_out, NA_integer_))
})

test_that("masked cells that could not be checked are not reported as safe", {
  x <- counts_of(100, NA, total = 107)
  expect_silent(expect_identical(slicer_masking(x[1:2, ])$can_work_out, NA_integer_))
  expect_silent(expect_identical(slicer_masking(x[1, ])$can_work_out, 0L))
  expect_silent(expect_identical(slicer_masking(x[names(x) != "measure"])$can_work_out, NA_integer_))
  merged <- merge(x, data.frame(county = c("A", "B", "Total"), region = 1))
  expect_silent(expect_identical(slicer_masking(merged)$can_work_out, NA_integer_))
})

test_that("files are checked one at a time, and added columns are ignored", {
  x <- rbind(counts_of(100, NA, total = 107), counts_of(NA, NA, total = 15, file = "b.xlsx"))
  x$fips <- as.character(seq_len(nrow(x)))
  expect_warning(result <- slicer_masking(x), "1 masked cell can")
  expect_identical(result$can_work_out, c(1L, 0L))
  expect_warning(by_county <- slicer_masking(x, by = "county"))
  expect_identical(by_county$can_work_out, c(0L, 1L))
})

test_that("two slices are checked in both directions, and each cell counts once", {
  x <- expand.grid(sex = c("F", "M", "Total"), state = c("GA", "AL", "Total"), stringsAsFactors = FALSE)
  value <- c(NA, 20, 25, 30, 40, 70, 35, 60, 95)
  x <- tibble::tibble(
    source_file = "a.xlsx", measure = "Number of Patients", x,
    period_start = as.Date("2020-01-01"), period_end = as.Date("2020-12-31"), value = value,
    value_raw = as.character(value), masked = is.na(value),
    row_type = ifelse(x$sex == "Total" | x$state == "Total", "total", "category")
  )
  expect_warning(result <- slicer_masking(x), "F, GA (2020)", fixed = TRUE)
  expect_identical(result$can_work_out, 1L)
})

test_that("the warning shows no counts and is not cut off", {
  many <- do.call(rbind, lapply(1:60, function(i) {
    counts_of(4321, NA, total = 4328, file = paste0(i, ".xlsx")) |>
      transform(county = c("A", paste("A LONG COUNTY NAME", i), "Total"))
  }))
  shown <- expect_warning(slicer_masking(many), "60 masked cells")
  expect_lt(nchar(conditionMessage(shown)), 1000)
  expect_no_match(conditionMessage(shown), "432|\\b7\\b")
})

test_that("a missing label does not stop the check", {
  x <- counts_of(100, NA, total = 107)
  x$county[1] <- NA
  expect_warning(result <- slicer_masking(x), "1 masked cell can")
  expect_identical(result$can_work_out, 1L)
})

test_that("the warning names the file when two files reveal the same label", {
  x <- rbind(counts_of(3, 4, total = NA), counts_of(5, NA, total = NA, file = "b.xlsx"))
  x <- rbind(x, counts_of(2, 6, total = NA, file = "c.xlsx"), counts_of(100, NA, total = 107, file = "d.xlsx"))
  expect_warning(
    slicer_masking(x),
    "3 masked cells .*: Total \\(2020\\) in a.xlsx, Total \\(2020\\) in c.xlsx, B \\(2020\\)\\."
  )
})
