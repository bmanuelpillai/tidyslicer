fixture <- function(...) test_path("fixtures", paste0(c(...), ".xlsx"))
# Some test files have dates outside their Session Date Range, which gives a message
read_test <- function(...) suppressMessages(read_slicer(fixture(...), password = "test-only"))

# Runs code with only these passwords saved, and puts back the developer's own afterwards
with_saved_passwords <- function(passwords, code) {
  clear <- function() {
    names <- names(Sys.getenv())
    Sys.unsetenv(names[startsWith(names, "SLICER_PASSWORD")])
  }
  save <- function(x) if (length(x)) do.call(Sys.setenv, as.list(x))
  settings <- unclass(Sys.getenv())
  own <- settings[startsWith(names(settings), "SLICER_PASSWORD")]
  on.exit({
    clear()
    save(own)
  })
  clear()
  save(passwords)
  code
}

# R deletes temporary folders when it closes, so tests need no cleanup.
folder_of <- function(...) {
  dir <- tempfile("exports")
  dir.create(dir)
  file.copy(fixture(...), dir)
  dir
}

expected <- function(file, measure, slices, start, end, value, value_raw,
                     masked = FALSE, row_type = "category") {
  tibble::as_tibble(c(
    list(source_file = paste0(file, ".xlsx"), measure = measure), slices,
    list(
      period_start = as.Date(start), period_end = as.Date(end), value = value,
      value_raw = value_raw, masked = masked, row_type = row_type
    )
  ))
}
