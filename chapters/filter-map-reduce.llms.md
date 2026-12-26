# Filter, map and reduce together

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Chaining steps on lists, and a map inside a map

Published

Last modified: 2026-12-25 22:14:25 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers these steps in section 2.2.3, “Sequences as Conventional Interfaces”. Mailund [\[2\]](#ref-mailund2023functional) covers them in chapter 6, in the section “Bringing the Functions Together”. The section on mapping inside a map is adapted from Jerry Cain’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Stanford, Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license, and the adaptation is shared under the same license. The notes in that section say what changed. The rest of this page was written for this course.

Many computations on a list are a filter, then a map, then a [reduction](#def-reduction).

# 1 Chaining the three steps

> **NOTE:**
>
> **Definition 1 (Reduction of a list)**  
>
> A **[reduction](https://en.wiktionary.org/wiki/reduction)** of a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) is a computation that combines all the elements of the list into one value [\[2, Ch. 6\]](#ref-mailund2023functional).

> **NOTE:**
>
> **Example 1 (Adding up the lengths of the long words)**  
>
> How many characters do the words of more than three letters in a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) have in total? [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") keeps those words, [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") replaces each one with its length, and [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") with [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is the [reduction](#def-reduction), which adds the lengths:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define words (list "a" "proof" "is" "never" "too" "long"))
> (define long-words
>   (filter (lambda (w) (> (string-length w) 3)) words))
> (map string-length long-words)
> ; '(5 5 4)
> (apply + (map string-length long-words))
> ; 14
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> words <- list("a", "proof", "is", "never", "too", "long")
> long_words <- Filter(function(w) nchar(w) > 3, words)
> word_lengths <- Map(nchar, long_words)
> Reduce(`+`, word_lengths)
> #> [1] 14
> ```

# 2 Mapping inside a map

One [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") handles each element of a list. When the work for one element is itself a [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), the result is a list of lists, and a [reduction](#def-reduction) with [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") joins them into one list.

> **NOTE:**
>
> **Exercise 1 (Grouping permutations by their last element)** A [permutation](https://morrison-lab.github.io/mcs/chapters/counting.html#def-permutation) of the elements of the Racket list [`(list 1 2 3)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") is a list of 1, 2, and 3 in some order, such as [`(list 2 3 1)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation"). The six permutations fall into three groups by their last element: the ones that end in 1, in 2, and in 3.
>
> What is left of each group when the last element is removed from each of its permutations?

> **NOTE:**
>
> *Solution 1*. Remove the last element from each [permutation](https://morrison-lab.github.io/mcs/chapters/counting.html#def-permutation) in a group, and the permutations of the other two elements are left. So each group is the permutations of the other two elements, each with the group’s element added at the end, as [Figure 1](#fig-permutations-by-last) draws.
>
> [![A tree whose root is labeled "all six". Its three children are labeled "ends in 1", "ends in 2", and "ends in 3". Under "ends in 1" are 2 3 1 and 3 2 1, under "ends in 2" are 1 3 2 and 3 1 2, and under "ends in 3" are 1 2 3 and 2 1 3.](filter-map-reduce_files/figure-html/permutations-by-last-plot-1.png)](filter-map-reduce_files/figure-html/permutations-by-last-plot-1.png "Figure 1: The six permutations of 1, 2, and 3, grouped by their last element.")
>
> Figure 1: The six permutations of 1, 2, and 3, grouped by their last element.

> **NOTE:**
>
> [Exercise 1](#exr-permutations-by-last) and its solution are adapted from the four-column table of permutations in Jerry Cain’s “Advanced Mapping, Apply, and Lambda” (Handout 32) for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. The original lists the permutations of four numbers by their first element. The wording and the figure are new.

The next step is to have Racket do the grouping, as [Exercise 2](#exr-all-permutations) asks. Two built-in functions help: [`(remove x L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._remove%29%29 "remove in the Racket documentation") returns `L` without its first element equal to `x`, and [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") joins any number of lists into one, in order, so [`(append (list 1) (list 2 3) (list 4))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation") returns `'(1 2 3 4)`.

> **NOTE:**
>
> **Exercise 2 (Listing every permutation)** `(all-permutations L)` is to return a list of all the [permutations](https://morrison-lab.github.io/mcs/chapters/counting.html#def-permutation) of a list `L` whose elements are all different. An empty list has one permutation, the empty list, so `(all-permutations (list))` returns `'(())`.
>
> For any other list, map over `L` a function that returns the group of permutations ending in one element, and then join the groups with [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") and [`append`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._append%29%29 "append in the Racket documentation").
>
> Define `all-permutations` in Racket.

> **NOTE:**
>
> *Solution 2*. One [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") makes a group for each element `x` of `L`. A second [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), inside the first, puts `x` at the end of each [permutation](https://morrison-lab.github.io/mcs/chapters/counting.html#def-permutation) of the other elements:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (all-permutations L)
>   (if (empty? L)
>       (list (list))
>       (apply append
>              (map (lambda (x)
>                     (map (lambda (p) (append p (list x)))
>                          (all-permutations (remove x L))))
>                   L))))
> (all-permutations (list 1 2 3))
> ; '((3 2 1) (2 3 1) (3 1 2) (1 3 2) (2 1 3) (1 2 3))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> all_permutations <- function(x) {
>   if (length(x) == 0) {
>     return(list(x))
>   }
>   groups <- lapply(seq_along(x), function(i) {
>     lapply(all_permutations(x[-i]), function(p) c(p, x[i]))
>   })
>   do.call(c, groups)
> }
> vapply(all_permutations(1:3), paste, character(1), collapse = " ")
> #> [1] "3 2 1" "2 3 1" "3 1 2" "1 3 2" "2 1 3" "1 2 3"
> ```

> **NOTE:**
>
> *Remark 1* (Joining the groups).
>
> On its own, the first [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") of [Solution 2](#sol-all-permutations) returns the groups themselves, which is a list of lists of lists:
>
> Show code
>
> ``` racket
> (define groups
>   (map (lambda (x)
>          (map (lambda (p) (append p (list x)))
>               (all-permutations (remove x (list 1 2 3)))))
>        (list 1 2 3)))
> groups
> ; '(((3 2 1) (2 3 1)) ((3 1 2) (1 3 2)) ((2 1 3) (1 2 3)))
> ```
>
> [`(apply append groups)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") is a [reduction](#def-reduction): it combines all the groups into one list.

> **NOTE:**
>
> [Exercise 2](#exr-all-permutations), its solution, and [Remark 1](#rem-append-groups) are adapted from the first version of [`permutations`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._permutations%29%29 "permutations in the Racket documentation") in Jerry Cain’s “Advanced Mapping, Apply, and Lambda” (Handout 32) for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. The function is renamed, puts each element last instead of first, and uses the built-in [`remove`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._remove%29%29 "remove in the Racket documentation") instead of its own. The wording and the R version are new.

> **NOTE:**
>
> *Remark 2* (Checking the count). By [Theorem 4 in Counting (Mathematics for Computational Sciences)](https://morrison-lab.github.io/mcs/chapters/counting.html#thm-permutations-count), a set of 4 elements has ${{4}!} = 24$ [permutations](https://morrison-lab.github.io/mcs/chapters/counting.html#def-permutation). Both `all-permutations` and Racket’s built-in [`permutations`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._permutations%29%29 "permutations in the Racket documentation") return that many:
>
> Show code
>
> ``` racket
> (length (all-permutations (list 1 2 3 4)))
> ; 24
> (length (permutations (list 1 2 3 4)))
> ; 24
> ```

# Definitions on this page

- [Definition 1 (Reduction of a list)](#def-reduction)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
