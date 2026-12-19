#' Plot a higher-order function as a box that takes a function
#'
#' Draws the outer function as a large box.
#' Its function argument enters as a small box from above,
#' and its number argument enters from the left.
#' Inside, the argument function appears once for each time the outer function
#' applies it, and the arrows between the copies carry the values passed along.
#' The arrow out of the right side carries the value the outer function returns.
#'
#' The Higher-Order Functions page sources this file
#' (see `chapters/_subfiles/functional-programming/_twice-box_exm.qmd`).
#'
#' @param outer The name of the outer function, such as `"twice"`.
#' @param inner The name of the function passed to it, such as `"add-three"`.
#' @param values A character vector of the values passed along,
#'   from the argument to the result, one longer than the number of times
#'   `outer` applies `inner`.
#' @param argument_names The names of `outer`'s two parameters:
#'   first the function, then the value.
#' @returns A ggplot.
#' @noRd
plot_function_box <- function(outer, inner, values,
                              argument_names = c("f", "x")) {
  stopifnot(
    length(outer) == 1,
    length(inner) == 1,
    is.character(values),
    length(values) >= 2,
    length(argument_names) == 2
  )
  n_calls <- length(values) - 1
  spacing <- 2.4
  box_x <- spacing * seq_len(n_calls)
  half_box <- 0.65
  left <- 1
  right <- max(box_x) + 1.3
  half_height <- 0.75

  outer_box <- data.frame(
    xmin = left, xmax = right, ymin = -half_height, ymax = half_height
  )
  inner_boxes <- data.frame(x = box_x, y = 0, label = inner)
  argument_box <- data.frame(x = (left + right) / 2, y = 1.45, label = inner)
  flows <- data.frame(
    x = c(-0.6, box_x + half_box),
    xend = c(box_x - half_box, right + 1),
    y = 0,
    label = c(paste(argument_names[2], "=", values[1]), values[-1])
  )
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # reads .data as an undefined global; aes() supplies it at plot time.
  # nolint start: object_usage_linter.
  ggplot2::ggplot() +
    ggplot2::geom_rect(
      data = outer_box,
      ggplot2::aes(
        xmin = .data$xmin, xmax = .data$xmax,
        ymin = .data$ymin, ymax = .data$ymax
      ),
      fill = "grey97",
      colour = "grey30"
    ) +
    ggplot2::annotate(
      "text",
      x = left + 0.1, y = half_height - 0.15, label = outer,
      hjust = 0, family = "mono", fontface = "bold", size = 4.4
    ) +
    ggplot2::geom_segment(
      data = flows,
      ggplot2::aes(x = .data$x, xend = .data$xend, y = .data$y, yend = .data$y),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = flows,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = .data$y, label = .data$label
      ),
      vjust = -0.7,
      size = 3.6,
      colour = "#B35806"
    ) +
    ggplot2::annotate(
      "segment",
      x = argument_box$x, xend = argument_box$x,
      y = argument_box$y - 0.25, yend = half_height,
      colour = "grey40", arrow = arrowhead
    ) +
    ggplot2::annotate(
      "text",
      x = argument_box$x + 0.12, y = (argument_box$y - 0.25 + half_height) / 2,
      label = argument_names[1], hjust = 0, size = 3.6, colour = "#B35806"
    ) +
    ggplot2::geom_label(
      data = rbind(inner_boxes, argument_box),
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
      fill = "#CCE5F6",
      family = "mono",
      size = 4
    ) +
    ggplot2::coord_cartesian(
      xlim = c(-0.7, right + 1.1), ylim = c(-half_height - 0.1, 1.7)
    ) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
  # nolint end
}
