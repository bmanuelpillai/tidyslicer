# A darker gray than in a heatmap, because areas with no value are white
map_masked_color <- "#bdbdbd"

draw_map <- function(cells, slices, data, colors, breaks, words) {
  check_package("usmapdata", "Maps need")
  area_slice <- find_area_slice(cells, slices)
  matched <- match_areas(cells[[area_slice]])
  warn_unmatched_on_map(matched$unmatched)
  cells$fips <- matched$fips
  cells$group <- make_map_groups(cells, setdiff(slices, area_slice))

  cells$shade <- shade_values(cells, breaks)

  areas <- get_boundaries(matched)
  on_map <- cells[!is.na(cells$fips), ]
  on_map$geom <- areas$geom[match(on_map$fips, areas$fips)]
  has_value <- !is.na(on_map$value)

  chart <- ggplot2::ggplot() +
    chart_theme() +
    ggplot2::geom_sf(
      ggplot2::aes(geometry = geom), data = areas, fill = "white", color = "#c4c4c4",
      linewidth = 0.1
    )
  if (any(on_map$masked)) {
    # A second color scale is not possible, so the masked areas use transparency to
    # get their own entry in the legend.
    chart <- chart +
      ggplot2::geom_sf(
        ggplot2::aes(geometry = geom, alpha = !!words$masked_legend),
        data = on_map[on_map$masked, ],
        fill = map_masked_color, color = "white", linewidth = 0.1
      ) +
      ggplot2::scale_alpha_manual(values = 1, name = NULL)
  }
  if (any(has_value)) {
    chart <- chart +
      ggplot2::geom_sf(
        ggplot2::aes(geometry = geom, fill = shade), data = on_map[has_value, ],
        color = "white", linewidth = 0.1, show.legend = c(fill = TRUE, alpha = FALSE)
      ) +
      scale_fill_values(cells, colors, breaks, "map")
  }
  if (matched$level == "counties") chart <- chart + draw_state_borders(areas, matched)
  if (nlevels(cells$group) > 1) {
    # The empty layer gives a map to a period or group that has only blank cells
    chart <- chart +
      ggplot2::geom_blank(data = unique(cells["group"])) +
      ggplot2::facet_wrap(ggplot2::vars(group), drop = FALSE)
  }
  chart +
    ggplot2::coord_sf(datum = NA) +
    ggplot2::labs(
      title = cells$measure[1], subtitle = describe_only_period(cells),
      caption = paste(describe_map(on_map, areas, matched, data, words), collapse = "\n")
    )
}

find_area_slice <- function(cells, slices) {
  found <- lapply(slices, function(slice) {
    names <- unique(as.character(cells[[slice]]))
    # Codes such as MD and PA are also jobs or test results
    look_up_areas(names[nchar(names) > 2])
  })
  n_matched <- vapply(found, function(x) sum(!is.na(x$fips)), 1L)
  is_state <- vapply(found, function(x) x$level == "states", NA)
  if (any(n_matched > 0)) return(slices[order(n_matched == 0, is_state, -n_matched)][1])
  stop(
    "A map needs a slice of counties, such as \"FULTON, GA\", or states with full names, ",
    "such as \"Georgia\". This table has none. Its slices are: ", shorten_list(slices), ".\n",
    "To fix it, choose another type of chart, or export the table again sliced by county ",
    "or state.", call. = FALSE
  )
}

# Each period, and each category of another slice, gets its own map.
make_map_groups <- function(cells, other) {
  period <- describe_period(cells$period_start, cells$period_end)
  parts <- c(
    lapply(cells[other], as.character),
    if (length(unique(period)) > 1) list(period)
  )
  if (!length(parts)) return(factor(rep("", nrow(cells))))
  group <- do.call(paste, c(unname(parts), sep = ", "))
  factor(group, levels = unique(group[order(cells$period_start)]))
}

get_boundaries <- function(matched) {
  areas <- usmapdata::us_map(matched$level, data_year = matched$year)
  if (matched$level == "counties") {
    in_export <- areas$abbr[areas$fips %in% matched$fips]
    return(areas[areas$abbr %in% in_export, ])
  }
  areas[areas$abbr != "PR" | areas$fips %in% matched$fips, ]
}

draw_state_borders <- function(areas, matched) {
  states <- usmapdata::us_map(
    "states", include = unique(areas$abbr), data_year = matched$year
  )
  ggplot2::geom_sf(
    ggplot2::aes(geometry = geom), data = states, fill = NA, color = "#4d4d4d", linewidth = 0.3
  )
}

warn_unmatched_on_map <- function(names) {
  if (!length(names)) return(invisible())
  warning(
    length(names), ngettext(length(names), " name is", " names are"),
    " not on the map, because tidyslicer does not recognize ",
    ngettext(length(names), "it", "them"), ": ", shorten_list(names), ".", call. = FALSE
  )
}

describe_map <- function(cells, areas, matched, data, words) {
  n_absent <- nrow(areas) * nlevels(cells$group) - nrow(cells)
  c(
    count_cells(cells, words),
    if (n_absent) {
      paste0("White areas ", words$absent_area, " (", n_absent, " not in the export).")
    } else if (any(is.na(cells$value) & !cells$masked)) {
      paste0("White areas ", words$empty_area, ".")
    },
    if (length(matched$ambiguous)) {
      paste0("Matched to the county, not the city: ", paste(matched$ambiguous, collapse = "; "), ".")
    },
    if (length(matched$unmatched)) paste0("Names not on the map: ", length(matched$unmatched), "."),
    describe_left_out(data)
  )
}
