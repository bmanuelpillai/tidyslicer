test_that("a folder is read in full, and Total may repeat across files", {
  dir <- folder_of("batch_1", "batch_2")
  file.create(file.path(dir, "~$batch_1.xlsx"), file.path(dir, "notes.txt"))
  x <- read_slicer(dir, "test-only")
  expect_identical(nrow(x), 6L)
  expect_identical(sum(x$row_type == "total"), 2L)
  expect_identical(x, read_test("batch_1", "batch_2"))
})

test_that("each password is tried on each file", {
  files <- fixture("batch_1", "no_password")
  expect_identical(nrow(read_slicer(files, c("wrong", "test-only"))), 4L)
})

test_that("files with no password need none", {
  old <- Sys.getenv("SLICER_PASSWORD", NA)
  Sys.unsetenv("SLICER_PASSWORD")
  on.exit(if (is.na(old)) Sys.unsetenv("SLICER_PASSWORD") else Sys.setenv(SLICER_PASSWORD = old))
  expect_identical(read_slicer(fixture("no_password"))$value, 77)
  e <- expect_error(read_slicer(fixture("batch_1")), class = "tidyslicer_no_password")
  expect_match(conditionMessage(e), "batch_1.xlsx", fixed = TRUE)
  e <- expect_error(slicer_password(), class = "tidyslicer_no_password")
  expect_identical(conditionMessage(e), paste(
    "tidyslicer could not find your saved password. To save it:",
    "1. Type usethis::edit_r_environ() in the R console and press Enter. This opens a settings file. If R says there is no package called 'usethis', type install.packages(\"usethis\") first.",
    "2. Add this line, with your own password after the equals sign: SLICER_PASSWORD=your_password",
    "3. Save the file and restart R. In RStudio, choose Session > Restart R.",
    "If it still does not work, type ?slicer_password in the R console for help.",
    sep = "\n"
  ))
  Sys.setenv(SLICER_PASSWORD = "test-only")
  expect_identical(nrow(read_slicer(fixture("batch_1"))), 3L)
})

test_that("the saved password is returned but not printed", {
  old <- Sys.getenv("SLICER_PASSWORD", NA)
  on.exit(if (is.na(old)) Sys.unsetenv("SLICER_PASSWORD") else Sys.setenv(SLICER_PASSWORD = old))
  Sys.setenv(SLICER_PASSWORD = "test-only")
  expect_invisible(slicer_password())
  expect_identical(slicer_password(), "test-only")
})

test_that("a wrong password stops without showing it", {
  # tryCatch(), because expect_error() adds a backtrace that quotes this call
  e <- tryCatch(read_slicer(fixture("batch_1"), password = "hunter2"), error = identity)
  expect_s3_class(e, "tidyslicer_wrong_password")
  expect_match(conditionMessage(e), "batch_1.xlsx", fixed = TRUE)
  expect_false(any(grepl("hunter2", c(conditionMessage(e), capture.output(print(e), str(e))))))
})

test_that("the unlocked copy is deleted after reading", {
  before <- list.files(tempdir(), recursive = TRUE)
  read_test("batch_1")
  try(read_slicer(fixture("batch_1"), "wrong"), silent = TRUE)
  expect_identical(list.files(tempdir(), recursive = TRUE), before)
})

test_that("files that are not exports stop", {
  empty <- tempfile("empty")
  dir.create(empty)
  expect_error(read_test("not_a_workbook"), class = "tidyslicer_not_an_export")
  expect_error(read_slicer(readxl::readxl_example("datasets.xlsx")), class = "tidyslicer_error")
  expect_error(read_slicer(readxl::readxl_example("deaths.xlsx")), class = "tidyslicer_error")
  expect_error(read_slicer("nowhere.xlsx"), class = "tidyslicer_not_an_export")
  expect_error(read_slicer(empty), class = "tidyslicer_not_an_export")
  no_header <- data.frame(row = 1:2, col = 1, type = "string", value = c("Name", "Ann"), number = NA_real_)
  expect_error(parse_header(no_header), class = "tidyslicer_not_an_export")
})

test_that("a folder that R may not open is not reported as empty", {
  skip_on_os("windows")
  blocked <- folder_of("batch_1")
  Sys.chmod(blocked, "000")
  on.exit(Sys.chmod(blocked, "755"))
  skip_if(length(list.files(blocked)) > 0, "This user can open every folder")
  e <- expect_error(read_slicer(blocked, "test-only"), class = "tidyslicer_not_an_export")
  expect_match(conditionMessage(e), blocked, fixed = TRUE)
  expect_match(conditionMessage(e), "Privacy & Security", fixed = TRUE)
  expect_no_match(conditionMessage(e), "no .xlsx files", fixed = TRUE)
})

test_that("a file that R may not open is named", {
  skip_on_os("windows")
  dir <- folder_of("batch_1", "batch_2")
  blocked <- file.path(dir, "batch_1.xlsx")
  Sys.chmod(blocked, "000")
  on.exit(Sys.chmod(blocked, "644"))
  skip_if(file.access(blocked, 4) == 0, "This user can open every file")
  e <- expect_error(read_slicer(dir, "test-only"), class = "tidyslicer_cannot_open")
  expect_match(conditionMessage(e), "1 of 2 files", fixed = TRUE)
  expect_match(conditionMessage(e), "batch_1.xlsx", fixed = TRUE)
  expect_match(conditionMessage(e), "Privacy & Security", fixed = TRUE)
})

test_that("an unexpected cell is located but not shown", {
  e <- expect_error(read_test("bad_cell"), class = "tidyslicer_bad_cell")
  expect_match(conditionMessage(e), "bad_cell.xlsx", fixed = TRUE)
  expect_match(conditionMessage(e), "B14", fixed = TRUE)
  expect_no_match(conditionMessage(e), "secret-ish", fixed = TRUE)
})

test_that("every failed file is named, with every reason's class", {
  e <- expect_error(read_test("batch_1", "bad_cell", "unknown_layout"), class = "tidyslicer_bad_cell")
  expect_s3_class(e, "tidyslicer_unknown_layout")
  expect_match(conditionMessage(e), "2 of 3")
  expect_match(conditionMessage(e), "bad_cell.xlsx", fixed = TRUE)
  expect_match(conditionMessage(e), "unknown_layout.xlsx", fixed = TRUE)
})

test_that("long messages keep their advice", {
  # R cuts an error message off at 1,000 characters.
  dir <- tempfile("exports")
  dir.create(dir)
  bad <- c("bad_cell", "unknown_layout", "not_a_workbook")
  for (f in bad) file.copy(fixture(f), file.path(dir, paste0("a_fairly_long_name_", f, "_", 1:20, ".xlsx")))
  text <- conditionMessage(expect_error(read_slicer(dir, "test-only"), class = "tidyslicer_error"))
  expect_lt(nchar(text), 1000)
  expect_match(text, "60 of 60")
  expect_match(text, "and 15 more", fixed = TRUE)
  expect_match(text, "Fix these first", fixed = TRUE)
})

test_that("files with the same slices in a different order combine", {
  x <- read_test("two_slices", "two_slices_swapped")
  swapped <- x[x$source_file == "two_slices_swapped.xlsx", ]
  expect_identical(swapped$state_of_residence, c("Florida", "Florida"))
  expect_identical(swapped$patient_legal_sex, c("Female", "Male"))
  expect_identical(swapped$value, c(15, 25))
  expect_named(x, names(read_test("two_slices")))
})

test_that("files with different slices stop", {
  e <- expect_error(read_test("batch_1", "slice_by_year"), class = "tidyslicer_different_slices")
  expect_match(conditionMessage(e), "slice_by_year.xlsx", fixed = TRUE)
})

test_that("two files with the same name stop", {
  files <- file.path(c(folder_of("batch_1"), folder_of("batch_1")), "batch_1.xlsx")
  for (read in list(read_slicer, slicer_info)) {
    e <- expect_error(read(files, "test-only"), class = "tidyslicer_same_file_name")
    expect_match(conditionMessage(e), "have the same name: batch_1.xlsx", fixed = TRUE)
  }
})

test_that("rows repeated across files stop", {
  dir <- folder_of("batch_1", "batch_2")
  file.copy(fixture("batch_1"), file.path(dir, "copy.xlsx"))
  e <- expect_error(read_slicer(dir, "test-only"), class = "tidyslicer_repeated_rows")
  expect_match(conditionMessage(e), "^1 row")
  expect_match(conditionMessage(e), "batch_1.xlsx, copy.xlsx", fixed = TRUE)
  expect_no_match(conditionMessage(e), "batch_2.xlsx", fixed = TRUE)
})

test_that("a folder with a name like a workbook is not read as one", {
  dir <- folder_of("batch_1")
  dir.create(file.path(dir, "old.xlsx"))
  expect_identical(read_slicer(dir, "test-only"), read_test("batch_1"))
})

test_that("a damaged locked file is not reported as a wrong password", {
  bytes <- readBin(fixture("batch_1"), "raw", file.size(fixture("batch_1")))
  damaged <- tempfile(fileext = ".xlsx")
  writeBin(utils::head(bytes, length(bytes) * 0.6), damaged)
  e <- expect_error(read_slicer(damaged, "test-only"), class = "tidyslicer_cannot_open")
  expect_no_match(conditionMessage(e), "test-only", fixed = TRUE)
})

test_that("a mistake inside tidyslicer is not reported as a wrong password", {
  local_mocked_bindings(cell_text = function(x) stop("a mistake"))
  expect_error(read_test("batch_1"), "a mistake")
})

test_that("messages stay under 1,000 characters however long the names are", {
  shown_length <- function(message) nchar(paste0("Error: ", message))
  long_names <- paste0(strrep("long name ", 9), 1:30, ".xlsx")

  failures <- lapply(paste(1:30, strrep("reason ", 80)), function(reason) {
    structure(class = c("tidyslicer_bad_cell", "tidyslicer_error", "error", "condition"), list(message = reason, call = NULL))
  })
  e <- expect_error(stop_if_any_failed(long_names, failures))
  expect_lt(shown_length(conditionMessage(e)), 1000)
  expect_match(conditionMessage(e), "Other files have 29 more kinds of problem", fixed = TRUE)

  tables <- lapply(1:30, function(i) {
    table <- tibble::tibble(source_file = long_names[i], slice = "A")
    names(table)[2] <- paste0("a_long_name_for_a_slice_", i)
    table
  })
  e <- expect_error(stop_if_slices_differ(tables), class = "tidyslicer_different_slices")
  expect_lt(shown_length(conditionMessage(e)), 1000)

  e <- expect_error(split_county(stats::setNames(data.frame(as.list(1:30)), long_names)))
  expect_lt(shown_length(conditionMessage(e)), 1000)
})
