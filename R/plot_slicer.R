#' Make a chart from a table of exports
#'
#' Chooses a chart that suits the table, or draws the type you ask for. Needs the
#' ggplot2 package.
#'
#' @section Types of chart:
#' * `"line"`: lines over time, with a small chart for each category. If there are two
#'   slices, the one with fewer categories is shown by color when it has three or
#'   fewer. Otherwise each pair of categories gets its own chart.
#' * `"bar"`: bars, with a separate chart for each period. If there is only one period
#'   and there are two slices, the slice with fewer categories is split into separate
#'   charts.
#' * `"heatmap"`: a grid in which darker cells have larger values. It has a row for each
#'   category and a column for each period. If there is only one period, the columns are
#'   the slice with fewer categories. This suits many categories over many periods.
#' * `"auto"`: lines if there are several periods, and bars if there is one.
#' * `"map"`: a map of counties or states, with a separate map for each period and for
#'   each category of a second slice. It needs the usmapdata package. A county map shows
#'   every county of the states in your table. States need their full names. See
#'   [add_fips()] for how names are matched.
#'
#' Categories keep the order they have in the export.
#'
#' @section Masked and blank cells:
#' Masked cells are marked "10 or fewer" and are never drawn as a number. The mark is a
#' hollow circle on the bottom edge of a line chart, or on a gray cell in a heatmap. On a
#' map, masked areas are gray. Blank cells are left empty, and lines do not cross a
#' masked, blank or absent period.
#' The note under the chart counts both.
#'
#' "Total" and "None of the above" are left out.
#'
#' @section Rates and other numbers:
#' The chart shows the `value` column, which is the count or percentage in the export. To show
#' another column of numbers, such as a rate from [add_rate()], name it in `show`.
#'
#' A cell with a masked count is marked "Masked" and never gets a number, even if the column has
#' one, as `rate_max` does. A cell can also have no number for other reasons, such as a rate
#' with no matching row. The note under the chart counts both.
#'
#' The title is the measure and the name of the column. To say more, add your own title:
#' `plot_slicer(rates, show = "rate") + ggplot2::labs(title = "Flu per 1,000 patients")`.
#'
#' @section Reading the scale:
#' Bars, counts and columns named in `show` start at zero. Lines, heatmaps and maps of
#' percentages from an export do not, so check the numbers on the scale before you judge how
#' large a change is.
#'
#' @param data A table from [read_slicer()] with one measure.
#' @param type `"auto"`, `"line"`, `"bar"`, `"heatmap"` or `"map"`.
#' @param max_categories The most categories to show, except on a map. If there are more, the ones with
#'   the largest values are shown, and the note under the chart says so.
#' @param colors Colors to use in place of the blue ones, such as
#'   `c("lightyellow", "darkred")` or `c("#fee8c8", "#b30000")`. Maps and heatmaps need two
#'   or more, from low to high. Lines need one for each group, and bars need one. Masked
#'   cells stay gray, so choose colors that are not gray.
#' @param breaks For maps and heatmaps, the numbers where a new color starts. For example,
#'   `c(80, 90, 95)` gives four colors: under 80, 80 to under 90, 90 to under 95, and 95 or
#'   more. Leave it out for colors that change gradually.
#' @param show The name of the column of numbers to show, inside quotes, such as `"rate"`.
#'   Leave it out to show the counts or percentages from the export.
#'
#' @return A ggplot2 chart, which you can change with ggplot2. To save it, give it a name
#'   first: `chart <- plot_slicer(counts)`, and then
#'   `ggplot2::ggsave("my_chart.png", chart)`.
#' @export
#' @examplesIf requireNamespace("ggplot2", quietly = TRUE)
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' counts <- read_slicer(folder, password = "test-only")
#' plot_slicer(counts)
#' plot_slicer(counts, type = "heatmap")
#'
#' # One year only
#' plot_slicer(counts[counts$period_start == as.Date("2020-01-01"), ])
#'
#' # A number you worked out, such as the share of each year's total
#' totals <- counts[counts$row_type == "total", ]
#' counts$share <- 100 * counts$value /
#'   totals$value[match(counts$period_start, totals$period_start)]
#' plot_slicer(counts, show = "share")
plot_slicer <- function(data, type = "auto", max_categories = 20, colors = NULL,
                        breaks = NULL, show = NULL) {
  check_package("ggplot2", "Charts need")
  check_chart_type(type)
  check_max_categories(max_categories)
  check_colors(colors)
  check_breaks(breaks)
  check_show(show)
  slices <- find_plot_slices(data)
  counts <- prepare_cells(data, slices)
  if (is.null(show) || show == "value") {
    return(draw_chart(counts, slices, data, type, max_categories, colors, breaks, count_words))
  }
  cells <- use_column(counts, show)
  chart <- draw_chart(cells, slices, data, type, max_categories, colors, breaks, number_words)
  warn_masked_numbers(counts, show)
  chart + ggplot2::labs(title = paste0(cells$measure[1], ": ", show))
}

draw_chart <- function(cells, slices, data, type, max_categories, colors, breaks, words) {
  if (type == "map") return(draw_map(cells, slices, data, colors, breaks, words))
  has_periods <- length(unique(cells$period_start)) > 1
  if (type == "auto") type <- if (has_periods) "line" else "bar"
  if (type == "line" && !has_periods) stop_one_period()
  if (type != "heatmap" && !is.null(breaks)) stop_no_breaks(type)

  sides <- choose_sides(cells, slices, type, has_periods)
  shown <- keep_largest(sides, max_categories)
  notes <- describe_chart(shown, sides, data, words)
  chart <- switch(
    type,
    line = draw_lines(shown, find_periods(cells), colors, words),
    bar = draw_bars(shown, colors, words),
    heatmap = draw_heatmap(shown, colors, breaks, words)
  )
  chart + ggplot2::labs(title = cells$measure[1], caption = paste(notes, collapse = "\n"))
}

# ggplot2 looks up column names inside the table, which R's checks cannot see
utils::globalVariables(c("category", "geom", "group", "label", "period_start", "run", "shade",
                         "value"))

max_colors <- 3

# These stay distinct for people with color blindness
group_colors <- c("#257de0", "#f47230", "#00b894")
value_colors <- c("#cce3fd", "#0e3d7e")
text_color <- "#666666"
masked_color <- "#e4e4e4"

count_words <- list(
  masked_legend = "10 or fewer (masked)", masked_bar = masked_text,
  masked_note = "Masked (10 or fewer)", empty_bar = "blank", empty_note = "Blank",
  empty_area = "are blank", absent_area = "are blank or not in the export"
)
# A rate or a change can be missing for more reasons than a blank count, and is not "10 or
# fewer" when its count is masked
number_words <- list(
  masked_legend = "Masked", masked_bar = "masked", masked_note = "Masked",
  empty_bar = "no number", empty_note = "No number", empty_area = "have no number",
  absent_area = "have no number or are not in the export"
)

check_chart_type <- function(type) {
  types <- c("auto", "line", "bar", "heatmap", "map")
  if (is.character(type) && length(type) == 1 && type %in% types) return(invisible())
  stop(
    "`type` must be one of these, inside quotes: ",
    paste0("\"", types, "\"", collapse = ", "), ".", call. = FALSE
  )
}

stop_one_period <- function() {
  stop(
    "This table has only one period, so there is no line to draw over time.\n",
    "To fix it, use type = \"bar\", or export the table again with dates split by year ",
    "or quarter.", call. = FALSE
  )
}

check_max_categories <- function(n) {
  is_whole <- is.numeric(n) && length(n) == 1 && is.finite(n) && n >= 1 && n == round(n)
  if (!is_whole) {
    stop("`max_categories` must be one whole number of 1 or more, such as 20.", call. = FALSE)
  }
}

check_colors <- function(colors) {
  if (is.null(colors)) return(invisible())
  is_color <- vapply(colors, function(color) {
    is.character(color) && !is.na(color) &&
      !inherits(try(grDevices::col2rgb(color), silent = TRUE), "try-error")
  }, NA)
  if (length(colors) && all(is_color)) return(invisible())
  stop(
    "`colors` must be color names or codes, inside quotes, such as ",
    "c(\"lightyellow\", \"darkred\") or c(\"#fee8c8\", \"#b30000\").",
    if (any(!is_color)) paste0(" R does not know: ", shorten_list(as.character(colors[!is_color])), "."),
    "\nTo see the names R knows, type colors() in the R console.", call. = FALSE
  )
}

check_breaks <- function(breaks) {
  if (is.null(breaks)) return(invisible())
  if (is.numeric(breaks) && length(breaks) && all(is.finite(breaks)) && !anyDuplicated(breaks)) {
    return(invisible())
  }
  stop(
    "`breaks` must be one or more different numbers, such as c(80, 90, 95). For ",
    "percentages, leave out the % sign.", call. = FALSE
  )
}

check_show <- function(show) {
  if (is.null(show)) return(invisible())
  if (is.character(show) && length(show) == 1 && !is.na(show)) return(invisible())
  stop(
    "`show` must be the name of one column, inside quotes, such as show = \"rate\".",
    call. = FALSE
  )
}

# Puts the numbers to draw in `value`, where the charts look for them
use_column <- function(cells, show) {
  if (!show %in% names(cells)) stop_no_column(show, cells)
  if (!is.numeric(cells[[show]])) {
    stop(
      "The column ", show, " does not hold numbers, so a chart cannot show it.\n",
      "To fix it, name a column of numbers in `show`, such as show = \"rate\".", call. = FALSE
    )
  }
  cells$masked <- cells$masked %in% TRUE
  cells$value <- ifelse(is.finite(cells[[show]]) & !cells$masked, cells[[show]], NA_real_)
  # A percent sign from the export would not be true of this number
  cells$value_raw <- as.character(cells$value)
  cells
}

warn_masked_numbers <- function(cells, show) {
  n <- sum(cells$masked %in% TRUE & is.finite(cells[[show]]))
  if (!n) return(invisible())
  warning(
    "The column ", show, " has a number for ", n, ngettext(n, " cell", " cells"),
    " with a masked count. The chart does not draw ", ngettext(n, "it", "them"),
    ", because a number there could be mistaken for a real result.\n",
    "To compare these numbers, look at them in the table.", call. = FALSE
  )
}

stop_no_breaks <- function(type) {
  stop(
    "`breaks` works only with maps and heatmaps, and this is a ", type, " chart.\n",
    "To fix it, leave out breaks, or use type = \"heatmap\" or type = \"map\".", call. = FALSE
  )
}

pick_colors <- function(colors, default, n_needed, kind) {
  if (is.null(colors)) return(default)
  if (length(colors) >= n_needed) return(colors)
  stop(
    "This ", kind, " needs at least ", n_needed, " colors, but `colors` has ",
    length(colors), ".\nTo fix it, add more colors, such as ",
    "c(\"lightyellow\", \"darkred\").", call. = FALSE
  )
}

find_plot_slices <- function(data) {
  absent <- setdiff(fixed_columns, names(data))
  if (length(absent)) stop_no_column(absent, data)
  slices <- find_slice_columns(data)
  other <- setdiff(slices, "group")
  has_one_group <- "group" %in% slices && length(unique(data$group)) <= 1
  if (has_one_group && length(other)) slices <- other
  if (length(slices) == 3 && length(other) == 2) stop_too_many_groups(data)
  if (!length(slices) %in% 1:2) {
    stop(
      "plot_slicer() needs one or two slices between the measure and period_start ",
      "columns, but this table has ", length(slices), ".\n",
      "To fix it, use a table straight from read_slicer(), without moving its columns.",
      call. = FALSE
    )
  }
  slices
}

stop_too_many_groups <- function(data) {
  stop(
    "This table has two slices and a group column, and a chart can show only two of them.\n",
    "To fix it, keep one group. If your table is called counts, type: ",
    "plot_slicer(counts[counts$group == \"", unique(data$group)[1], "\", ])", call. = FALSE
  )
}

prepare_cells <- function(data, slices) {
  cells <- as.data.frame(data)[data$row_type %in% "category", ]
  if (!nrow(cells)) {
    stop(
      "There is nothing to draw. This table has no rows for categories, only for ",
      "\"Total\" or \"None of the above\", or no rows at all.\n",
      "To fix it, check the steps that chose the rows.", call. = FALSE
    )
  }
  stop_if_several_measures(cells)
  stop_if_cells_repeat(cells, slices)
  stop_if_periods_overlap(cells)
  cells
}

stop_if_several_measures <- function(cells) {
  measures <- unique(cells$measure)
  if (length(measures) == 1) return(invisible())
  stop(
    "This table has ", length(measures), " measures, and a chart can show only one: ",
    shorten_list(measures), ".\n",
    "To fix it, keep one measure. If your table is called counts, type: ",
    "plot_slicer(counts[counts$measure == \"", measures[1], "\", ])", call. = FALSE
  )
}

stop_if_cells_repeat <- function(cells, slices) {
  repeated <- duplicated(make_key(cells[c(slices, "period_start", "period_end")]))
  if (!any(repeated)) return(invisible())
  stop(
    sum(repeated), ngettext(sum(repeated), " row repeats", " rows repeat"),
    " the categories and dates of another row, so the chart would count them twice.\n",
    "To fix it, use a table straight from read_slicer(), or remove the repeated rows.",
    call. = FALSE
  )
}

stop_if_periods_overlap <- function(cells) {
  periods <- unique(cells[c("period_start", "period_end")])
  periods <- periods[order(periods$period_start), ]
  overlaps <- periods$period_start[-1] <= periods$period_end[-nrow(periods)]
  if (!any(overlaps)) return(invisible())
  first <- which(overlaps)[1]
  stop(
    "Some dates in this table overlap, such as ",
    paste(describe_period(periods$period_start, periods$period_end)[first + 0:1], collapse = " and "),
    ", so they cannot share one chart.\n",
    "To fix it, make a separate chart for each kind of period, such as years and quarters.",
    call. = FALSE
  )
}

# Adds `category`, which gets a bar, a row or a small chart, and `group`, which gets a
# color, a column or a panel.
choose_sides <- function(cells, slices, type, has_periods) {
  n_categories <- vapply(cells[slices], function(x) length(unique(x)), 1L)
  main <- slices[which.max(n_categories)]
  other <- setdiff(slices, main)
  cells$category <- as.character(cells[[main]])
  cells$group <- if (length(other)) as.character(cells[[other]]) else ""
  name <- describe_slice(main)
  groups_are_periods <- has_periods && type != "line"
  too_many_colors <- type == "line" && length(other) && n_categories[other] > max_colors
  if (length(other) && (groups_are_periods || too_many_colors)) {
    cells$category <- paste(cells$category, cells$group, sep = ", ")
    cells$group <- ""
    name <- paste(name, "and", tolower(describe_slice(other)))
  }
  cells$category <- keep_order(cells$category)
  if (groups_are_periods) {
    cells$group <- describe_period(cells$period_start, cells$period_end)
    cells$group <- factor(cells$group, unique(cells$group[order(cells$period_start)]))
  }
  cells$group <- keep_order(cells$group)
  attr(cells, "category_name") <- name
  cells
}

keep_order <- function(x) if (is.factor(x)) x else factor(x, levels = unique(x))

keep_largest <- function(cells, max_categories) {
  largest <- tapply(cells$value, cells$category, function(x) max(c(x, -Inf), na.rm = TRUE))
  kept <- names(utils::head(sort(largest, decreasing = TRUE), max_categories))
  shown <- cells[cells$category %in% kept, ]
  shown$category <- droplevels(shown$category)
  shown$group <- droplevels(shown$group)
  shown
}

describe_chart <- function(shown, cells, data, words) {
  n_shown <- nlevels(shown$category)
  n_all <- nlevels(cells$category)
  c(
    if (n_shown < n_all) {
      paste0(attr(cells, "category_name"), ": ", n_shown, " of ", n_all, " shown, with the largest values.")
    },
    count_cells(shown, words),
    describe_left_out(data)
  )
}

count_cells <- function(cells, words) {
  paste0(
    "Cells shown: ", nrow(cells), ". ", words$masked_note, ": ", sum(cells$masked),
    ". ", words$empty_note, ": ", sum(is.na(cells$value) & !cells$masked), "."
  )
}

describe_left_out <- function(data) {
  left_out <- c(
    if ("total" %in% data$row_type) "\"Total\"",
    if ("none_of_above" %in% data$row_type) "\"None of the above\""
  )
  if (length(left_out)) paste0("Left out: ", paste(left_out, collapse = " and "), ".")
}

find_periods <- function(cells) {
  unique(cells[order(cells$period_start), c("period_start", "period_end")])
}

draw_lines <- function(cells, periods, colors, words) {
  colors <- pick_colors(colors, group_colors, nlevels(cells$group), "line chart")
  cells <- cells[order(cells$category, cells$group, cells$period_start), ]
  cells$run <- number_runs(cells)
  has_value <- !is.na(cells$value)
  is_masked <- cells$masked
  labels <- split_label(describe_period(periods$period_start, periods$period_end))
  dodge <- ggplot2::position_dodge(width = min(diff(as.numeric(periods$period_start))) / 4)

  chart <- ggplot2::ggplot(
    cells[has_value, ], ggplot2::aes(period_start, value, color = group, group = run)
  ) +
    chart_theme() +
    ggplot2::geom_line(data = cells[cells$run %in% cells$run[duplicated(cells$run)], ], linewidth = 0.8) +
    ggplot2::geom_point(size = 2) +
    ggplot2::facet_wrap(ggplot2::vars(category), drop = FALSE) +
    ggplot2::theme(panel.spacing.x = ggplot2::unit(leave_room(labels), "lines")) +
    ggplot2::scale_color_manual(values = colors, name = NULL, drop = FALSE) +
    ggplot2::scale_x_date(
      breaks = periods$period_start,
      labels = labels,
      guide = ggplot2::guide_axis(check.overlap = TRUE)
    ) +
    scale_values(cells, "y") +
    ggplot2::coord_cartesian(clip = "off") +
    ggplot2::labs(x = NULL, y = NULL)
  if (any(is_masked)) {
    # -Inf is the bottom edge of the chart, so the mark has no value on the scale
    chart <- chart +
      ggplot2::geom_point(
        ggplot2::aes(y = -Inf, group = group, shape = !!words$masked_legend),
        data = cells[is_masked, ], size = 2.5, stroke = 0.9, position = dodge
      ) +
      ggplot2::scale_shape_manual(values = 1, name = NULL)
  }
  if (nlevels(cells$group) == 1) chart <- chart + ggplot2::guides(color = "none")
  # Limits on the scale itself would hide masked marks that sit beside the first or last
  # period
  chart + ggplot2::expand_limits(x = range(periods$period_start))
}

# Short lines keep the dates of neighboring charts apart
split_label <- function(period) sub(" to ", "\nto\n", sub(" Q", "\nQ", period))

# The first and last dates stick out past the sides of a chart by half their width
leave_room <- function(labels) {
  longest <- max(nchar(unlist(strsplit(labels, "\n"))))
  max(2, 0.4 * longest)
}

# A run is a stretch of periods with values and no break between them.
number_runs <- function(cells) {
  n <- nrow(cells)
  series <- paste(as.integer(cells$category), as.integer(cells$group))
  has_value <- !is.na(cells$value)
  continues <- c(
    FALSE,
    series[-1] == series[-n] & has_value[-1] & has_value[-n] &
      cells$period_start[-1] == cells$period_end[-n] + 1
  )
  cumsum(!continues)
}

draw_bars <- function(cells, colors, words) {
  colors <- pick_colors(colors, group_colors, 1, "bar chart")
  cells$label <- ""
  cells$label[cells$value %in% 0] <- "0"
  cells$label[is.na(cells$value)] <- words$empty_bar
  cells$label[cells$masked] <- words$masked_bar
  # The labels would be cut off on the right if the bars all go left
  has_room_on_left <- sum(range(0, cells$value, na.rm = TRUE)) < 0
  chart <- ggplot2::ggplot(cells, ggplot2::aes(value, category)) +
    chart_theme() +
    ggplot2::geom_col(fill = colors[1], width = 0.7, na.rm = TRUE) +
    ggplot2::geom_text(
      ggplot2::aes(x = 0, label = label), hjust = if (has_room_on_left) 1.1 else -0.1, size = 3.2, color = text_color
    ) +
    ggplot2::scale_y_discrete(limits = rev(levels(cells$category))) +
    scale_values(cells, "x") +
    ggplot2::labs(x = NULL, y = NULL, subtitle = describe_only_period(cells)) +
    # Keeps grid lines from running through the labels
    ggplot2::theme(panel.grid.major.y = ggplot2::element_blank())
  if (nlevels(cells$group) > 1) chart <- chart + ggplot2::facet_wrap(ggplot2::vars(group))
  chart
}

draw_heatmap <- function(cells, colors, breaks, words) {
  cells$shade <- shade_values(cells, breaks)
  has_value <- !is.na(cells$value)
  chart <- ggplot2::ggplot(cells, ggplot2::aes(group, category)) +
    chart_theme() +
    ggplot2::scale_x_discrete(limits = levels(cells$group), position = "top") +
    ggplot2::scale_y_discrete(limits = rev(levels(cells$category))) +
    ggplot2::labs(x = NULL, y = NULL, subtitle = describe_only_period(cells)) +
    ggplot2::theme(panel.grid.major = ggplot2::element_blank())
  if (any(has_value)) {
    chart <- chart +
      ggplot2::geom_tile(
        ggplot2::aes(fill = shade), data = cells[has_value, ], color = "white",
        linewidth = 0.8, show.legend = c(fill = TRUE, shape = FALSE)
      ) +
      scale_fill_values(cells, colors, breaks, "heatmap")
  }
  if (any(cells$masked)) {
    chart <- chart +
      ggplot2::geom_tile(
        data = cells[cells$masked, ], fill = masked_color, color = "white", linewidth = 0.8
      ) +
      ggplot2::geom_point(
        ggplot2::aes(shape = !!words$masked_legend), data = cells[cells$masked, ], size = 2, color = text_color
      ) +
      ggplot2::scale_shape_manual(values = 1, name = NULL)
  }
  chart
}

# With breaks, each value gets the name of its group in place of the number
shade_values <- function(cells, breaks) {
  if (is.null(breaks)) return(cells$value)
  breaks <- sort(breaks)
  text <- label_values(cells)(breaks)
  names <- c(
    paste("Under", text[1]),
    if (length(text) > 1) paste(text[-length(text)], "to under", text[-1]),
    paste(text[length(text)], "or more")
  )
  factor(names[findInterval(cells$value, breaks) + 1], levels = names)
}

scale_fill_values <- function(cells, colors, breaks, kind) {
  colors <- pick_colors(colors, value_colors, 2, kind)
  if (!is.null(breaks)) {
    shades <- grDevices::colorRampPalette(colors)(nlevels(cells$shade))
    return(list(
      ggplot2::scale_fill_manual(
        values = shades, name = NULL, drop = FALSE, guide = ggplot2::guide_legend(order = 1)
      ),
      # Side by side, the groups and the masked label are too wide for most charts
      ggplot2::theme(legend.box = "vertical", legend.box.just = "left")
    ))
  }
  ggplot2::scale_fill_gradientn(
    colors = colors, name = NULL, labels = label_values(cells),
    n.breaks = 4, limits = if (!is_percent(cells)) start_at_zero,
    guide = ggplot2::guide_colorbar(
      order = 1, theme = ggplot2::theme(legend.key.width = ggplot2::unit(10, "lines"))
    )
  )
}

is_percent <- function(cells) any(grepl("%", cells$value_raw, fixed = TRUE))

start_at_zero <- function(values) {
  limits <- range(0, values)
  if (limits[1] == limits[2]) c(0, 1) else limits
}

label_values <- function(cells) {
  unit <- if (is_percent(cells)) "%"
  function(x) {
    text <- paste0(format(x, big.mark = ",", trim = TRUE, scientific = FALSE), unit)
    ifelse(is.na(x), NA, text)
  }
}

scale_values <- function(cells, side) {
  scale <- if (side == "x") ggplot2::scale_x_continuous else ggplot2::scale_y_continuous
  # With no values at all, numbers on the scale would mean nothing
  if (all(is.na(cells$value))) return(scale(limits = c(0, 1), breaks = NULL))
  starts_at_zero <- side == "x" || !is_percent(cells)
  scale(labels = label_values(cells), limits = if (starts_at_zero) start_at_zero)
}

describe_slice <- function(column) {
  words <- gsub("_", " ", column, fixed = TRUE)
  paste0(toupper(substr(words, 1, 1)), substr(words, 2, nchar(words)))
}

describe_only_period <- function(cells) {
  periods <- unique(describe_period(cells$period_start, cells$period_end))
  if (length(periods) == 1) periods
}

describe_period <- function(start, end) {
  year <- format(start, "%Y")
  same_year <- year == format(end, "%Y")
  days <- paste(format(start, "%m-%d"), format(end, "%m-%d"))
  quarter <- match(days, c("01-01 03-31", "04-01 06-30", "07-01 09-30", "10-01 12-31"))
  text <- paste(start, "to", end)
  is_quarter <- same_year & !is.na(quarter)
  text[is_quarter] <- paste0(year, " Q", quarter)[is_quarter]
  is_year <- same_year & days == "01-01 12-31"
  text[is_year] <- year[is_year]
  text
}

chart_theme <- function() {
  ggplot2::theme_minimal() +
    ggplot2::theme(
      plot.title.position = "plot",
      plot.caption.position = "plot",
      plot.caption = ggplot2::element_text(hjust = 0, color = text_color),
      plot.subtitle = ggplot2::element_text(color = text_color),
      strip.text = ggplot2::element_text(hjust = 0),
      legend.position = "top",
      legend.justification = "left",
      panel.grid.minor = ggplot2::element_blank(),
      panel.spacing = ggplot2::unit(1.5, "lines"),
      axis.text.x = ggplot2::element_text(margin = ggplot2::margin(t = 6)),
      plot.margin = ggplot2::margin(6, 18, 6, 6)
    )
}
