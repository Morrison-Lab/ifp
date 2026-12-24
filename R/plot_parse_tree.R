#' Plot the parse tree of an expression
#'
#' Draws the tree with its root at the top.
#' Each application is a node labeled by its operation,
#' with one child per operand,
#' and the constants and names are the leaves.
#' Leaves sit at consecutive horizontal positions,
#' and each application sits above the mean of its children,
#' as in mcs's parse-tree figure
#' (`_subfiles/expressions-algorithms/_parse-trees_fig.qmd` in mcs).
#'
#' The Introduction, Writing Functions and Lists of lists pages
#' source this file
#' (see `chapters/_subfiles/functional-programming/_racket-parse-tree_exm.qmd`,
#' `_functional-total_exm.qmd`, `_nested-list_exm.qmd`,
#' and `_list-depth_sol.qmd`).
#'
#' @param tree A nested list: a leaf is a string,
#'   and an application is a list whose first element is its operation
#'   and whose other elements are its operands,
#'   such as `list("+", "1", list("*", "2", "3"))`.
#' @param values A character or numeric vector with the value of each
#'   application,
#'   in the order a preorder walk meets them (root first),
#'   drawn to the right of its node; `NULL` draws none.
#' @param value_name The word drawn before each of `values`.
#' @param kinds The legend's names for the two kinds of node:
#'   those with children, then the leaves.
#' @returns A ggplot.
#' @noRd
plot_parse_tree <- function(
  tree,
  values = NULL,
  value_name = "value",
  kinds = c("application", "constant or name")
) {
  # The page sources layout_parse_tree.R first; lint-project lints R/
  # without loading the package, so it cannot see the function.
  laid_out <- layout_parse_tree(tree) # nolint: object_usage_linter.
  nodes <- laid_out$nodes
  edges <- laid_out$edges
  is_application <- nodes$kind == "application"
  stopifnot(
    is.null(values) || length(values) == sum(is_application),
    length(kinds) == 2
  )
  nodes$kind <- factor(
    ifelse(is_application, kinds[1], kinds[2]),
    levels = kinds
  )
  fills <- c("#CCE5F6", "#F9DDBF")
  names(fills) <- kinds

  plot <- ggplot2::ggplot() +
    # nolint start: object_usage_linter.
    ggplot2::geom_segment(
      data = edges,
      ggplot2::aes(
        x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
      ),
      colour = "grey50"
    ) +
    ggplot2::geom_label(
      data = nodes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      size = 5,
      key_glyph = "rect"
    )
  if (!is.null(values)) {
    shown <- nodes[is_application, ]
    shown$value <- paste(value_name, values)
    plot <- plot +
      ggplot2::geom_text(
        data = shown,
        ggplot2::aes(x = .data$x + 0.25, y = .data$y, label = .data$value),
        hjust = 0,
        size = 3.8,
        colour = "#B35806"
      )
  }
  # nolint end
  plot +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::scale_x_continuous(
      expand = ggplot2::expansion(add = c(0.4, 1.2))
    ) +
    ggplot2::scale_y_continuous(expand = ggplot2::expansion(add = 0.3)) +
    ggplot2::labs(fill = NULL) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = "bottom",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
}
