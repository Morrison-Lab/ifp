# Reducing sequences

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page follows section 2.2.3, “Sequences as Conventional Interfaces”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Reducing Sequences” of chapter 6, “Filter, Map, and Reduce”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book. The exercise uses [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation"), which hands a whole list to a function at once; a fold, such as Racket’s [`foldl`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._foldl%29%29 "foldl in the Racket documentation"), is still to come.

> **NOTE:**
>
> **Exercise 1 (Applying a function to a list)** [`(apply f L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") applies the function `f` to the elements of the list `L` as its arguments, so [`(apply + (list 2 7 6))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") is the same as [`(+ 2 7 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"):
>
> ``` racket
> (apply + (list 2 7 6))
> ; 15
> (+ 2 7 6)
> ; 15
> ```
>
> 1.  Evaluate [`(apply max (list 3 9 2))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") by hand.
> 2.  Use [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation"), [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") and [`min`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._min%29%29 "min in the Racket documentation") to define `(spread L)`, which returns the largest element of a nonempty list of numbers minus its smallest element.
> 3.  Evaluate `(spread (list 4 -1 7 2))` by hand.

> **NOTE:**
>
> *Solution 1*.
>
> 1.  [`(apply max (list 3 9 2))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") is [`(max 3 9 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation"), which returns 9.
>
> 2.  One answer:
>
>     ``` racket
>     (define (spread L)
>       (- (apply max L) (apply min L)))
>     ```
>
> 3.  The largest element is 7 and the smallest is $-1$, so `(spread (list 4 -1 7 2))` returns $7 - (-1) = 8$.
>
> `spread` needs no recursion: [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") and [`min`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._min%29%29 "min in the Racket documentation") already take any number of arguments, and [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") hands each of them the whole list.
>
> Racket returns the same values:
>
> ``` racket
> (apply max (list 3 9 2))
> ; 9
> (spread (list 4 -1 7 2))
> ; 8
> ```

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
