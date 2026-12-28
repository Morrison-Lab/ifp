# Closures

Code

Published

Last modified: 2026-12-27 18:41:35 (PST)

> **NOTE:**
>
> This page follows section 1.3.4, “Procedures as Returned Values”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Closures” of chapter 4, “Scope and Closures”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book.

> **NOTE:**
>
> **Example 1 (A function that returns a function)** The function `adder` takes a number `d` and returns a function:
>
> ``` racket
> (define (adder d)
>   (lambda (x) (+ x d)))
> ```
>
> `(adder 3)` returns the function $x \mapsto x + 3$, which still knows that `d` is 3 after `adder` has returned. So `adder` is a [higher-order function](../chapters/higher-order-functions.llms.md#def-higher-order), and its value can be used anywhere a function can:
>
> - applied to an argument;
> - passed to `twice` from [Exercise: A function as an argument](../chapters/higher-order-functions.llms.md#exr-twice);
> - passed to [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), which [Example: `map`](../chapters/mapping.llms.md#exm-map-filter) introduces on a later page, in the module on [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list).
>
> [Figure 1](#fig-adder) shows that each output of this function is 3 above its input.
>
> [![The graphs of y = x and y = x + 3 for x from -5 to 5. The second line is the first one moved up by 3.](closures_files/figure-html/adder-plot-1.png)](closures_files/figure-html/adder-plot-1.png "Figure 1: The function that (adder 3) returns adds 3 to each input.")
>
> Figure 1: The function that `(adder 3)` returns adds 3 to each input.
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
> Gerald Jay Sussman writes `average-damp`, a function that takes a function and returns a new one, in [Lecture 2A, from 35:33](https://www.youtube.com/watch?v=eJeMOEiHv8c&t=2133s) [\[3\]](#ref-abelson1986sicpvideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
