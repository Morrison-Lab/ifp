#' Plot a function call as a box, with any variable outside it that it uses
#'
#' Draws the function as a box.
#' Its argument, if it has one, enters from the left on a solid arrow,
#' and the value it returns leaves on the right on a solid arrow.
#' When the function reads and changes a variable outside it,
#' that variable is drawn as a box above,
#' joined to the function by two dashed arrows:
#' one down, labeled with the value read,
#' and one up, labeled with the value written.
#' The caption keys the two line types.
#'
#' The Writing Pure Functions page sources this file
#' (see `chapters/_subfiles/functional-programming/_pure-impure-box_exm.qmd`).
#'
#' @param name The call to print in the box, such as `"next_id()"`.
#' @param value The value the call returns, as a string.
#' @param argument The argument as a string, such as `"count = 1"`,
#'   or `NULL` for a call with no argument.
#' @param outside `NULL`, or a character vector with elements `name`,
#'   `read` and `written`: the outside variable, the value the call reads
#'   from it, and the value the call writes to it.
#' @returns A ggplot.
#' @noRd
plot_purity_box <- function(name, value, argument = NULL, outside = NULL) {
  stopifnot(
    length(name) == 1,
    length(value) == 1,
    is.null(argument) || length(argument) == 1,
    is.null(outside) || all(c("name", "read", "written") %in% names(outside))
  )
  left <- 0
  right <- 3
  half_height <- 0.55
  outside_y <- 2.1
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))
  label_colour <- "#B35806"

  flows <- data.frame(
    x = right, xend = right + 1.6, label = value
  )
  if (!is.null(argument)) {
    flows <- rbind(
      data.frame(x = left - 1.6, xend = left, label = argument),
      flows
    )
  }

  # lint-project lints R/ without loading the package, so object_usage_linter
  # reads .data as an undefined global; aes() supplies it at plot time.
  # nolint start: object_usage_linter.
  plot <- ggplot2::ggplot() +
    ggplot2::annotate(
      "rect",
      xmin = left, xmax = right, ymin = -half_height, ymax = half_height,
      fill = "#CCE5F6", colour = "grey30"
    ) +
    ggplot2::annotate(
      "text",
      x = (left + right) / 2, y = 0, label = name,
      family = "mono", fontface = "bold", size = 4.2
    ) +
    ggplot2::geom_segment(
      data = flows,
      ggplot2::aes(x = .data$x, xend = .data$xend, y = 0, yend = 0),
      colour = "grey30",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = flows,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = 0, label = .data$label
      ),
      vjust = -0.8,
      size = 3.6,
      colour = label_colour
    )
  # nolint end

  if (!is.null(outside)) {
    read_x <- left + 0.9
    write_x <- right - 0.9
    plot <- plot +
      ggplot2::annotate(
        "label",
        x = (left + right) / 2, y = outside_y, label = outside[["name"]],
        family = "mono", size = 4, fill = "grey97"
      ) +
      ggplot2::annotate(
        "segment",
        x = read_x, xend = read_x,
        y = outside_y - 0.3, yend = half_height,
        linetype = "dashed", colour = "grey30", arrow = arrowhead
      ) +
      ggplot2::annotate(
        "segment",
        x = write_x, xend = write_x,
        y = half_height, yend = outside_y - 0.3,
        linetype = "dashed", colour = "grey30", arrow = arrowhead
      ) +
      ggplot2::annotate(
        "text",
        x = read_x - 0.1, y = (outside_y + half_height) / 2,
        label = paste("reads", outside[["read"]]),
        hjust = 1, size = 3.6, colour = label_colour
      ) +
      ggplot2::annotate(
        "text",
        x = write_x + 0.1, y = (outside_y + half_height) / 2,
        label = paste("sets", outside[["written"]]),
        hjust = 0, size = 3.6, colour = label_colour
      )
  }

  plot +
    ggplot2::coord_cartesian(
      xlim = c(left - 1.7, right + 1.7), ylim = c(-half_height - 0.1, 2.4)
    ) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
}
