# Filtering sequences

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Keeping the elements that pass a test, and sorting with two filters

Published

Last modified: 2027-01-01 09:51:14 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in section 2.2.3, “Sequences as Conventional Interfaces”. Mailund [\[2\]](#ref-mailund2023functional) covers it in chapter 6, in the section “Filtering Sequences”. The section on sorting is adapted from [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Stanford, Spring 2008), taught by Jerry Cain, in a handout by Jerry Cain, Ben Newman, and David Hall, used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license, and the adaptation is shared under the same license. The notes in that section say what changed. The rest of this page was written for this course.

[`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps the elements of a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) that pass a test. [Example: `filter`](../chapters/mapping.llms.md#exm-filter) introduces it, after [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") in [Example: `map`](../chapters/mapping.llms.md#exm-map-filter).

# 1 Filtering a range of integers

A search through a range of integers is a [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"): list every candidate, and keep the ones that pass.

> **NOTE:**
>
> **Exercise 1 (Listing the divisors of a number)** Every positive integer that [divides](https://morrison-lab.github.io/mcs/chapters/divisibility.html#def-divides) a positive integer `n` is between 1 and `n`, and [`(range 1 (+ n 1))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._range%29%29 "range in the Racket documentation") returns the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of the integers from 1 to `n`. [`(remainder n d)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") returns the remainder when `n` is divided by `d`, so [`(remainder 12 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") returns 2.
>
> `(divisors n)` is to return the list of the positive integers that divide `n`.
>
> Define `divisors` in Racket, using [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation").

> **NOTE:**
>
> *Solution 1*. A positive integer `d` [divides](https://morrison-lab.github.io/mcs/chapters/divisibility.html#def-divides) `n` exactly when dividing `n` by `d` leaves the remainder 0. So [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps each `d` that passes that test:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (divisors n)
>   (filter (lambda (d) (= (remainder n d) 0))
>           (range 1 (+ n 1))))
> (divisors 12)
> ; '(1 2 3 4 6 12)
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
> divisors(12)
> #> [1]  1  2  3  4  6 12
> ```

> **NOTE:**
>
> **Example 1 (The divisors that `filter` keeps)**  
>
> [Figure 1](#fig-divisors) shows which [integers](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) from 1 to 12 the [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in [Solution 1](#sol-divisors) keeps when `n` is 12.
>
> [![A row of twelve squares numbered 1 to 12. The squares 1, 2, 3, 4, 6, and 12 are blue, for kept, and the other six are pale orange, for dropped.](filtering_files/figure-html/divisors-plot-1.png)](filtering_files/figure-html/divisors-plot-1.png "Figure 1: The integers from 1 to 12, and the ones that (divisors 12) keeps.")
>
> Figure 1: The integers from 1 to 12, and the ones that `(divisors 12)` keeps.

# 2 Sorting with two filters

Comparing the other elements of a list with one of them splits them in two: the ones that go before that one in sorted order, and the ones that go after it.

> **NOTE:**
>
> **Exercise 2 (Splitting a list around its first element)** The [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `scores` starts with 4:
>
> Show code
>
> ``` racket
> (define scores (list 4 1 5 3 8 7 0 12))
> ```
>
> Sorting `scores` from least to greatest puts some of its other elements before that 4.
>
> Give a [Racket expression](../chapters/writing-functions.llms.md#def-racket-expression) that uses [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") to return the list of those elements.

> **NOTE:**
>
> *Solution 2*. In sorted order, an element of `scores` goes before 4 when it is less than 4, so the first [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") below returns the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of those elements. The second [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), with the opposite test, returns the elements that go after 4. Both filters read [`(rest scores)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation"), which leaves out the first element, 4 itself:
>
> ## Racket
>
> Show code
>
> ``` racket
> (filter (lambda (x) (< x 4)) (rest scores))
> ; '(1 3 0)
> (filter (lambda (x) (>= x 4)) (rest scores))
> ; '(5 8 7 12)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> scores <- c(4, 1, 5, 3, 8, 7, 0, 12)
> Filter(function(x) x < 4, scores[-1])
> #> [1] 1 3 0
> Filter(function(x) x >= 4, scores[-1])
> #> [1]  5  8  7 12
> ```

> **NOTE:**
>
> [Exercise 2](#exr-pivot-split) and its solution are adapted from `partition` in “Defining Scheme Functions” (Handout 30), by Jerry Cain, Ben Newman, and David Hall, for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. The original returns both lists from one recursive function. Each list now comes from its own [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"). The wording and the R version are new.

> **NOTE:**
>
> **Definition 1 (Pivot of a sort)**  
>
> In sorting a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), a **pivot** is an element of the list with which the other elements are compared, to split them into the ones that go before it and the ones that go after it [\[3\]](#ref-wikipedia_quicksort).

> **NOTE:**
>
> **Example 2 (The pivot 4)**  
>
> In [Solution 2](#sol-pivot-split), the [pivot](#def-pivot) is 4. The elements 1, 3, and 0 go before it, and the elements 5, 8, 7, and 12 go after it.

Neither list in [Solution 2](#sol-pivot-split) is sorted yet, because [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps the elements in the order it finds them. Splitting each of the two lists again, in the same way, sorts the whole list.

> **NOTE:**
>
> **Definition 2 (Quicksort)**  
>
> **Quicksort** is the [recursive algorithm](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) that sorts a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of numbers from least to greatest by these steps [\[3\]](#ref-wikipedia_quicksort), [\[4\]](#ref-hoare1962quicksort), [\[5\]](#ref-wiktionary_quicksort):
>
> 1.  If the list has no elements or one element, return it.
> 2.  Otherwise, choose a [pivot](#def-pivot), and split the other elements into the ones less than the pivot and the rest.
> 3.  Sort each of those two lists by quicksort.
> 4.  Join the first sorted list, the pivot, and the second sorted list, in that order.

> **NOTE:**
>
> **Example 3 (The calls that sort eight numbers)** [Figure 2](#fig-quicksort-calls) draws every [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) that [quicksort](#def-quicksort) sorts on the way to sorting `scores`, when each [pivot](#def-pivot) is the first element of its list. Under each list that it splits are the two lists from the split, which leave out the pivot. A list with no elements or one element is not split.
>
> [![A tree whose root is the list 4 1 5 3 8 7 0 12. Its children are 1 3 0 and 5 8 7 12. The children of 1 3 0 are 0 and 3. The children of 5 8 7 12 are an empty list and 8 7 12, and the children of 8 7 12 are 7 and 12.](filtering_files/figure-html/quicksort-calls-plot-1.png)](filtering_files/figure-html/quicksort-calls-plot-1.png "Figure 2: The lists that quicksort sorts, starting from scores.")
>
> Figure 2: The lists that [quicksort](#def-quicksort) sorts, starting from `scores`.

> **NOTE:**
>
> **Exercise 3 (Writing quicksort with two filters)** `(quicksort L)` is to sort a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of numbers `L` from least to greatest by [quicksort](#def-quicksort), with the first element of `L` as the [pivot](#def-pivot).
>
> [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") joins any number of lists into one, in order, so [`(append (list 6 2) (list 9))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") returns `'(6 2 9)`.
>
> Define `quicksort` in Racket, using [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") to split the list and [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") to join the results.

> **NOTE:**
>
> *Solution 3*. Each step of [Definition 2](#def-quicksort) becomes one part of the function. The [pivot](#def-pivot) `p` goes into a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of its own, because [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") joins lists:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (quicksort L)
>   (if (<= (length L) 1)
>       L
>       (let ([p (first L)]
>             [others (rest L)])
>         (append (quicksort (filter (lambda (x) (< x p)) others))
>                 (list p)
>                 (quicksort (filter (lambda (x) (>= x p)) others))))))
> (quicksort scores)
> ; '(0 1 3 4 5 7 8 12)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> quicksort <- function(x) {
>   if (length(x) <= 1) {
>     return(x)
>   }
>   p <- x[1]
>   others <- x[-1]
>   c(
>     quicksort(Filter(function(y) y < p, others)),
>     p,
>     quicksort(Filter(function(y) y >= p, others))
>   )
> }
> quicksort(scores)
> #> [1]  0  1  3  4  5  7  8 12
> ```

> **NOTE:**
>
> [Exercise 3](#exr-quicksort) and its solution are adapted from `quicksort` in “Defining Scheme Functions” (Handout 30), by Jerry Cain, Ben Newman, and David Hall, for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. The list `scores` of [Exercise 2](#exr-pivot-split) is that handout’s first test of `quicksort`. The original splits the list with its own `partition` function, which two calls of [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") replace. The wording, the figure of the calls, and the R version are new.

> **NOTE:**
>
> *Remark 1* (Leaving out the pivot makes the recursion stop).
>
> In [Solution 3](#sol-quicksort), the two filters read `others`, which leaves out the [pivot](#def-pivot), so each [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) gets a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) shorter than `L`. A list can only get shorter so many times before it has one element or none, and then `quicksort` returns without calling itself.
>
> If the second [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") read `L` instead, it would keep the pivot, and sorting [`(list 1 2)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") would call `quicksort` on [`(list 1 2)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") again, without end.

> **NOTE:**
>
> *Remark 2* (Proving that quicksort sorts every list). In [Solution 3](#sol-quicksort), both [recursive calls](../chapters/recursive-functions.llms.md#def-recursive-call) get lists shorter than `L`, so a proof that `quicksort` sorts every [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of numbers can use [strong induction](https://morrison-lab.github.io/mcs/chapters/induction.html#def-strong-induction) on the length of the list: the proof for `L` may assume that both calls sort their lists.

> **NOTE:**
>
> **Exercise 4 (Sorting a list with a repeated number)** Suppose the second [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in the `quicksort` of [Solution 3](#sol-quicksort) tested [`(> x p)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3e%29%29 "> in the Racket documentation") instead of [`(>= x p)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3e~3d%29%29 ">= in the Racket documentation").
>
> What would `(quicksort (list 3 1 3 2))` return?

> **NOTE:**
>
> *Solution 4*. `quicksort` would return the sorted [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) with one 3 missing. The first 3 is the [pivot](#def-pivot), and the other 3 is neither less than 3 nor greater than 3, so both filters drop it.
>
> With [`>=`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3e~3d%29%29 ">= in the Racket documentation") in the second [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), as in [Solution 3](#sol-quicksort), every other element passes exactly one of the two tests, so none is lost.

> **NOTE:**
>
> **Example 4 (Quicksort with two strict tests)**  
>
> `quicksort-strict` is the `quicksort` of [Solution 3](#sol-quicksort) with [`>`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3e%29%29 "> in the Racket documentation") in place of [`>=`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3e~3d%29%29 ">= in the Racket documentation"):
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (quicksort-strict L)
>   (if (<= (length L) 1)
>       L
>       (let ([p (first L)]
>             [others (rest L)])
>         (append (quicksort-strict
>                  (filter (lambda (x) (< x p)) others))
>                 (list p)
>                 (quicksort-strict
>                  (filter (lambda (x) (> x p)) others))))))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> quicksort_strict <- function(x) {
>   if (length(x) <= 1) {
>     return(x)
>   }
>   p <- x[1]
>   others <- x[-1]
>   c(
>     quicksort_strict(Filter(function(y) y < p, others)),
>     p,
>     quicksort_strict(Filter(function(y) y > p, others))
>   )
> }
> ```

> **NOTE:**
>
> **Example 5 (The repeated number that strict tests lose)**  
>
> In `quicksort-strict` from [Example 4](#exm-quicksort-strict), an element equal to the [pivot](#def-pivot) passes neither test. So `quicksort-strict` loses one 3 from the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of 3, 1, 3, and 2. The `quicksort` of [Solution 3](#sol-quicksort) keeps both:
>
> ## Racket
>
> Show code
>
> ``` racket
> (quicksort-strict (list 3 1 3 2))
> ; '(1 2 3)
> (quicksort (list 3 1 3 2))
> ; '(1 2 3 3)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> quicksort_strict(c(3, 1, 3, 2))
> #> [1] 1 2 3
> quicksort(c(3, 1, 3, 2))
> #> [1] 1 2 3 3
> ```

# Definitions on this page

- [Definition 1 (Pivot of a sort)](#def-pivot)
- [Definition 2 (Quicksort)](#def-quicksort)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wikipedia contributors, “Quicksort — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Quicksort>

\[4\]

C. A. R. Hoare, “Quicksort,” *The Computer Journal*, vol. 5, no. 1, pp. 10–16, 1962, doi: [10.1093/comjnl/5.1.10](https://doi.org/10.1093/comjnl/5.1.10).

\[5\]

Wiktionary contributors, “Quicksort — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/quicksort>

Back to top
