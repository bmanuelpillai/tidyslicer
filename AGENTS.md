# Notes for coding agents

tidyslicer is a small R package that reads password-protected Excel exports from
Slicer Dicer and returns one tidy table, with one row per cell.

## Who uses it

Researchers who know their data well. Assume they:

- may not use R or the command line often;
- mostly use RStudio, copying short examples into a script or the R console;
- get help by pasting a message into an AI chat, not by using a coding agent.

So:

- Write errors, help pages and the README in plain words. Avoid programming terms,
  or explain them.
- An error says what went wrong, then "To fix it" with steps the user can do in
  Excel, Slicer Dicer or the R console. Never send users to a terminal.
- Write steps for RStudio first, and say where to click or type, such as "In RStudio,
  choose Session > Restart R". The package itself must still work outside RStudio.
- A message must make sense on its own when pasted into a chat. Name the file, and
  the row or cell.
- Keep each message under 1,000 characters, because R cuts off the rest.
- Keep the main use to one line: `read_slicer("my_exports")`.

## Rules that protect data

- Never commit a real export, a password, or anything taken from a real export.
  Test files are made up and use the password `test-only`.
- Never print cell values or passwords from a real export. Report counts and cell
  locations only. Error messages follow the same rule.
- Never ask for a password in chat. Users save it as `SLICER_PASSWORD` in
  `.Renviron`, and any others as `SLICER_PASSWORD_2` and so on.

## Rules that protect results

A wrong number is worse than an error.

- If a file does not fit a known layout, stop. Never return part of a table.
- Never turn a masked count (`10 or fewer`, meaning 0 to 10) into a number. It is a
  missing `value` with `masked = TRUE`.
- Blank cells are missing too, but `masked` is `FALSE`. Exports do not say why a cell
  is blank.
- Never average, add up or drop repeated rows.
- A chart never draws a masked or blank cell as a number, or joins a line across one.
  It says how many cells are masked or blank, and which categories are left out.
- Never guess a county or state. List the names that do not match. A name that is both
  a county and a city is matched to the county, and tidyslicer says so.
- Never hard-code row numbers, years, county names or numbers of columns.
- Only blank years and quarters are filled from the row above, and only when another label
  follows them. A quarter is never filled into a new year. Never fill anything else.

## What exports look like

- One sheet: details at the top, then two blank rows, then the table. An optional
  Session ID moves the table down a row.
- Percentages are text such as `93.25%`. Counts are numbers.
- The header and the table can word the same measure differently. Do not require
  them to match.
- Dates can be split by year or quarter only. Stop on any other split, but not on
  slices with similar names, such as "Month of Birth".
- `?read_slicer` lists the supported layouts. Quarters across the top are not
  supported.

## Where things are

| File | What it does |
| --- | --- |
| `R/files.R` | Finds and opens files, tries passwords, combines errors |
| `R/read_cells.R` | The only place a workbook is opened |
| `R/parse.R` | Turns cells into a header and a tidy table |
| `R/conditions.R` | Makes the errors |
| `R/read_slicer.R`, `R/slicer_info.R`, `R/slicer_masking.R`, `R/slicer_password.R`, `R/split_county.R`, `R/plot_slicer.R`, `R/add_fips.R`, `R/add_population.R`, `R/add_rate.R`, `R/compare_exports.R` | The functions users call |
| `R/plot_map.R` | Draws the map for `plot_slicer()` |
| `data-raw/make_test_files.py` | Makes every test file |

## Making changes

- Planned work is in the repository's GitHub issues, not in a notes file.
- Errors about files, passwords and tables use `abort()` with a `tidyslicer_` class,
  not `stop()`. The class lets every failed file be reported together, and leaving
  out the call keeps typed passwords from being shown.
- Keep required packages to readxl (1.6.0 or later, for passwords) and tibble. utils and
  grDevices are also listed in `DESCRIPTION`, but they come with R. ggplot2, usmapdata and
  tidycensus are optional. Only `plot_slicer()`, `add_fips()` and `add_population()` use them.
- Tests never download census data. They replace tidycensus's functions with made-up tables.
- Run `devtools::test()`. Run `devtools::document()` after changing help comments.
- `tests/testthat/_snaps/baseline.md` records current results and messages. Read every
  difference before accepting it. A changed number is a bug until shown otherwise.
- To add a test file, add it to `data-raw/make_test_files.py` and to the list of
  allowed files in `.pre-commit-config.yaml`. Re-running the script rewrites every
  locked file, so keep only the new one.
