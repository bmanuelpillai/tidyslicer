#' Get the saved Slicer Dicer password
#'
#' Reads the `SLICER_PASSWORD` environment variable. Save the password once in
#' your `.Renviron` file and [read_slicer()] will find it.
#'
#' R reads only one `.Renviron` file. If a project has its own, R ignores the one
#' in your home folder while you work in that project, so add the line there too
#' and keep that file out of version control.
#'
#' Avoid typing the password into a script or printing it, where others could see
#' it.
#'
#' @return The password, as text. It is not shown in the console, so that others do
#'   not see it by accident.
#' @export
#' @examples
#' \dontrun{
#' # Add this line to .Renviron, then restart R:
#' # SLICER_PASSWORD=your_password
#' usethis::edit_r_environ()
#' }
slicer_password <- function() {
  password <- Sys.getenv("SLICER_PASSWORD")
  if (!nzchar(password)) {
    abort(
      "tidyslicer_no_password",
      "tidyslicer could not find your saved password. To save it:\n",
      "1. Type usethis::edit_r_environ() in the R console and press Enter. This opens a ",
      "settings file. If R says there is no package called 'usethis', type ",
      "install.packages(\"usethis\") first.\n",
      "2. Add this line, with your own password after the equals sign: ",
      "SLICER_PASSWORD=your_password\n",
      "3. Save the file and restart R. In RStudio, choose Session > Restart R.\n",
      "If it still does not work, type ?slicer_password in the R console for help."
    )
  }
  invisible(password)
}
