# Lists of lists

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Nested lists as trees, and functions that walk them

Published

Last modified: 2027-01-01 09:34:47 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers lists of lists in section 2.2.2, “Hierarchical Structures”. The two exercises and their solutions are adapted from Jerry Cain’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Stanford, Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license, and the adaptations are shared under the same license. The note after each solution says what changed. The rest of this page was written for this course.

A list whose elements may themselves be lists is a tree; a function that recurs on the elements, and on their elements in turn, walks the whole tree.

# 1 Nested lists as trees

[Figure 1](#fig-nested-list) draws a list that holds another list, which holds a third.

> **NOTE:**
>
> **Example 1 (A list as a tree)** The [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `nested` has three elements: 1, another list, and 4. In [Figure 1](#fig-nested-list), each list is a node whose children are its elements, and each element that is not a list is a leaf.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define nested
>   (list 1 (list 2 (list 3)) 4))
> (length nested)
> ; 3
> (list? (first (rest nested)))
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> nested <- list(1, list(2, list(3)), 4)
> length(nested)
> #> [1] 3
> is.list(nested[[2]])
> #> [1] TRUE
> ```
>
> [![A tree with a node labeled list at the root. Its children are the leaf 1, a second node labeled list, and the leaf 4. The children of the second node are the leaf 2 and a third node labeled list, whose only child is the leaf 3.](hierarchical-data_files/figure-html/nested-list-plot-1.png)](hierarchical-data_files/figure-html/nested-list-plot-1.png "Figure 1: The parse tree of the expression that makes nested, with one list node for each list.")
>
> Figure 1: The [parse tree](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-parse-tree) of the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) that makes `nested`, with one [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") node for each list.

# 2 Walking a nested list

[`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") stops at the elements of one list. Calling a function on each element that is itself a list carries the work to every level.

> **NOTE:**
>
> **Exercise 1 (Mapping over a nested list)** [`(map f L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") applies `f` to each element of `L`, even to an element that is itself a list.
>
> `(map-nested f L)` is to apply `f` instead to each element that is not a list, however deeply it is nested, and to return the results in a list with the same nesting as `L`. For example, `(map-nested string-length (list "set" (list "map" "union") (list (list "proof"))))` returns `'(3 (3 5) ((5)))`. [`(string-length s)`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string-length%29%29 "string-length in the Racket documentation") is the number of characters in `s`, and [`(list? x)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list~3f%29%29 "list? in the Racket documentation") is true when `x` is a list.
>
> Define `map-nested` in Racket.

> **NOTE:**
>
> *Solution 1*. [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") visits the elements of `L`. The [`lambda` expression](../chapters/anonymous-functions.llms.md#def-lambda) calls `map-nested` on an element that is a list, and `f` on any other element:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (map-nested f L)
>   (map (lambda (x)
>          (if (list? x)
>              (map-nested f x)
>              (f x)))
>        L))
> (map-nested string-length
>             (list "set" (list "map" "union") (list (list "proof"))))
> ; '(3 (3 5) ((5)))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> map_nested <- function(f, x) {
>   lapply(x, function(element) {
>     if (is.list(element)) map_nested(f, element) else f(element)
>   })
> }
> words <- list("set", list("map", "union"), list(list("proof")))
> str(map_nested(nchar, words))
> #> List of 3
> #>  $ : int 3
> #>  $ :List of 2
> #>   ..$ : int 3
> #>   ..$ : int 5
> #>  $ :List of 1
> #>   ..$ :List of 1
> #>   .. ..$ : int 5
> ```

> **NOTE:**
>
> Adapted from `map-everywhere`, Problem 5b of the practice final, and its solution (Handouts 38 and 38S) of Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107), taught by Jerry Cain (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license and shared under the same license. The function has a new name, and the wording, the example, and the R version are new.

> **NOTE:**
>
> *Remark 1* (Stopping without a written base case). `map-nested` has no test for an empty list, yet its recursion stops. Each [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) takes a list that sits inside the list before it, so the calls reach a list that holds no lists, and [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") makes no calls of `map-nested` there. An empty list is one such list: [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") returns it unchanged, as a call with [`add1`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._add1%29%29 "add1 in the Racket documentation") shows, since [`(add1 n)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._add1%29%29 "add1 in the Racket documentation") is `n + 1`:
>
> Show code
>
> ``` racket
> (map-nested add1 (list 1 (list) (list 2)))
> ; '(2 () (3))
> ```

The same recursion can also return one number for a whole nested list.

> **NOTE:**
>
> **Definition 1 (Depth of a nested list)** The **[depth](https://en.wiktionary.org/wiki/depth)** of a Racket [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value), such as a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), is
>
> $$\text{depth} =
> \begin{cases}
> 0, & \text{for a value that is not a list} \\
> 1, & \text{for an empty list} \\
> 1 + \text{the largest depth of an element}, & \text{for any other list.}
> \end{cases}
> \tag{1}$$

> **NOTE:**
>
> **Exercise 2 (Finding the depth of a nested list)** The list `nested` from [Example 1](#exm-nested-list) has [depth](#def-list-depth) 3.
>
> [`(apply max L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") returns the largest number in a nonempty list `L`, and [`(apply max 0 L)`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") puts 0 in front of the numbers first, so it works for an empty `L` too.
>
> Define a Racket function `(list-depth x)` that returns the depth of `x`, using [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"), [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation"), and [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation").

> **NOTE:**
>
> *Solution 2*. `list-depth` follows [Definition 1](#def-list-depth), and [Figure 2](#fig-list-depth) shows what it returns for each list in `nested`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (list-depth x)
>   (if (list? x)
>       (+ 1
>          (apply max 0
>                 (map list-depth x)))
>       0))
> (list-depth nested)
> ; 3
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> list_depth <- function(x) {
>   if (!is.list(x)) {
>     return(0)
>   }
>   1 + max(0, vapply(x, list_depth, numeric(1)))
> }
> list_depth(nested)
> #> [1] 3
> ```
>
> [![The tree of the nested list, with "depth 3" beside the root, "depth 2" beside the list inside it, and "depth 1" beside the innermost list, which holds only 3.](hierarchical-data_files/figure-html/list-depth-plot-1.png)](hierarchical-data_files/figure-html/list-depth-plot-1.png "Figure 2: The depth of each list in nested.")
>
> Figure 2: The [depth](#def-list-depth) of each list in `nested`.

> **NOTE:**
>
> Adapted from `depth` in Jerry Cain’s “Scheme: Functions As Data” (Handout 31) for Stanford’s [CS 107, Programming Paradigms](https://see.stanford.edu/Course/CS107) (Spring 2008), used under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license that [Stanford Engineering Everywhere](https://see.stanford.edu/) gives its course materials. This adaptation is shared under the same license. The original gives an empty list the [depth](#def-list-depth) 0 and assumes that no empty list is nested. Here an empty list has depth 1. The function is renamed, [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") takes an extra 0 in place of the test for an empty list, and the wording, the example, the figure, and the R version are new.

> **NOTE:**
>
> *Remark 2* (Combining the results of a recursion). In the Racket version of [Solution 2](#sol-list-depth), [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") finds the [depth](#def-list-depth) of each element, and [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") calls [`max`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") with 0 and those depths as its arguments. For `nested`, the elements have depths 0, 2, and 0, so its depth is 1 plus [`(max 0 0 2 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation"), which is 3.

# Definitions on this page

- [Definition 1 (Depth of a nested list)](#def-list-depth)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

Back to top
