#' Plot a reduction sequence
#'
#' Draws each expression of an evaluation as a box, from top to bottom,
#' with an arrow from each expression to the next one.
#' The label beside each arrow says what that step replaced.
#' The last expression, the value, gets its own fill.
#'
#' The Writing Functions and Anonymous Functions pages source this file
#' (see `chapters/_subfiles/functional-programming/_substitution_exm.qmd`).
#'
#' @param steps A character vector of the expressions, in order,
#'   from the call to its value.
#' @param rules A character vector, one shorter than `steps`,
#'   saying what each step replaced.
#' @returns A ggplot.
#' @noRd
plot_reduction <- function(steps, rules) {
  stopifnot(
    is.character(steps),
    is.character(rules),
    length(steps) >= 2,
    length(rules) == length(steps) - 1
  )
  n_steps <- length(steps)
  kinds <- c("an expression to evaluate", "its value")
  fills <- c("#CCE5F6", "#F9DDBF")
  names(fills) <- kinds

  boxes <- data.frame(
    x = 0,
    y = -seq_len(n_steps),
    label = steps,
    kind = factor(
      ifelse(seq_len(n_steps) == n_steps, kinds[2], kinds[1]),
      levels = kinds
    )
  )
  arrows <- data.frame(
    x = 0,
    y = -seq_len(n_steps - 1) - 0.3,
    yend = -seq_len(n_steps - 1) - 0.7,
    label = rules
  )
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # reads .data as an undefined global; aes() supplies it at plot time.
  # nolint start: object_usage_linter.
  ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = arrows,
      ggplot2::aes(x = .data$x, xend = .data$x, y = .data$y, yend = .data$yend),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = arrows,
      ggplot2::aes(
        x = .data$x + 0.06, y = (.data$y + .data$yend) / 2, label = .data$label
      ),
      hjust = 0,
      size = 3.6,
      colour = "#B35806"
    ) +
    ggplot2::geom_label(
      data = boxes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      family = "mono",
      size = 4.2,
      key_glyph = "rect"
    ) +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::scale_x_continuous(limits = c(-1, 1)) +
    ggplot2::scale_y_continuous(
      expand = ggplot2::expansion(add = 0.4)
    ) +
    ggplot2::labs(fill = NULL) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = "bottom",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
  # nolint end
}
