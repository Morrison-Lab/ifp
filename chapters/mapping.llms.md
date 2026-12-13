# Mapping over sequences

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page follows section 2.2.1, “Representing Sequences”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Mapping over Sequences” of chapter 6, “Filter, Map, and Reduce”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book.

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
>
> > **NOTE:**
> >
> > Harold Abelson writes a function that scales every element of a list, then names the general pattern [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), in [Lecture 3A, from 17:31](https://www.youtube.com/watch?v=PEwZL3H2oKg&t=1051s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
