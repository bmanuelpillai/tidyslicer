# The same export under two names stands in for two exports with different filters
two_copies <- function(..., name = "one_slice") {
  dir <- tempfile("groups")
  dir.create(dir)
  copies <- file.path(dir, c(...))
  dir.create(dirname(copies[1]), showWarnings = FALSE)
  file.copy(rep(fixture(name), length(copies)), copies)
  copies
}

test_that("named files get a group column", {
  files <- two_copies("a.xlsx", "b.xlsx")
  x <- read_slicer(c(women = files[1], men = files[2]), "test-only")
  plain <- read_slicer(files[1], "test-only")
  expect_identical(names(x), append(names(plain), "group", after = 2))
  expect_identical(x$group, rep(c("women", "men"), each = nrow(plain)))
  expect_identical(x[x$group == "women", names(plain)], plain)
})

test_that("every file in a named folder gets the folder's name", {
  batches <- folder_of(c("batch_1"))
  file.copy(fixture("batch_2"), batches)
  x <- read_slicer(c(everyone = batches), "test-only")
  expect_identical(unique(x$source_file), c("batch_1.xlsx", "batch_2.xlsx"))
  expect_identical(unique(x$group), "everyone")
})

test_that("several files can share a name, but not repeat rows", {
  batches <- c(all = fixture("batch_1"), all = fixture("batch_2"))
  expect_identical(unique(read_slicer(batches, "test-only")$group), "all")
  files <- two_copies("a.xlsx", "b.xlsx")
  expect_error(
    read_slicer(c(all = files[1], all = files[2]), "test-only"),
    "give them different names", class = "tidyslicer_repeated_rows"
  )
})

test_that("names that rbind() also uses are safe", {
  files <- two_copies("a.xlsx", "b.xlsx")
  names(files) <- c("make.row.names", "deparse.level")
  expect_identical(unique(read_slicer(files, "test-only")$group), names(files))
  expect_identical(slicer_info(files, "test-only"), slicer_info(unname(files), "test-only"))
})

test_that("read_slicer stops when names are missing or taken", {
  files <- two_copies("a.xlsx", "b.xlsx")
  for (bad in list(c("women", ""), c("women", " "), c("women", NA), c("", ""))) {
    expect_error(read_slicer(stats::setNames(files, bad), "test-only"), "give every file a name")
  }
  taken <- tibble::tibble(source_file = "a.xlsx", measure = "Patients", group = "x")
  expect_error(add_group(taken, "women"), "already has a slice", class = "tidyslicer_unknown_layout")
})

test_that("compare_exports refuses named files", {
  file <- c(women = fixture("masked"))
  expect_error(compare_exports(file, fixture("masked"), "test-only"), "one group at a time")
})

test_that("plot_slicer works with one group after a message says to keep one", {
  skip_if_not_installed("ggplot2")
  files <- two_copies("a.xlsx", "b.xlsx", name = "two_slices")
  counts <- read_slicer(c(women = files[1], men = files[2]), "test-only")
  expect_error(plot_slicer(counts), "counts$group == \"women\"", fixed = TRUE)
  expect_s3_class(plot_slicer(counts[counts$group == "women", ]), "ggplot")
  expect_error(plot_slicer(counts[counts$group == "typo", ]), "nothing to draw")
})

test_that("plot_slicer draws groups beside one slice", {
  skip_if_not_installed("ggplot2")
  files <- two_copies("a.xlsx", "b.xlsx")
  counts <- read_slicer(c(women = files[1], men = files[2]), "test-only")
  expect_s3_class(plot_slicer(counts), "ggplot")
})
