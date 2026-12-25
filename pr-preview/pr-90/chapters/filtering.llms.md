# Filtering sequences

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Keeping the elements that pass a test, and sorting with two filters

Published

Last modified: 2026-12-24 20:04:14 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in section 2.2.3, “Sequences as Conventional Interfaces”. Mailund [\[2\]](#ref-mailund2023functional) covers it in chapter 6, in the section “Filtering Sequences”. [Exercise 2](#exr-quicksort) and [Solution 2](#sol-quicksort) are adapted from Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license, and the adaptation is shared under the same license. The note after the solution says what changed. The rest of this page was written for this course.

[`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps the elements of a list that pass a test; [Example: `map` and `filter`](../chapters/mapping.llms.md#exm-map-filter) introduces it beside [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation").

# 1 Writing the test

> **NOTE:**
>
> **Exercise 1 (Filtering for divisors)** [`(range a b)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._range%29%29 "range in the Racket documentation") returns the list of the [integers](https://morrison-lab.github.io/mcs/chapters/divisibility.html#def-integers) from `a` up to `b - 1`, and [`(remainder n d)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") is the remainder when `n` is divided by `d`.
>
> Define a Racket function `(divisors n)` that uses [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") to return the list of the positive integers that [divide](https://morrison-lab.github.io/mcs/chapters/divisibility.html#def-divides) the positive integer `n`.

> **NOTE:**
>
> *Solution 1*. No divisor of `n` is greater than `n`, so it is enough to test the integers from 1 to `n`. The test asks whether the remainder is 0:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (divisors n)
>   (filter (lambda (d) (= (remainder n d) 0))
>           (range 1 (+ n 1))))
> (divisors 28)
> ; '(1 2 4 7 14 28)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> divisors <- function(n) {
>   Filter(function(d) n %% d == 0, seq_len(n))
> }
> divisors(28)
> #> [1]  1  2  4  7 14 28
> ```

# 2 Sorting with two filters

Quicksort is a way to sort a list with recursion. Take the first element of the list, and split the other elements into two lists: the ones less than that first element, and the rest. Sort those two lists the same way, and put the first element between them.

[Figure 1](#fig-quicksort-tree) draws the lists that quicksort sorts on the way to sorting one list of six numbers.

> **NOTE:**
>
> **Example 1 (The lists that one quicksort sorts)** To sort the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of 5, 2, 8, 1, 9, and 3, quicksort splits the elements after the 5 into the list of 2, 1, and 3 and the list of 8 and 9. [Figure 1](#fig-quicksort-tree) shows those two lists as the children of the first one, and splits each of them in turn. The drawing stops at a list with no elements or one element, since such a list is already sorted.
>
> [![A tree with the list 5 2 8 1 9 3 at the root. Its children are the lists 2 1 3 and 8 9. The children of 2 1 3 are the lists 1 and 3. The children of 8 9 are the empty list and the list 9.](filtering_files/figure-html/quicksort-tree-plot-1.png)](filtering_files/figure-html/quicksort-tree-plot-1.png "Figure 1: Each list has below it the elements after its first one, split into the smaller ones and the rest.")
>
> Figure 1: Each list has below it the elements after its first one, split into the smaller ones and the rest.

> **NOTE:**
>
> **Exercise 2 (Quicksort)** [`(append L (list p) M)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") returns one list with the elements of `L`, then `p`, then the elements of `M`.
>
> Define a Racket function `(quicksort L)` that returns the numbers in the list `L` in order from least to greatest, using [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") twice, [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation"), and two recursive calls.

> **NOTE:**
>
> *Solution 2*. Each [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") makes one of the two shorter lists, and [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") puts the first element between their sorted versions:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (quicksort L)
>   (if (empty? L)
>       L
>       (let ([p (first L)])
>         (append
>          (quicksort (filter (lambda (x) (< x p)) (rest L)))
>          (list p)
>          (quicksort (filter (lambda (x) (>= x p)) (rest L)))))))
> (quicksort (list 5 2 8 1 9 3))
> ; '(1 2 3 5 8 9)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> quicksort <- function(x) {
>   if (length(x) == 0) {
>     return(x)
>   }
>   p <- x[1]
>   others <- x[-1]
>   c(
>     quicksort(others[others < p]),
>     p,
>     quicksort(others[others >= p])
>   )
> }
> quicksort(c(5, 2, 8, 1, 9, 3))
> #> [1] 1 2 3 5 8 9
> ```

> **NOTE:**
>
> [Exercise 2](#exr-quicksort) and [Solution 2](#sol-quicksort) are adapted from `quicksort` in “Defining Scheme Functions” (Handout 30), by Jerry Cain, Ben Newman, and David Hall, for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. Two calls of [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") replace the original’s helper function [`partition`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._partition%29%29 "partition in the Racket documentation"), and the recursion stops at an empty list, not at a list of at most one element. The wording, the list sorted, and the R version are new.

> **NOTE:**
>
> *Remark 1* (Reaching the empty list). Both recursive calls of `quicksort` take their elements from [`(rest L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation"), which is shorter than `L`. So every chain of calls reaches the empty list and stops. The same fact is what a proof that `quicksort` sorts every list needs: a [strong induction](https://morrison-lab.github.io/mcs/chapters/induction.html#def-strong-induction) on the length of `L` can assume that both calls sort their shorter lists.

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
