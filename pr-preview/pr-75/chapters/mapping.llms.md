# Mapping over sequences

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2026-12-22 17:46:06 (PST)

> **NOTE:**
>
> This page follows section 2.2.1, “Representing Sequences”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Mapping over Sequences” of chapter 6, “Filter, Map, and Reduce”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book.

> **NOTE:**
>
> **Example 1 ([`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") and [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"))** Racket’s [`(list 5 7 9)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") makes the list of 5, 7 and 9, which Racket prints with a quote mark in front:
>
> ``` racket
> (list 5 7 9)
> ; '(5 7 9)
> ```
>
> Two built-in higher-order functions ([Definition: Higher-order function](../chapters/higher-order-functions.llms.md#def-higher-order)) work on lists:
>
> - [`(map f L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") applies `f` to each element of the list `L`, and returns the list of results.
> - [`(filter p L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") returns the list of the elements `x` of `L` for which `(p x)` is true.
>
> Applied to `add-three` from [Exercise: A function as an argument](../chapters/higher-order-functions.llms.md#exr-twice) and to Racket’s test [`even?`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._even~3f%29%29 "even? in the Racket documentation"), they return:
>
> ``` racket
> (map add-three (list 5 7 9))
> ; '(8 10 12)
> (filter even? (list 5 6 7 8))
> ; '(6 8)
> ```
>
> Neither one changes `L`; each returns a new list.

> **NOTE:**
>
> Harold Abelson writes a function that scales every element of a list, then names the general pattern [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), in [Lecture 3A, from 17:31](https://www.youtube.com/watch?v=PEwZL3H2oKg&t=1051s) [\[3\]](#ref-abelson1986sicpvideos).

> **NOTE:**
>
> **Exercise 1 (Ordering a [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") over a [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"))** Here, in shuffled order, are the lines of two definitions. One defines `(square x)`. The other defines `(squares-of-evens L)`, a function that returns the squares of the even elements of the list of whole numbers `L`, in order:
>
> Show code
>
> ``` racket
>   (* x x))
>        (filter even? L)))
> (define (squares-of-evens L)
> (define (square x)
>   (map square
> ```
>
> Give an order of these lines that makes `(squares-of-evens (list 1 2 3 4))` return the list of 4 and 16.

> **NOTE:**
>
> *Solution 1*. Only the call needs `square` defined, so either definition may come first. This order defines `square` first, since `squares-of-evens` uses it. In `squares-of-evens`, [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps the even elements, and [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") squares the list that [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") returns, as in [Example 1](#exm-map-filter):
>
> Show code
>
> ``` racket
> (define (square x)
>   (* x x))
>
> (define (squares-of-evens L)
>   (map square
>        (filter even? L)))
> ```
>
> Swapping the two calls, as [`(filter even? (map square L))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), also returns 4 and 16 here, since a whole number and its square are both even or both odd, but it squares every element first.
>
> Racket returns the list of 4 and 16:
>
> Show code
>
> ``` racket
> (squares-of-evens (list 1 2 3 4))
> ; '(4 16)
> ```

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
