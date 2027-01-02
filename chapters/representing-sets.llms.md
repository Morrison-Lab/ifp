# Sets as lists and trees

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

How the order of the elements changes the work of a search

Published

Last modified: 2027-01-02 00:33:52 (PST)

> **NOTE:**
>
> The [representation of a set as a list](#def-set-as-list) follows section 2.3.3 of Abelson et al. [\[1\]](#ref-abelson1996structure), and three functions are adapted from that section, used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. The notes beside those functions say what changed. The section on [search trees](#sec-search-trees) follows its account of sets as binary trees, with different numbers and a new figure. The other examples and exercises were written for this course.

# 1 Sets as unordered lists

A [program](../chapters/functional-programming.llms.md#def-program) can store a [set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-set) of numbers as a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of its elements.

> **NOTE:**
>
> **Definition 1 (List that represents a set)**  
>
> A [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) **represents** a finite [set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-set) when the elements of the list are exactly the elements of the set, and no element is in the list twice [\[1, Sec. 2.3.3\]](#ref-abelson1996structure).
>
> The empty list represents the [empty set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-empty-set).

> **NOTE:**
>
> **Example 1 (Lists that represent a set of three numbers)** [Figure 1](#fig-set-as-list) shows four lists beside the set ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$. The first two [represent](#def-set-as-list) it. The third has 1 twice, and the last lacks 3, so neither of them represents it.
>
> [![Four rows, one for each list. (list 1 2 3) and (list 3 1 2) are marked "represents the set". (list 1 2 1 3) is marked "1 is there twice". (list 1 2) is marked "3 is missing".](representing-sets_files/figure-html/set-as-list-plot-1.png)](representing-sets_files/figure-html/set-as-list-plot-1.png "Figure 1: Which lists represent the set {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}.")
>
> Figure 1: Which lists [represent](#def-set-as-list) the set ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Exercise 1 (Testing whether a number is in a set)** Suppose that `x` is a number and that `xs` [represents](#def-set-as-list) a set of numbers, as a list. In R, `xs[1]` is the first element of `xs`, and `xs[-1]` is the rest.
>
> Define a recursive function `(in-set? x xs)` that returns true when `x` is in the set, and false when it is not.

> **NOTE:**
>
> *Solution 1*. No number is in the empty set. Otherwise, `x` is in the set when it is the first element of the list or is in the rest of the list:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (in-set? x xs)
>   (cond [(empty? xs) #f]
>         [(= x (first xs)) #t]
>         [else (in-set? x (rest xs))]))
> (in-set? 2 (list 3 1 2))
> ; #t
> (in-set? 5 (list 3 1 2))
> ; #f
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> in_set <- function(x, xs) {
>   if (length(xs) == 0) {
>     FALSE
>   } else if (x == xs[1]) {
>     TRUE
>   } else {
>     in_set(x, xs[-1])
>   }
> }
> in_set(2, c(3, 1, 2))
> #> [1] TRUE
> in_set(5, c(3, 1, 2))
> #> [1] FALSE
> ```
>
> R’s built-in `x %in% xs` gives the same answers.

> **NOTE:**
>
> The function `in-set?` in [Solution 1](#sol-in-list-set) is adapted from `element-of-set?` in section 2.3.3 of Abelson et al. [\[1\]](#ref-abelson1996structure), used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. It is changed to Racket’s list functions and to numbers, and translated to R.

> **NOTE:**
>
> **Exercise 2 (The intersection of two sets)** Suppose that the lists `xs` and `ys` [represent](#def-set-as-list) sets of numbers. [`(filter keep? xs)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") returns the list of the elements of `xs` for which `keep?` returns true, as in [Example: `filter`](../chapters/mapping.llms.md#exm-filter).
>
> Define a function `(intersect-sets xs ys)` that returns a list that represents the [intersection](https://morrison-lab.github.io/mcs/chapters/set-operations.html#def-intersection) of the two sets, using [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") and `in-set?` from [Solution 1](#sol-in-list-set).

> **NOTE:**
>
> *Solution 2*. The [intersection](https://morrison-lab.github.io/mcs/chapters/set-operations.html#def-intersection) holds the elements of the first set that are also in the second:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (intersect-sets xs ys)
>   (filter (lambda (x) (in-set? x ys)) xs))
> (intersect-sets (list 7 1 4 3) (list 8 3 5 7))
> ; '(7 3)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> intersect_sets <- function(xs, ys) {
>   Filter(function(x) in_set(x, ys), xs)
> }
> intersect_sets(c(7, 1, 4, 3), c(8, 3, 5, 7))
> #> [1] 7 3
> ```
>
> No element of `xs` is there twice, so no element of the result is there twice.

> **NOTE:**
>
> *Remark 1* (Joining two lists does not give the union).
>
> A list for the [union](https://morrison-lab.github.io/mcs/chapters/set-operations.html#def-union) of two sets has to hold every element of each list, but only once. Joining the two lists puts each shared element in twice:
>
> ## Racket
>
> Show code
>
> ``` racket
> (append (list 7 1 4 3) (list 8 3 5 7))
> ; '(7 1 4 3 8 3 5 7)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> c(c(7, 1, 4, 3), c(8, 3, 5, 7))
> #> [1] 7 1 4 3 8 3 5 7
> ```
>
> Here 7 and 3 are repeated, so the joined list does not [represent](#def-set-as-list) a set.

> **NOTE:**
>
> **Example 2 (Two lists for one set)**  
>
> [`equal?`](https://docs.racket-lang.org/reference/Equality.html#%28def._%28%28quote._~23~25kernel%29._equal~3f%29%29 "equal? in the Racket documentation") in Racket and [`identical()`](https://rdrr.io/r/base/identical.html) in R test whether two [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) have the same elements in the same order:
>
> ## Racket
>
> Show code
>
> ``` racket
> (equal? (list 1 2 3) (list 3 1 2))
> ; #f
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> identical(c(1, 2, 3), c(3, 1, 2))
> #> [1] FALSE
> ```
>
> Both lists [represent](#def-set-as-list) the [set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-set) ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$, but the test returns false.

> **NOTE:**
>
> **Exercise 3 (Different lists for the same set)** Two [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) can [represent](#def-set-as-list) the same [set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-set) with their elements in different orders, as in [Example 2](#exm-list-order). [`(sort xs <)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._sort%29%29 "sort in the Racket documentation") in Racket and `sort(xs)` in R return the elements of `xs` in increasing order.
>
> Define a function `(same-set? xs ys)` that uses sorting to test whether two lists represent the same set of numbers.

> **NOTE:**
>
> *Solution 3*. Two lists that [represent](#def-set-as-list) the same set differ only in the order of their elements. Sorting removes that difference:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (same-set? xs ys)
>   (equal? (sort xs <) (sort ys <)))
> (same-set? (list 1 2 3) (list 3 1 2))
> ; #t
> (same-set? (list 1 2 3) (list 3 1 4))
> ; #f
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> same_set <- function(xs, ys) {
>   identical(sort(xs), sort(ys))
> }
> same_set(c(1, 2, 3), c(3, 1, 2))
> #> [1] TRUE
> same_set(c(1, 2, 3), c(3, 1, 4))
> #> [1] FALSE
> ```
>
> In Racket, [`(equal? 1 1.0)`](https://docs.racket-lang.org/reference/Equality.html#%28def._%28%28quote._~23~25kernel%29._equal~3f%29%29 "equal? in the Racket documentation") is false, so this version needs both lists to write a number the same way.

# 2 Sets as increasing lists

Keeping the elements in increasing order lets a search stop early and an intersection compare fewer pairs.

> **NOTE:**
>
> **Exercise 4 (Stopping a search early)** Suppose that the elements of a list `xs` are in increasing order, and that `xs` [represents](#def-set-as-list) a set of numbers. For example, a search for 5 in [`(list 1 3 4 7 9)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") can stop at 7: every later element is larger still.
>
> Define a function `in-increasing?` that returns the same answers as `in-set?` from [Solution 1](#sol-in-list-set) for such a list, stops as early as it can, and compares `x` with each element at most twice.

> **NOTE:**
>
> *Solution 4*. While `x` is larger than the first element, it can only be in the rest of the list. Once it is not larger, it is smaller than every later element, so it is in the set exactly when it equals the first element:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (in-increasing? x xs)
>   (cond [(empty? xs) #f]
>         [(> x (first xs)) (in-increasing? x (rest xs))]
>         [else (= x (first xs))]))
> (in-increasing? 5 (list 1 3 4 7 9))
> ; #f
> (in-increasing? 7 (list 1 3 4 7 9))
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> in_increasing <- function(x, xs) {
>   if (length(xs) == 0) {
>     FALSE
>   } else if (x > xs[1]) {
>     in_increasing(x, xs[-1])
>   } else {
>     x == xs[1]
>   }
> }
> in_increasing(5, c(1, 3, 4, 7, 9))
> #> [1] FALSE
> in_increasing(7, c(1, 3, 4, 7, 9))
> #> [1] TRUE
> ```

> **NOTE:**
>
> The function `in-increasing?` in [Solution 4](#sol-in-increasing-list) is adapted from `element-of-set?` for ordered lists in section 2.3.3 of Abelson et al. [\[1\]](#ref-abelson1996structure), used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. It is changed to Racket’s list functions, and translated to R. It also tests for a larger number first, which saves comparisons.

> **NOTE:**
>
> **Example 3 (Counting the comparisons in each search)**  
>
> Take the set of the ten even numbers from 2 to 20. [Figure 2](#fig-search-counts) counts the comparisons that two [functions](../chapters/writing-functions.llms.md#def-program-function) make when they search it for each number from 1 to 21: `in-set?` from [Solution 1](#sol-in-list-set) on an unordered [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), and `in-increasing?` from [Solution 4](#sol-in-increasing-list) on the list in increasing order.
>
> [![Two panels of points, one for each function. Horizontal axis: the number searched for, from 1 to 21. Vertical axis: the comparisons made, from 0 to 11. For in-set?, every odd number, which is not in the set, takes 10, and the even numbers take from 1 to 10 in no order. For in-increasing?, the count climbs in steps from 2 to 11 as the number searched for grows, for odd and even numbers alike, and 21 takes 10.](representing-sets_files/figure-html/search-counts-plot-1.png)](representing-sets_files/figure-html/search-counts-plot-1.png "Figure 2: The comparisons of two numbers that each search makes in a set of ten.")
>
> Figure 2: The comparisons of two numbers that each search makes in a set of ten.

> **NOTE:**
>
> **Example 4 (The average number of comparisons)**  
>
> In [Example 3](#exm-search-counts), the average number of comparisons depends on whether the number searched for is in the [set](https://morrison-lab.github.io/mcs/chapters/sets.html#def-set), the even numbers from 2 to 20:
>
> | Search           | in the set | not in the set |
> |:-----------------|-----------:|---------------:|
> | `in-set?`        |        5.5 |             10 |
> | `in-increasing?` |        6.5 |            6.8 |
>
> Table 1: The average number of comparisons in each search.
>
> On average, `in-increasing?` makes 1 more comparison when the number is in the set, and 3.2 fewer when it is not.

> **NOTE:**
>
> **Exercise 5 (Intersecting two increasing lists)** The lists `xs` and `ys` [represent](#def-set-as-list) sets of numbers, and the elements of each are in increasing order. Suppose that the first element of `xs` is less than the first element of `ys`. Then it is less than every element of `ys`, so it is not in the intersection.
>
> Define a function `(intersect-increasing xs ys)` that uses this idea to return the [intersection](https://morrison-lab.github.io/mcs/chapters/set-operations.html#def-intersection) as an increasing list, comparing only the first elements of the two lists in each call.

> **NOTE:**
>
> *Solution 5*. When the first elements are equal, that number is in the intersection. Otherwise, the smaller of the two is not, and the function drops it:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (intersect-increasing xs ys)
>   (cond [(or (empty? xs) (empty? ys)) empty]
>         [(= (first xs) (first ys))
>          (cons (first xs)
>                (intersect-increasing (rest xs) (rest ys)))]
>         [(< (first xs) (first ys))
>          (intersect-increasing (rest xs) ys)]
>         [else (intersect-increasing xs (rest ys))]))
> (intersect-increasing (list 1 3 4 7) (list 3 5 7 8))
> ; '(3 7)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> intersect_increasing <- function(xs, ys) {
>   if (length(xs) == 0 || length(ys) == 0) {
>     numeric(0)
>   } else if (xs[1] == ys[1]) {
>     c(xs[1], intersect_increasing(xs[-1], ys[-1]))
>   } else if (xs[1] < ys[1]) {
>     intersect_increasing(xs[-1], ys)
>   } else {
>     intersect_increasing(xs, ys[-1])
>   }
> }
> intersect_increasing(c(1, 3, 4, 7), c(3, 5, 7, 8))
> #> [1] 3 7
> ```

> **NOTE:**
>
> The function `intersect-increasing` in [Solution 5](#sol-intersect-increasing) is adapted from `intersection-set` for ordered lists in section 2.3.3 of Abelson et al. [\[1\]](#ref-abelson1996structure), used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. It is changed to Racket’s list functions, and translated to R.

> **NOTE:**
>
> **Example 5 (The calls that intersect two lists of four numbers)**  
>
> [Figure 3](#fig-intersect-steps) shows the two lists in each call of `intersect-increasing` from [Solution 5](#sol-intersect-increasing), for the lists [`(list 1 3 4 7)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") and [`(list 3 5 7 8)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation").
>
> [![A table with one row for each call, and columns Call, xs, ys, and First elements. Call 1: 1 3 4 7 and 3 5 7 8, drop 1. Call 2: 3 4 7 and 3 5 7 8, keep 3. Call 3: 4 7 and 5 7 8, drop 4. Call 4: 7 and 5 7 8, drop 5. Call 5: 7 and 7 8, keep 7. Call 6: empty and 8, stop.](representing-sets_files/figure-html/intersect-steps-plot-1.png)](representing-sets_files/figure-html/intersect-steps-plot-1.png "Figure 3: The two lists in each call, and what happens to their first elements.")
>
> Figure 3: The two lists in each call, and what happens to their first elements.

> **NOTE:**
>
> **Example 6 (The comparisons for two lists of ten numbers)**  
>
> Every call of `intersect-increasing` from [Solution 5](#sol-intersect-increasing) but the last drops at least one element from one of the [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list). Two lists of ten numbers hold 20 elements, and the calls stop once either list is empty, so at most 19 calls compare first elements. Each of them tests [`=`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") first, and tests [`<`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3c%29%29 "< in the Racket documentation") only when the numbers differ, so it makes at most two comparisons. The total is at most 38 comparisons. `intersect-sets` from [Solution 2](#sol-set-intersection) can make 100 comparisons: one with each of the ten numbers in the second list, for each of the ten in the first.

# 3 Sets as search trees

A [tree](https://morrison-lab.github.io/dsc/chapters/trees.html#def-tree) can let a search leave out about half of the remaining numbers at each step.

> **NOTE:**
>
> **Definition 2 (Binary search tree)**  
>
> A **binary search tree** is a [binary tree](https://morrison-lab.github.io/dsc/chapters/binary-trees.html#def-binary-tree) with a number at each [vertex](https://morrison-lab.github.io/mcs/chapters/functions.html#def-graph), where, for each vertex:
>
> - every number in its left [subtree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-subtree) is smaller than its own number, and
> - every number in its right subtree is larger [\[2\]](#ref-wikipedia_binary_search_tree).

> **NOTE:**
>
> **Example 7 (Searching a tree of seven numbers)** [Figure 4](#fig-search-tree) draws a [binary search tree](#def-search-tree) for the set ${\mathopen{}\left\{1, 3, 4, 6, 8, 9, 12\right\}\mathclose{}}$. A search for 4 starts at the top. Since 4 is less than 6, it can only be on the left, so the search goes to 3. Since 4 is greater than 3, the search goes right, and finds 4.
>
> [![A tree with 6 at the top. Below 6 are 3 on the left and 9 on the right. Below 3 are 1 and 4, and below 9 are 8 and 12. The path from 6 to 3 to 4 is highlighted.](representing-sets_files/figure-html/search-tree-plot-1.png)](representing-sets_files/figure-html/search-tree-plot-1.png "Figure 4: A binary search tree for seven numbers, with the search for 4 in blue.")
>
> Figure 4: A [binary search tree](#def-search-tree) for seven numbers, with the search for 4 in blue.

> **NOTE:**
>
> **Example 8 (The most numbers that a search looks at)**  
>
> In the [binary search tree](#def-search-tree) of [Example 7](#exm-search-tree), each step of a search leaves out one side of what remains. The tree has 3 levels, so no search in it looks at more than 3 numbers, while a search for 12 with the `in-increasing?` of [Solution 4](#sol-in-increasing-list), in the increasing [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of the tree’s 7 numbers, looks at all 7.

> **NOTE:**
>
> *Remark 2* (The shape of the tree matters). The set ${\mathopen{}\left\{1, 3, 4, 6, 8, 9, 12\right\}\mathclose{}}$ of [Example 7](#exm-search-tree) has other [binary search trees](#def-search-tree). One of them has 1 at the top, and each larger number to the right below the one before it. A search for 12 in that tree looks at all 7 numbers, as a search of the increasing list does.

# Definitions on this page

- [Definition 1 (List that represents a set)](#def-set-as-list)
- [Definition 2 (Binary search tree)](#def-search-tree)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

Wikipedia contributors, “Binary search tree — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Binary_search_tree>

Back to top
