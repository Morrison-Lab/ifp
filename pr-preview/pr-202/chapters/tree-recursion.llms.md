# Tree recursion

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Functions that call themselves more than once

Published

Last modified: 2027-01-01 22:47:49 (PST)

> **NOTE:**
>
> The notes on [tree-recursive processes](#def-tree-recursive-process) follow section 1.2.2, “Tree Recursion”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and one exercise and its solution are adapted from it, as the note after them says. The other exercise, the examples, and the figures were written for this course.

# 1 Calls that branch

A function that calls itself more than once in its [recursive case](../chapters/recursive-functions.llms.md#def-recursive-case) builds a tree of calls rather than a chain.

> **NOTE:**
>
> **Example 1 (The paths across a small grid)**  
>
> A path starts at the top left corner of a grid of squares and ends at the bottom right corner. Each of its steps goes one square to the right or one square down. [Figure 1](#fig-grid-paths) shows every path across a grid that is two squares wide and two squares high.
>
> [![Six copies of a grid that is two squares wide and two squares high. Each has one path from the top left corner to the bottom right corner: right right down down, right down right down, right down down right, down right right down, down right down right, and down down right right.](tree-recursion_files/figure-html/grid-paths-plot-1.png)](tree-recursion_files/figure-html/grid-paths-plot-1.png "Figure 1: The six paths across a grid that is two squares wide and two squares high.")
>
> Figure 1: The six paths across a grid that is two squares wide and two squares high.

> **NOTE:**
>
> **Example 2 (The number of paths across a grid)**  
>
> A [path across a grid](https://en.wikipedia.org/wiki/Lattice_path) goes from the top left corner to the bottom right corner. Each step goes one square right or one square down. Let `(paths right down)` be the number of paths across a grid that is `right` squares wide and `down` squares high, where both are whole numbers that are at least 0.
>
> [Figure 1](#fig-grid-paths) shows 6 paths across a grid that is two squares wide and two squares high, so `(paths 2 2)` is 6.

> **NOTE:**
>
> **Example 3 (Counting the paths by their first step)**  
>
> The number of [paths across a grid](https://en.wikipedia.org/wiki/Lattice_path) `right` wide and `down` high, `(paths right down)`, follows from two cases:
>
> - When `right` or `down` is 0, there is one path: a straight line, or no steps when both are 0.
> - Otherwise, the first step goes right or down. After a step right, `(paths (- right 1) down)` ways to finish are left, and a step down leaves `(paths right (- down 1))`.
>
> No path starts both ways, so the answer is the sum of the two numbers.

> **NOTE:**
>
> **Example 4 (A function that counts the paths across a grid)**  
>
> The function `paths` follows the two cases of [Example 3](#exm-grid-paths-cases): it gives 1 when `right` or `down` is 0, and otherwise it adds the two smaller counts. In R, `||` means “or”, as [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation") does in Racket:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (paths right down)
>   (if (or (= right 0) (= down 0))
>       1
>       (+ (paths (- right 1) down)
>          (paths right (- down 1)))))
> (paths 2 2)
> ; 6
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> paths <- function(right, down) {
>   if (right == 0 || down == 0) {
>     1
>   } else {
>     paths(right - 1, down) + paths(right, down - 1)
>   }
> }
> paths(2, 2)
> #> [1] 6
> ```

> **NOTE:**
>
> **Definition 1 (Tree-recursive process)**  
>
> A **tree-recursive process** is a computation in which some calls of a function each make two or more further calls of it [\[1, Sec. 1.2.2\]](#ref-abelson1996structure), [\[2\]](#ref-wiktionary_tree), [\[3\]](#ref-wiktionary_recursive), [\[4\]](#ref-wiktionary_process).
>
> Its calls form a [rooted tree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-rooted-tree): the first call is the root, and the children of each call are the calls that it makes.
>
> In a [linear recursive process](../chapters/recursive-functions.llms.md#def-linear-recursive-process), each call makes at most one further call, so the calls form a chain.

> **NOTE:**
>
> **Example 5 (The tree of calls for a small grid)** Evaluating `(paths 2 2)` from [Example 4](#exm-grid-paths) is a [tree-recursive process](#def-tree-recursive-process). [Figure 2](#fig-grid-paths-tree) draws its calls. Each call that is not a base case makes two more. The call `(paths 1 1)` appears twice, and each time its answer is worked out from the beginning.
>
> [![A tree of calls whose root is paths 2 2. Its children are paths 1 2 and paths 2 1. The children of paths 1 2 are paths 0 2 and paths 1 1, and the children of paths 2 1 are paths 1 1 and paths 2 0. The children of each paths 1 1 are paths 0 1 and paths 1 0. A thick orange outline marks the two calls paths 1 1.](tree-recursion_files/figure-html/grid-paths-tree-plot-1.png)](tree-recursion_files/figure-html/grid-paths-tree-plot-1.png "Figure 2: The calls that evaluate (paths 2 2), with the repeated call outlined.")
>
> Figure 2: The calls that evaluate `(paths 2 2)`, with the repeated call outlined.

> **NOTE:**
>
> *Remark 1* (Memory holds one path of the tree, not all of it). A [tree-recursive process](#def-tree-recursive-process) takes time for every call in its tree. It does not need memory for all of them at once. When a call returns, the computer keeps only its value. So the calls that are open at any moment lie on one [path](https://morrison-lab.github.io/dsc/chapters/walks.html#def-graph-path), from the root down to the call being evaluated [\[1, Sec. 1.2.2\]](#ref-abelson1996structure).

> **NOTE:**
>
> Gerald Jay Sussman traces the tree of calls that the recursive Fibonacci function makes, in [Lecture 1B, from 37:32](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=2252s) [\[5\]](#ref-abelson1986sicpvideos).

# 2 Repeated calls

Different parts of the [tree](https://morrison-lab.github.io/dsc/chapters/trees.html#def-tree) can make the same call many times.

> **NOTE:**
>
> **Exercise 1 (Counting a repeated call)** In [Figure 2](#fig-grid-paths-tree), `(paths 2 2)` leads to `(paths 1 1)` twice. A larger grid repeats more calls.
>
> How many times does evaluating `(paths 3 3)` call `(paths 1 1)`?

> **NOTE:**
>
> *Solution 1*. Evaluating `(paths 3 3)` calls `(paths 1 1)` 6 times.
>
> Each step down the tree of calls lowers `right` by 1 or lowers `down` by 1. Going from `(paths 3 3)` to `(paths 1 1)` takes two steps of each kind, in any order. No base case stops the calls on the way, because both numbers stay at least 1. So there is one such call for each order of the four steps. Those orders are the paths across a grid that is two squares wide and two squares high, and [Figure 1](#fig-grid-paths) shows all 6 of them.

> **NOTE:**
>
> **Example 6 (Calls and different calls)** [Figure 3](#fig-grid-paths-growth) counts the calls that evaluate `(paths n n)` from [Example 4](#exm-grid-paths), counting `(paths n n)` itself, and how many of those calls are different from each other. The vertical axis is logarithmic, so that both the small and the large counts can be read.
>
> [![Two curves against n, from 1 to 8, on a logarithmic vertical axis. The number of calls rises along a nearly straight line, from 3 to more than 20000. The number of different calls rises much more slowly, from 3 to 80.](tree-recursion_files/figure-html/grid-paths-growth-plot-1.png)](tree-recursion_files/figure-html/grid-paths-growth-plot-1.png "Figure 3: The calls that evaluate (paths n n), and how many are different.")
>
> Figure 3: The calls that evaluate `(paths n n)`, and how many are different.

> **NOTE:**
>
> *Remark 2* (Most calls repeat an earlier one). To [evaluate](../chapters/writing-functions.llms.md#def-evaluate) `(paths 8 8)`, [`paths`](#exm-grid-paths) makes only 80 different calls, but it repeats them until there are 25,739 calls in all.

> **NOTE:**
>
> **Example 7 (Working out each answer once)**  
>
> [Table 1](#tbl-grid-paths) holds `(paths right down)` from [Example 4](#exm-grid-paths) for each `right` and `down` from 0 to 3. [Remark 3](#rem-grid-paths-entries) explains the entries.
>
> |        | right 0 | right 1 | right 2 | right 3 |
> |:-------|--------:|--------:|--------:|--------:|
> | down 0 |       1 |       1 |       1 |       1 |
> | down 1 |       1 |       2 |       3 |       4 |
> | down 2 |       1 |       3 |       6 |      10 |
> | down 3 |       1 |       4 |      10 |      20 |
>
> Table 1: The number of paths across each grid, by its width `right` and its height `down`.

> **NOTE:**
>
> *Remark 3* (Each entry outside the first row and column is the sum of two others). Each entry of [Table 1](#tbl-grid-paths) is the value of `(paths right down)` for the `right` of its column and the `down` of its row. The first row and the first column are the [base cases](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) of [`paths`](#exm-grid-paths). Each other entry is the sum of the entry above it and the entry to its left. The entry above is the answer to `(paths right (- down 1))`, and the entry to the left is the answer to `(paths (- right 1) down)`.

> **NOTE:**
>
> *Remark 4* (Nine additions fill the table). Filling in [Table 1](#tbl-grid-paths) takes 9 additions, one for each entry that is not a base case. No entry is worked out twice, unlike the calls in [Figure 2](#fig-grid-paths-tree). The last entry of the table says that `(paths 3 3)` is 20.

# 3 Counting by cases

Tree recursion fits a count that splits into cases, where each case is a smaller count of the same kind.

> **NOTE:**
>
> **Example 8 (The ways to split 5 into parts)**  
>
> There are 5 ways to split 5 into parts that are at most 3, when the order of the parts does not matter:
>
> - 3 + 2
> - 3 + 1 + 1
> - 2 + 2 + 1
> - 2 + 1 + 1 + 1
> - 1 + 1 + 1 + 1 + 1

> **NOTE:**
>
> **Exercise 2 (Splitting a number into parts)** Let `(splits n largest)` be the number of ways to split `n` into positive whole parts that are at most `largest`, ignoring their order, for a whole number `n` and a whole number `largest` that is at least 0. There is one way to split 0, with no parts. There is no way to split a negative number, or to split a positive number when `largest` is 0.
>
> For example, `(splits 5 3)` is 5, as [Example 8](#exm-splits-of-five) shows.
>
> Define `splits` as a function that calls itself twice: once for the ways that have no part equal to `largest`, and once for the ways that have at least one.

> **NOTE:**
>
> *Solution 2*. A way with no part equal to `largest` has parts that are at most [`(- largest 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"). A way with at least one such part leaves [`(- n largest)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation") to split when that part is taken away, and the parts left are still at most `largest`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (splits n largest)
>   (cond [(= n 0) 1]
>         [(or (< n 0) (= largest 0)) 0]
>         [else (+ (splits n (- largest 1))
>                  (splits (- n largest) largest))]))
> (splits 5 3)
> ; 5
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> splits <- function(n, largest) {
>   if (n == 0) {
>     1
>   } else if (n < 0 || largest == 0) {
>     0
>   } else {
>     splits(n, largest - 1) + splits(n - largest, largest)
>   }
> }
> splits(5, 3)
> #> [1] 5
> ```

> **NOTE:**
>
> *Remark 5* (The function `splits` always stops). Each call that the `splits` of [Solution 2](#sol-splits) makes lowers `largest` or `n` by at least 1. So after finitely many calls, `largest` is 0 or `n` is at most 0, and a base case gives the answer.

> **NOTE:**
>
> [Exercise 2](#exr-splits) and the function `splits` in [Solution 2](#sol-splits) are adapted from the counting change example and its function `cc`, in section 1.2.2 of Abelson et al. [\[1\]](#ref-abelson1996structure), used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. The function uses every whole number up to `largest` in place of the values of coins, and it is translated to R.

# Definitions on this page

- [Definition 1 (Tree-recursive process)](#def-tree-recursive-process)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

Wiktionary contributors, “Tree — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/tree>

\[3\]

Wiktionary contributors, “Recursive — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/recursive>

\[4\]

Wiktionary contributors, “Process — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/process>

\[5\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
