# Lists as sequences

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Building lists with cons and walking them with first and rest

Published

Last modified: 2027-01-01 15:29:45 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers lists in section 2.2.1, “Representing Sequences”. Mailund [\[2\]](#ref-mailund2023functional) covers them in the section “The General Sequence Object in R Is a List” in chapter 6. The examples and exercises on lists here were written for this course, not taken from either book. The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes defines lists and their length.

Racket’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") and R’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") hold values of any type in order. [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), and `reduce` take them as input.

# 1 Building and taking apart lists

> **NOTE:**
>
> **Example 1 (Building a list one pair at a time)** A [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) is either empty or a first element followed by a list of the rest. Racket builds the second kind with [`cons`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation"), one pair for each element, as [Figure 1](#fig-cons-cells) draws. [`(list 1 2 3)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") is a shorter way to write the same chain of three pairs.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define xs (cons 1 (cons 2 (cons 3 empty))))
> xs
> ; '(1 2 3)
> (equal? xs (list 1 2 3))
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> xs <- list(1, 2, 3)
> length(xs)
> #> [1] 3
> ```
>
> [![Three pairs of boxes in a row. The left boxes hold 1, 2, and 3. An arrow from the right box of each of the first two pairs points to the next pair, and the right box of the last pair holds a slash for the empty list.](lists_files/figure-html/cons-cells-plot-1.png)](lists_files/figure-html/cons-cells-plot-1.png "Figure 1: The list of 1, 2, and 3 as three cons pairs.")
>
> Figure 1: The list of 1, 2, and 3 as three [`cons`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation") pairs.

> **NOTE:**
>
> **Example 2 (Taking a list apart)** Racket takes the list `xs` from [Example 1](#exm-cons-list) apart again with [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation"), as in [taking a list apart](https://morrison-lab.github.io/mcs/chapters/recursion.html#exm-first-rest). [Figure 2](#fig-first-rest) marks the two parts on the pairs.
>
> ## Racket
>
> Show code
>
> ``` racket
> (first xs)
> ; 1
> (rest xs)
> ; '(2 3)
> (first (rest xs))
> ; 2
> (empty? (rest (rest (rest xs))))
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> xs[[1]]
> #> [1] 1
> length(xs[-1])
> #> [1] 2
> xs[-1][[1]]
> #> [1] 2
> length(xs[-1][-1][-1]) == 0
> #> [1] TRUE
> ```
>
> R stores a list as a vector of references to its elements rather than a chain of pairs, so `xs[-1]` builds a new vector for the rest of the list, where Racket’s `rest` hands back the pair that is already there.
>
> [![The three pairs holding 1, 2, and 3, as in the cons diagram. The label first sits above the box holding 1, and the label rest sits under the arrow from the first pair to the pair holding 2.](lists_files/figure-html/first-rest-plot-1.png)](lists_files/figure-html/first-rest-plot-1.png "Figure 2: first is the element in the first pair, and rest is the list its arrow points to.")
>
> Figure 2: [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") is the element in the first pair, and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") is the list its arrow points to.

> **NOTE:**
>
> Matthew Flatt shows how Racket represents lists in [Representing lists](https://www.youtube.com/watch?v=Y0TCjQ9XyKA) (5 min) [\[3\]](#ref-flatt2014htdplight).
>
> The Functional Craft of Programming takes lists apart with [`car`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._car%29%29 "car in the Racket documentation") and [`cdr`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cdr%29%29 "cdr in the Racket documentation") and builds them with [`cons`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation"), in [Racket Programming Part 1, from 1:28](https://www.youtube.com/watch?v=CLPphLbBP7w&t=88s) [\[4\]](#ref-functionalcraft2025racket).

# 2 Walking down a list

> **NOTE:**
>
> **Exercise 1 (Finding the element at a position)** Positions in a list are counted from 0, so the list [`(list 10 20 30)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") holds 20 at position 1. Assume that `n` is less than the length of `xs`.
>
> Define a Racket function `(element-at xs n)` that returns the element at position `n` of the list `xs`, taking the list apart with [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") and a [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) of `element-at`, not with [`list-ref`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list-ref%29%29 "list-ref in the Racket documentation").

> **NOTE:**
>
> *Solution 1*. Position 0 is the first element. Position `n` of `xs` is position `n - 1` of the rest of `xs`, so each call moves one pair along the list and one step down in `n`:
>
> Show code
>
> ``` racket
> (define (element-at xs n)
>   (if (= n 0)
>       (first xs)
>       (element-at (rest xs) (- n 1))))
> (element-at (list 10 20 30) 0)
> ; 10
> (element-at (list 10 20 30) 1)
> ; 20
> (element-at (list 10 20 30) 2)
> ; 30
> ```
>
> Racket’s built-in [`list-ref`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list-ref%29%29 "list-ref in the Racket documentation") does the same job.

> **NOTE:**
>
> **Exercise 2 (Ordering a recursion on a list)** Here, in shuffled order, are the lines of a definition of `(count-evens L)`, a function that returns how many elements of the list of [integers](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) `L` are even:
>
> Show code
>
> ``` racket
>         [else (count-evens (rest L))]))
>   (cond [(empty? L) 0]
> (define (count-evens L)
>         [(even? (first L)) (+ 1 (count-evens (rest L)))]
> ```
>
> Give an order of these lines that makes `(count-evens (list 1 2 3 4))` return 2.

> **NOTE:**
>
> *Solution 2*. Put the header first, then the test for an empty list, then the case where the first element is even, then the [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") case. Racket then returns 2:
>
> Show code
>
> ``` racket
> (define (count-evens L)
>   (cond [(empty? L) 0]
>         [(even? (first L)) (+ 1 (count-evens (rest L)))]
>         [else (count-evens (rest L))]))
> (count-evens (list 1 2 3 4))
> ; 2
> ```

> **NOTE:**
>
> *Remark 1* (The order of the lines is unique). In [Solution 2](#sol-count-evens-parsons), no other order works. The line that opens [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") also holds the empty-list test, so that test comes first. The [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") line has to come last, since it closes the [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") and the definition, and since [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") takes the first test that holds, and [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") always holds.

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[4\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

Back to top
