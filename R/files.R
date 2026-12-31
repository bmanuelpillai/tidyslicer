read_each <- function(path, password, fun) {
  check_password(password)
  files <- find_files(path)
  results <- lapply(files, read_file, password = password, fun = fun)
  stop_if_any_failed(files, results)
  results
}

check_password <- function(password) {
  if (is.null(password)) return(invisible())
  if (!is.character(password) || !length(password) || anyNA(password)) {
    stop("`password` must be text inside quotes. To use your saved password, leave it out.", call. = FALSE)
  }
}

find_files <- function(path) {
  if (!is.character(path) || !length(path) || anyNA(path)) {
    stop(
      "`path` must be the name of a file or folder, inside quotes, such as \"my_exports\".",
      call. = FALSE
    )
  }
  not_found <- path[!file.exists(path)]
  if (length(not_found)) {
    abort(
      "tidyslicer_not_an_export", "R could not find: ", shorten_list(not_found),
      "\nTo fix it, check the spelling. To see which folder R is looking in, type ",
      "getwd() in the R console. To pick a file by clicking instead, use ",
      "file.choose() in place of the file name, without quotes."
    )
  }
  files <- unlist(lapply(path, list_exports))
  check_file_names_differ(files)
  files
}

# `source_file` holds only the file's name, so files with the same name would look
# like one file.
check_file_names_differ <- function(files) {
  file_names <- basename(files)
  repeated <- unique(file_names[duplicated(file_names)])
  if (!length(repeated)) return(invisible())
  abort(
    "tidyslicer_same_file_name", "Two or more files have the same name: ",
    shorten_list(repeated), ". Their rows could not be told apart.\nTo fix it, rename one ",
    "of them, or read them one at a time."
  )
}

list_exports <- function(path) {
  if (!dir.exists(path)) return(path)
  check_folder_opens(path)
  workbooks <- list.files(path, pattern = "\\.xlsx$", full.names = TRUE, ignore.case = TRUE)
  # Excel makes a "~$" file beside each workbook that is open.
  exports <- workbooks[!startsWith(basename(workbooks), "~$") & !dir.exists(workbooks)]
  if (!length(exports)) {
    abort(
      "tidyslicer_not_an_export", "There are no .xlsx files in this folder: ", path,
      "\nTo fix it, check that your exports are directly in this folder, not in a ",
      "folder inside it."
    )
  }
  exports
}

# R lists nothing for a folder that it is not allowed to open, but lists "." and ".." for
# an empty one. Macs do not let RStudio open the Downloads folder without permission.
check_folder_opens <- function(path) {
  if (length(list.files(path, all.files = TRUE))) return(invisible())
  abort(
    "tidyslicer_not_an_export", "R cannot see anything in this folder: ", path,
    "\nYour computer may be stopping R from opening it.\nTo fix it on a Mac:\n",
    "1. Open System Settings > Privacy & Security > Files and Folders.\n",
    "2. Find RStudio, and turn on the folder that your exports are in, such as Downloads.\n",
    "3. Quit RStudio, open it again, and run your code again.\n",
    "On any computer, you can also move your exports to another folder, such as the one ",
    "that holds your R script."
  )
}

read_file <- function(file, password, fun) {
  tryCatch({
    cells <- open_export(file, password)
    header <- parse_header(cells)
    fun(cells, header, basename(file))
  }, tidyslicer_error = function(e) e)
}

open_export <- function(path, password) {
  if (is_locked(path)) return(open_locked(path, password))
  tryCatch(read_cells(path), tidyslicer_cannot_open = function(e) {
    abort(
      "tidyslicer_not_an_export", "This file could not be opened as an Excel workbook.\n",
      "To fix it, check that it is an .xlsx file from Slicer Dicer. If it is, it may be ",
      "damaged, so export it again."
    )
  })
}

open_locked <- function(path, password) {
  if (is.null(password)) password <- slicer_password()
  for (one_password in password) {
    cells <- tryCatch(
      read_cells(path, one_password),
      tidyslicer_wrong_password = function(e) NULL
    )
    if (!is.null(cells)) return(cells)
  }
  abort(
    "tidyslicer_wrong_password", "The password did not open this file. To fix it:\n",
    "1. Check which password was chosen when this file was exported. It may not be the ",
    "same as for your other files.\n",
    "2. To check your saved password, type usethis::edit_r_environ() in the R console ",
    "and press Enter. If R says there is no package called 'usethis', type ",
    "install.packages(\"usethis\") first.\n",
    "3. If you change it, save the file and restart R. In RStudio, choose Session > ",
    "Restart R.\n",
    "4. If the password is right, the file may be damaged, so export it again."
  )
}

# A locked workbook is an OLE2 file with a stream called EncryptedPackage, whose
# name is stored with a zero byte after each letter.
is_locked <- function(path) {
  bytes <- readBin(path, "raw", file.size(path))
  ole2_start <- as.raw(c(0xd0, 0xcf, 0x11, 0xe0, 0xa1, 0xb1, 0x1a, 0xe1))
  is_ole2 <- identical(utils::head(bytes, 8), ole2_start)
  stream_name <- iconv("EncryptedPackage", to = "UTF-16LE", toRaw = TRUE)[[1]]
  has_stream <- length(grepRaw(stream_name, bytes, fixed = TRUE)) > 0
  is_ole2 && has_stream
}

stop_if_any_failed <- function(files, results) {
  failed <- vapply(results, inherits, NA, what = "tidyslicer_error")
  if (!any(failed)) return(invisible())
  errors <- results[failed]
  failed_files <- basename(files[failed])

  reasons <- vapply(errors, conditionMessage, "")
  paragraphs <- character()
  for (reason in unique(reasons)) {
    same_reason <- shorten_list(failed_files[reasons == reason])
    paragraphs <- c(paragraphs, paste0("\n\n", same_reason, ":\n", reason))
  }
  intro <- paste0(
    "tidyslicer could not read ", length(errors), " of ", length(files),
    ngettext(length(files), " file", " files"), ", so it stopped and returned nothing."
  )
  error_classes <- unique(vapply(errors, function(e) class(e)[1], ""))
  abort(error_classes, intro, join_paragraphs(paragraphs, max_characters - nchar(intro)))
}

join_paragraphs <- function(paragraphs, room) {
  if (sum(nchar(paragraphs)) <= room) return(paste(paragraphs, collapse = ""))
  room_for_note <- 130
  shown <- keep_what_fits(paragraphs, room - room_for_note)
  n_hidden <- length(paragraphs) - length(shown)
  if (!n_hidden) return(shown)
  paste0(
    paste(shown, collapse = ""), "\n\nOther files have ", n_hidden, " more ",
    ngettext(n_hidden, "kind", "kinds"),
    " of problem. Fix these first, then run it again to see the rest."
  )
}
