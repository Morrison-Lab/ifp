# Closures

Code

Published

Last modified: 2026-12-31 20:47:49 (PST)

> **NOTE:**
>
> This page follows section 1.3.4, “Procedures as Returned Values”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Closures” of chapter 4, “Scope and Closures”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book.

A function made inside another function can still use the outer function’s [variables](../chapters/functional-programming.llms.md#def-variable), even after the outer function has returned.

> **NOTE:**
>
> **Definition 1 (Closure)**  
>
> A **closure** is a function in a [program](../chapters/functional-programming.llms.md#def-program), with or without a name, together with the [variables](../chapters/functional-programming.llms.md#def-variable) that its [body](../chapters/writing-functions.llms.md#def-function-body) uses but that were made outside it [\[3\]](#ref-wikipedia_closure_computer_programming), [\[4\]](#ref-wiktionary_closure).

> **NOTE:**
>
> **Example 1 (A function that returns a function)** The function `adder` takes a number `d` and returns a function:
>
> ``` racket
> (define (adder d)
>   (lambda (x) (+ x d)))
> ```
>
> `(adder 3)` returns the function $x \mapsto x + 3$, which still knows that `d` is 3 after `adder` has returned. The returned function and the [variable](../chapters/functional-programming.llms.md#def-variable) `d` form a [closure](#def-closure).
>
> [Figure 1](#fig-adder) shows that each output of this function is 3 above its input.
>
> [![The graphs of y = x and y = x + 3 for x from -5 to 5. The second line is the first one moved up by 3.](closures_files/figure-html/adder-plot-1.png)](closures_files/figure-html/adder-plot-1.png "Figure 1: The function that (adder 3) returns adds 3 to each input.")
>
> Figure 1: The function that `(adder 3)` returns adds 3 to each input.

> **NOTE:**
>
> **Example 2 (Using the function that `adder` returns)**  
>
> Since `adder` in [Example 1](#exm-adder) returns a function, it is a [higher-order function](../chapters/higher-order-functions.llms.md#def-higher-order). The function that it returns can be used anywhere a function can:
>
> - applied to an argument;
> - passed to `twice` from [Exercise: A function as an argument](../chapters/higher-order-functions.llms.md#exr-twice);
> - passed to [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") in the later [Example: `map`](../chapters/mapping.llms.md#exm-map-filter).
>
> ``` racket
> ((adder 3) 4)
> ; 7
> (twice (adder 3) 10)
> ; 16
> (map (adder 1) (list 5 7 9))
> ; '(6 8 10)
> ```

> **NOTE:**
>
> Gerald Jay Sussman writes `average-damp`, a function that takes a function and returns a new one, in [Lecture 2A, from 35:33](https://www.youtube.com/watch?v=eJeMOEiHv8c&t=2133s) [\[5\]](#ref-abelson1986sicpvideos).

# Definitions on this page

- [Definition 1 (Closure)](#def-closure)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wikipedia contributors, “Closure (computer programming) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Closure_(computer_programming)>

\[4\]

Wiktionary contributors, “Closure — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/closure>

\[5\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
