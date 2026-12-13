# Closures

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page follows section 1.3.4, “Procedures as Returned Values”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Closures” of chapter 4, “Scope and Closures”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book.

> **NOTE:**
>
> **Example 1 (A function that returns a function)** The function `adder` takes a number `d` and returns a function:
>
> ``` racket
> (define (adder d)
>   (lambda (x) (+ x d)))
> ```
>
> `(adder 3)` returns the function $x \mapsto x + 3$, which still knows that `d` is 3 after `adder` has returned. So `adder` is a higher-order function ([Definition: Higher-order function](../chapters/higher-order-functions.llms.md#def-higher-order)), and its value can be used anywhere a function can:
>
> - applied to an argument;
> - passed to `twice` from [Exercise: A function as an argument](../chapters/higher-order-functions.llms.md#exr-twice);
> - passed to [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") from [Example: `map` and `filter`](../chapters/mapping.llms.md#exm-map-filter).
>
> ``` racket
> ((adder 3) 4)
> ; 7
> (twice (adder 3) 10)
> ; 16
> (map (adder 1) (list 5 7 9))
> ; '(6 8 10)
> ```
>
> > **NOTE:**
> >
> > Gerald Jay Sussman writes `average-damp`, a function that takes a function and returns a new one, in [Lecture 2A, from 35:33](https://www.youtube.com/watch?v=eJeMOEiHv8c&t=2133s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
