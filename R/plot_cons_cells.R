#' Draw a list as a chain of cons pairs (a box-and-pointer diagram)
#'
#' Each pair is two boxes side by side.
#' The left box holds the pair's first element,
#' and an arrow from the right box points to the next pair.
#' The last pair's right box holds a slash, the empty list.
#' With `highlight = TRUE`, the first element is labeled `first`
#' and the arrow out of the first pair is labeled `rest`.
#'
#' The Lists as sequences page sources this file
#' (see `chapters/_subfiles/functional-programming/_cons-list_exm.qmd`
#' and `_first-rest-list_exm.qmd`).
#'
#' @param values A character vector of the list's elements, in order.
#' @param highlight Whether to label the first element and the rest.
#' @returns A ggplot.
#' @noRd
plot_cons_cells <- function(values, highlight = FALSE) {
  stopifnot(is.character(values), length(values) >= 1, length(highlight) == 1)
  n_pairs <- length(values)
  spacing <- 2.2
  left <- spacing * (seq_len(n_pairs) - 1)
  cells <- data.frame(
    xmin = c(left, left + 0.6),
    xmax = c(left + 0.6, left + 1.2),
    ymin = 0,
    ymax = 0.6
  )
  elements <- data.frame(x = left + 0.3, y = 0.3, label = values)
  pointers <- data.frame(
    x = left[-n_pairs] + 0.9,
    xend = left[-1],
    y = 0.3
  )
  last <- left[n_pairs] + 0.6
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # reads .data as an undefined global; aes() supplies it at plot time.
  # nolint start: object_usage_linter.
  plot <- ggplot2::ggplot() +
    ggplot2::geom_rect(
      data = cells,
      ggplot2::aes(
        xmin = .data$xmin, xmax = .data$xmax,
        ymin = .data$ymin, ymax = .data$ymax
      ),
      fill = "#CCE5F6",
      colour = "grey30"
    ) +
    ggplot2::geom_text(
      data = elements,
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
      family = "mono",
      size = 5
    ) +
    ggplot2::annotate(
      "segment",
      x = last, xend = last + 0.6, y = 0, yend = 0.6,
      colour = "grey30"
    ) +
    ggplot2::coord_fixed(
      xlim = c(-0.3, max(left) + 1.5), ylim = c(-0.6, 1.2)
    ) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
  if (n_pairs > 1) {
    plot <- plot +
      ggplot2::geom_segment(
        data = pointers,
        ggplot2::aes(
          x = .data$x, xend = .data$xend, y = .data$y, yend = .data$y
        ),
        colour = "grey30",
        arrow = arrowhead
      )
  }
  if (highlight) {
    plot <- plot +
      ggplot2::annotate(
        "text",
        x = 0.3, y = 0.9, label = "first",
        family = "mono", size = 4.4, colour = "#B35806"
      ) +
      ggplot2::annotate(
        "text",
        x = (0.9 + spacing) / 2, y = -0.3, label = "rest",
        family = "mono", size = 4.4, colour = "#B35806"
      )
  }
  # nolint end
  plot
}
