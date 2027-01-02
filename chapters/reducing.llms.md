# Reducing sequences

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2027-01-01 16:45:42 (PST)

> **NOTE:**
>
> This page follows section 2.2.3, “Sequences as Conventional Interfaces”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Reducing Sequences” of chapter 6, “Filter, Map, and Reduce”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book. The first example and two of the exercises use [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation"), which hands a whole [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) to a function at once. A fold, such as Racket’s [`foldl`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._foldl%29%29 "foldl in the Racket documentation"), is still to come.

> **NOTE:**
>
> **Example 1 (Applying a function to a list)**  
>
> [`(apply f L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") applies the function `f` to the elements of the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `L` as its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so [`(apply + (list 2 7 6))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") is the same as [`(+ 2 7 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"):
>
> ``` racket
> (apply + (list 2 7 6))
> ; 15
> (+ 2 7 6)
> ; 15
> ```

> **NOTE:**
>
> **Exercise 1 (Applying `max` to a list)** [Evaluate](../chapters/writing-functions.llms.md#def-evaluate) [`(apply max (list 3 9 2))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") by hand, as in [Example 1](#exm-apply-list).

> **NOTE:**
>
> *Solution 1*. [`(apply max (list 3 9 2))`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") is [`(max 3 9 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation"), which returns 9. Racket returns the same [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value):
>
> Show code
>
> ``` racket
> (apply max (list 3 9 2))
> ; 9
> ```

> **NOTE:**
>
> **Exercise 2 (The spread of a list)** `(spread L)` is to return the largest element of a nonempty [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `L` of numbers minus its smallest element.
>
> Define `spread` in Racket, using [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") from [Example 1](#exm-apply-list), [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation"), and [`min`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._min%29%29 "min in the Racket documentation").

> **NOTE:**
>
> *Solution 2*. [`(apply max L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") returns the largest element of the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `L`, and [`(apply min L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") returns the smallest:
>
> Show code
>
> ``` racket
> (define (spread L)
>   (- (apply max L) (apply min L)))
> ```

> **NOTE:**
>
> *Remark 1* (`spread` without recursion). The `spread` in [Solution 2](#sol-spread) needs no [recursion](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm): [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") and [`min`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._min%29%29 "min in the Racket documentation") already take any number of [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), and [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") hands each of them the whole [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list).

> **NOTE:**
>
> **Exercise 3 (Evaluating `spread`)** [Evaluate](../chapters/writing-functions.llms.md#def-evaluate) `(spread (list 4 -1 7 2))` by hand, with the `spread` from [Solution 2](#sol-spread).

> **NOTE:**
>
> *Solution 3*. In [`(list 4 -1 7 2)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation"), the largest element is 7 and the smallest is $-1$. So `(spread (list 4 -1 7 2))` returns $7 - (-1) = 8$. Racket returns the same [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value):
>
> Show code
>
> ``` racket
> (spread (list 4 -1 7 2))
> ; 8
> ```

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
