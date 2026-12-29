# The only place a workbook is opened, so the reader can be swapped later
#
# TODO: switch to zuxlsx once it is on CRAN; see issue #1. readxl unlocks a file
# by writing an unlocked copy to R's temporary folder and deleting it after
# reading, and it returns Excel error cells such as #N/A as blanks.
read_cells <- function(path, password = NULL) {
  sheets <- tryCatch(readxl::excel_sheets(path, password = password), error = stop_cannot_open)
  if (length(sheets) != 1) {
    abort(
      "tidyslicer_unknown_layout", "The file has ", length(sheets), " sheets, but a ",
      "Slicer Dicer export has one.\nTo fix it, export it again."
    )
  }
  sheet <- tryCatch(readxl::read_xlsx(
    path,
    sheet = 1, password = password,
    # Anchored at A1, so row and column numbers match Excel's
    range = readxl::cell_limits(c(1, 1), c(NA, NA)),
    col_names = FALSE, col_types = "list", na = character(), trim_ws = FALSE,
    progress = FALSE, .name_repair = "minimal"
  ), error = stop_cannot_open)
  contents <- do.call(c, unname(as.list(sheet)))
  cells <- data.frame(
    row = rep(seq_len(nrow(sheet)), times = ncol(sheet)),
    col = rep(seq_len(ncol(sheet)), each = nrow(sheet)),
    type = vapply(contents, cell_type, ""),
    value = vapply(contents, cell_text, ""),
    number = vapply(contents, cell_number, 0)
  )
  is_filled <- !is.na(cells$value) & nzchar(trimws(cells$value))
  cells[is_filled, ]
}

# readxl gives every error the same class, so only the wording shows whether the
# password was wrong.
stop_cannot_open <- function(e) {
  if (grepl("decryption failed", squish(conditionMessage(e)), fixed = TRUE)) {
    abort("tidyslicer_wrong_password", "The password did not open this file.")
  }
  abort(
    "tidyslicer_cannot_open", "R could not open this file, and the password does not ",
    "seem to be the problem.\nTo fix it, restart R and try again. In RStudio, choose ",
    "Session > Restart R. If that does not help, the file may be damaged, so export it again."
  )
}

cell_type <- function(x) {
  if (is.numeric(x)) return("number")
  if (is.character(x)) return("string")
  if (inherits(x, "POSIXct")) return("date")
  "boolean"
}

cell_text <- function(x) {
  if (is.numeric(x)) return(sprintf("%.15g", x))
  if (inherits(x, "POSIXct")) return(format(x, "%m/%d/%Y"))
  as.character(x)
}

cell_number <- function(x) {
  if (is.numeric(x)) return(as.double(x))
  NA_real_
}
