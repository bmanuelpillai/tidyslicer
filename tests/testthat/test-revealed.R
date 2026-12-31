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
expect_unchecked <- function(data) {
  expect_warning(result <- slicer_masking(data), "1 masked cell could not be checked")
  expect_identical(result$can_work_out, NA_integer_)
}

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
  expect_unchecked(percent)
  expect_unchecked(counts_of(45.2, NA, total = 48.7))
  average <- counts_of(45, NA, total = 48)
  average$measure <- "Average Patient Age in Years"
  expect_unchecked(average)
})

test_that("masked cells that could not be checked are not reported as safe", {
  x <- counts_of(100, NA, total = 107)
  expect_unchecked(x[1:2, ])
  expect_silent(expect_identical(slicer_masking(x[1, ])$can_work_out, 0L))
  expect_unchecked(x[names(x) != "measure"])
  merged <- merge(x, data.frame(county = c("A", "B", "Total"), region = 1))
  expect_unchecked(merged)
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

# Made from a full table of counts, with its totals. Counts of 10 or fewer can be masked.
two_way_table <- function(counts, hide) {
  full <- rbind(cbind(counts, rowSums(counts)), c(colSums(counts), sum(counts)))
  sexes <- c(paste0("s", seq_len(nrow(counts))), "Total")
  states <- c(paste0("p", seq_len(ncol(counts))), "Total")
  value <- replace(as.vector(full), as.vector(hide & full <= 10), NA)
  labels <- expand.grid(sex = sexes, state = states, stringsAsFactors = FALSE)
  tibble::tibble(
    source_file = "a.xlsx", measure = "Number of Patients", labels,
    period_start = as.Date("2020-01-01"), period_end = as.Date("2020-12-31"), value = value,
    value_raw = ifelse(is.na(value), "10 or fewer", value), masked = is.na(value),
    row_type = ifelse(labels$sex == "Total" | labels$state == "Total", "total", "category")
  )
}

test_that("a count that can be found only after working out another is reported", {
  counts <- matrix(c(5, 8, 20, 40, 30, 7), nrow = 2)
  hide <- matrix(FALSE, 3, 4)
  hide[cbind(c(1, 2, 2), c(1, 1, 3))] <- TRUE
  expect_warning(result <- slicer_masking(two_way_table(counts, hide)), "3 masked cells can")
  expect_identical(result$can_work_out, 3L)
})

test_that("every count reported in a two-way table has only one possible value", {
  for (i in 1:60) {
    counts <- matrix(sample(c(0:10, 15, 30), 4, replace = TRUE), nrow = 2)
    hide <- matrix(sample(c(TRUE, FALSE), 9, replace = TRUE), 3, 3)
    x <- two_way_table(counts, hide)
    full <- rbind(cbind(counts, rowSums(counts)), c(colSums(counts), sum(counts)))
    parts <- x$row_type == "category"
    options <- lapply(which(parts), function(row) if (x$masked[row]) 0:10 else x$value[row])
    tries <- as.matrix(do.call(expand.grid, options))
    sums <- cbind(
      tries[, 1:2, drop = FALSE], tries[, 1] + tries[, 2],
      tries[, 3:4, drop = FALSE], tries[, 3] + tries[, 4],
      tries[, 1] + tries[, 3], tries[, 2] + tries[, 4], rowSums(tries)
    )
    fits <- apply(sums, 1, function(row) all(ifelse(x$masked, row <= 10, row == x$value)))
    only_one <- apply(sums[fits, , drop = FALSE], 2, function(column) length(unique(column)) == 1)
    reported <- find_revealed_cells(x) %in% TRUE
    expect_true(all(only_one[reported]), info = paste(x$value_raw, collapse = " "))
    expect_true(all(x$masked[reported]))
  }
})

test_that("a cell that is not known to be masked or not leaves its total unchecked", {
  x <- counts_of(100, NA, total = 107)
  x$masked[2] <- NA
  expect_silent(result <- slicer_masking(x))
  expect_identical(result$can_work_out, 0L)
  expect_identical(result$masked, 0L)
  expect_identical(result$blank, 1L)
})
