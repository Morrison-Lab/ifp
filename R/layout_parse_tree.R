#' Lay out a parse tree for plotting
#'
#' Gives each leaf the next horizontal position, from left to right,
#' and puts each application above the mean of its children,
#' one level lower for each level of nesting.
#' `plot_parse_tree()` draws the result.
#'
#' @inheritParams plot_parse_tree
#' @param depth The level of `tree`'s root: 0 for the whole tree.
#' @param next_x The horizontal position of `tree`'s first leaf.
#' @returns A list with `nodes` (a data frame of `label`, `x`, `y`, `kind`,
#'   with the nodes in preorder), `edges` (a data frame of `x`, `y`, `xend`,
#'   `yend`, one row per edge, or `NULL` for a leaf),
#'   and `next_x`, the position of the next leaf.
#' @noRd
layout_parse_tree <- function(tree, depth = 0, next_x = 0) {
  if (!is.list(tree)) {
    leaf <- data.frame(
      label = tree, x = next_x, y = -depth, kind = "constant or name"
    )
    return(list(nodes = leaf, edges = NULL, next_x = next_x + 1))
  }
  # Each operand's leaves start where the previous operand's ended,
  # so the operands are laid out in order rather than independently.
  operands <- vector("list", length(tree) - 1)
  for (i in seq_along(operands)) {
    operands[[i]] <- layout_parse_tree(tree[[i + 1]], depth + 1, next_x)
    next_x <- operands[[i]]$next_x
  }
  child_x <- vapply(operands, function(sub) sub$nodes$x[1], numeric(1))
  me <- data.frame(
    label = tree[[1]], x = mean(child_x), y = -depth, kind = "application"
  )
  to_children <- data.frame(
    x = me$x, y = me$y, xend = child_x, yend = -(depth + 1)
  )
  operand_nodes <- lapply(operands, `[[`, "nodes")
  operand_edges <- lapply(operands, `[[`, "edges")
  list(
    nodes = do.call(rbind, c(list(me), operand_nodes)),
    edges = do.call(rbind, c(list(to_children), operand_edges)),
    next_x = next_x
  )
}
