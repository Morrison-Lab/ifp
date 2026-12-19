#' Plot the branches of an `if` or a `cond` as a flowchart
#'
#' Draws each test as a diamond, left to right in the order they are tried.
#' An arrow labeled true leads down from each test to the expression returned
#' when that test is the first true one,
#' and an arrow labeled false leads right to the next test.
#' The last expression, returned when every test is false, sits at the end of
#' the row.
#'
#' The Writing Functions page sources this file
#' (see `_absolute-value-branches_exm.qmd`
#' in `chapters/_subfiles/functional-programming/`).
#'
#' @param tests A character vector of the tests, in order.
#' @param results A character vector, one longer than `tests`:
#'   the expression returned after each test, then the one returned when
#'   every test is false.
#' @returns A ggplot.
#' @noRd
plot_cond_flowchart <- function(tests, results) {
  stopifnot(
    is.character(tests),
    is.character(results),
    length(tests) >= 1,
    length(results) == length(tests) + 1
  )
  n_tests <- length(tests)
  half_width <- 0.42
  half_height <- 0.3
  kinds <- c("a test", "an expression it returns")
  fills <- c("#CCE5F6", "#F9DDBF")
  names(fills) <- kinds

  diamonds <- data.frame(
    test = rep(seq_len(n_tests), each = 4),
    x = rep(seq_len(n_tests), each = 4) +
      rep(c(-half_width, 0, half_width, 0), n_tests),
    y = rep(c(0, half_height, 0, -half_height), n_tests),
    kind = factor(kinds[1], levels = kinds)
  )
  test_labels <- data.frame(x = seq_len(n_tests), y = 0, label = tests)
  boxes <- data.frame(
    x = c(seq_len(n_tests), n_tests + 1),
    y = c(rep(-1, n_tests), 0),
    label = results,
    kind = factor(kinds[2], levels = kinds)
  )
  arrows <- data.frame(
    x = c(seq_len(n_tests), seq_len(n_tests) + half_width),
    y = c(rep(-half_height, n_tests), rep(0, n_tests)),
    xend = c(seq_len(n_tests), seq_len(n_tests) + 0.8),
    yend = c(rep(-0.82, n_tests), rep(0, n_tests)),
    label = rep(c("true", "false"), each = n_tests),
    hjust = rep(c(-0.2, 0.5), each = n_tests),
    vjust = rep(c(0.5, -0.5), each = n_tests)
  )
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # reads .data as an undefined global; aes() supplies it at plot time.
  # nolint start: object_usage_linter.
  ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = arrows,
      ggplot2::aes(
        x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
      ),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = arrows,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = (.data$y + .data$yend) / 2,
        label = .data$label, hjust = .data$hjust, vjust = .data$vjust
      ),
      size = 3.6,
      colour = "#B35806"
    ) +
    ggplot2::geom_polygon(
      data = diamonds,
      ggplot2::aes(
        x = .data$x, y = .data$y, group = .data$test, fill = .data$kind
      ),
      colour = "grey30"
    ) +
    ggplot2::geom_text(
      data = test_labels,
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
      family = "mono",
      size = 4
    ) +
    ggplot2::geom_label(
      data = boxes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      family = "mono",
      size = 4,
      key_glyph = "rect"
    ) +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::coord_fixed(
      xlim = c(1 - half_width - 0.1, n_tests + 1.5),
      ylim = c(-1.25, half_height + 0.1)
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
