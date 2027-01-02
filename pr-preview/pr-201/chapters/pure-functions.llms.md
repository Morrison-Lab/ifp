# Writing pure functions

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2027-01-01 21:58:33 (PST)

> **NOTE:**
>
> This page follows section 1.1.5, “The Substitution Model for Procedure Application”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Writing Pure Functions” of chapter 3, “Pure Functional Programming”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book.

# 1 Pure functions

> **NOTE:**
>
> **Exercise 1 (Same call, different answer)** This Python code hands out ID numbers:
>
> ``` python
> count = 0
>
> def next_id():
>     global count
>     count = count + 1
>     return count
> ```
>
> The program calls `next_id()` twice in a row. What does each call return?

> **NOTE:**
>
> *Solution 1*. The first call changes `count` from 0 to 1 and returns 1. The second call changes `count` from 1 to 2 and returns 2.

> **NOTE:**
>
> **Exercise 2 (Is the ID counter a function?)** Continuing from [Exercise 1](#exr-next-id), is there a mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $f$ with no arguments whose value is what `next_id()` returns every time it is called?

> **NOTE:**
>
> *Solution 2*. No. A function with no arguments has exactly one value, but `next_id()` returned 1 and then 2 in [Solution 1](#sol-next-id). What it returns depends on the [variable](../chapters/functional-programming.llms.md#def-variable) `count`, which is not an argument and which each call changes.

> **NOTE:**
>
> **Definition 1 (Side effect)**  
>
> A **side effect** of a piece of code is any change it makes to something outside it, besides returning a [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value), such as changing a [variable](../chapters/functional-programming.llms.md#def-variable) that was made outside it, printing, or writing a file [\[3\]](#ref-wiktionary_side_effect). `next_id` in [Exercise 1](#exr-next-id) has a side effect: it changes `count`.

> **NOTE:**
>
> **Definition 2 (Pure function)**  
>
> A [program function](../chapters/writing-functions.llms.md#def-program-function) is **pure** if it meets two conditions [\[4\]](#ref-wikipedia_pure_function):
>
> - it returns the same value whenever it is called with the same arguments, and
> - it has no [side effects](#def-side-effect).
>
> A pure function that returns a value for every argument computes a [mathematical function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of its arguments.

> **NOTE:**
>
> **Example 1 (A pure way and an impure way to count)** [Figure 1](#fig-pure-impure-box) draws two Python calls that give the next ID. `next_after(count)` returns `count + 1`, which depends only on its [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so it is a [pure function](#def-pure-function). `next_id()` from [Exercise 1](#exr-next-id) reads and changes `count`, a [side effect](#def-side-effect).
>
> [![A box labeled next_after(1). A solid arrow labeled count = 1 enters it from the left, and a solid arrow labeled 2 leaves it on the right.](pure-functions_files/figure-html/fig-pure-impure-box-1.png)](pure-functions_files/figure-html/fig-pure-impure-box-1.png "Figure 1 (a): next_after(1) is pure.")
>
> \(a\) `next_after(1)` is pure.
>
> [![A box labeled next_id() with no arrow entering from the left. A solid arrow labeled 2 leaves it on the right. Above it is a box labeled count. A dashed arrow labeled reads 1 runs down from count to the function, and a dashed arrow labeled sets 2 runs back up.](pure-functions_files/figure-html/fig-pure-impure-box-2.png)](pure-functions_files/figure-html/fig-pure-impure-box-2.png "Figure 1 (b): next_id() is not pure.")
>
> \(b\) `next_id()` is not pure.
>
> Figure 1: Solid arrows carry [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) and values, and dashed arrows touch an outside variable.
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_purity_box.R"))
> plot_purity_box("next_after(1)", value = "2", argument = "count = 1")
> plot_purity_box(
>   "next_id()",
>   value = "2",
>   outside = c(name = "count", read = "1", written = "2")
> )
> ```

# 2 Programming with pure functions

> **NOTE:**
>
> **Definition 3 (Functional programming)** **Functional programming** is a [style of programming](../chapters/functional-programming.llms.md#def-programming-paradigm) in which a [program](../chapters/functional-programming.llms.md#def-program) is built by defining and applying [pure functions](#def-pure-function), rather than by running statements that change [variables](../chapters/functional-programming.llms.md#def-variable) [\[5\]](#ref-wiktionary_functional_programming), [\[6\]](#ref-wikipedia_functional_programming).

> **NOTE:**
>
> Brian Harvey opens Berkeley’s CS 61A with [functional programming](https://archive.org/details/ucberkeley_webcast_l28HAzKy0N8) (51 min) [\[7\]](#ref-harvey2011cs61avideos).

> **NOTE:**
>
> *Remark 1* (Why this course uses functional programming). In a [program](../chapters/functional-programming.llms.md#def-program) built from [pure functions](#def-pure-function), an expression can be replaced by its value anywhere it appears without changing what the program does. This replacement is what makes [evaluation by substitution](../chapters/writing-functions.llms.md#exm-racket-substitution) work, and it is also how algebra works: $h(5)$ can be replaced by 15 in any formula. So a pure function can be checked with the same reasoning as a formula, and this course proves facts about programs that way.

> **NOTE:**
>
> **Example 2 (A call that cannot be replaced by its value)**  
>
> The Python function `next_id` in [Exercise 1](#exr-next-id) changes a [variable](../chapters/functional-programming.llms.md#def-variable), so it is not [pure](#def-pure-function), and `next_id() + next_id()` cannot be simplified to `2 * next_id()`. On a fresh start, `next_id() + next_id()` returns 3, from $1 + 2$, but `2 * next_id()` returns 2.
>
> Racket can also change a variable, with `set!`, but this course does not use it.

> **NOTE:**
>
> Gerald Jay Sussman explains why the programs written so far can be understood by substitution, and why changing a [variable](../chapters/functional-programming.llms.md#def-variable) with `set!` breaks that, in [Lecture 5A, from 1:43 to 10:30](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=103s) [\[8\]](#ref-abelson1986sicpvideos).

# Definitions on this page

- [Definition 1 (Side effect)](#def-side-effect)
- [Definition 2 (Pure function)](#def-pure-function)
- [Definition 3 (Functional programming)](#def-functional-programming)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wiktionary contributors, “Side effect — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/side_effect>

\[4\]

Wikipedia contributors, “Pure function — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Pure_function>

\[5\]

Wiktionary contributors, “Functional programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/functional_programming>

\[6\]

Wikipedia contributors, “Functional programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Functional_programming>

\[7\]

B. Harvey, “Computer science 61A, spring 2011: The structure and interpretation of computer programs.” University of California, Berkeley, via the Internet Archive, 2011. Available: <https://archive.org/details/ucberkeley-webcast-PL3E89002AA9B9879E>

\[8\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
