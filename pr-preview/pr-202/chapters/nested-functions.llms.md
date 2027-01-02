# Nested functions and scope

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Functions defined inside other functions

Published

Last modified: 2027-01-01 22:47:49 (PST)

> **NOTE:**
>
> The notes on [nested functions](#def-nested-function) and [scope](#def-scope) follow section 1.1.8 of Abelson et al. [\[1\]](#ref-abelson1996structure) and chapter 4 of Mailund [\[2\]](#ref-mailund2023functional). The examples and exercises were written for this course, not taken from either book.

# 1 Nested functions

A function can need a helper that no other function uses.

> **NOTE:**
>
> **Definition 1 (Nested function)**  
>
> A **nested function** is a [function](../chapters/writing-functions.llms.md#def-program-function) defined inside the [body](../chapters/writing-functions.llms.md#def-function-body) of another function [\[3\]](#ref-wikipedia_nested_function). In Racket, its definition comes before the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) that gives the value of the outer function:
>
> ``` racket
> (define (outer x1 ... xn)
>   (define (inner y1 ... ym)
>     inner-result)
>   outer-result)
> ```
>
> The body of `outer` is everything after its first line, so it includes the definition of `inner`. The expression `outer-result` can use the name `inner`. Code outside `outer` cannot.

> **NOTE:**
>
> **Example 1 (A ring between two circles)** The ring in [Figure 1](#fig-ring) is the region between two circles with the same center. Its area is the area of the outer circle minus the area of the inner one: $9 \pi - \pi = 8 \pi \approx 25.13$.
>
> [![A shaded ring between an outer circle of radius 3 and an inner circle of radius 1 with the same center. An arrow from the center to each circle marks its radius.](nested-functions_files/figure-html/ring-plot-1.png)](nested-functions_files/figure-html/ring-plot-1.png "Figure 1: A ring with outer radius 3 and inner radius 1.")
>
> Figure 1: A ring with outer radius 3 and inner radius 1.

> **NOTE:**
>
> **Example 2 (A function for the area of a ring)**  
>
> `ring-area` finds the area of a ring ([Example 1](#exm-ring)) from its two radii. The [nested function](#def-nested-function) `circle-area` finds the area of a circle from its radius `r`. Racket and R both name $\pi$ [`pi`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28lib._racket%2Fmath..rkt%29._pi%29%29 "pi in the Racket documentation").
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (ring-area outer inner)
>   (define (circle-area r)
>     (* pi r r))
>   (- (circle-area outer)
>      (circle-area inner)))
> (ring-area 3 1)
> ; 25.132741228718345
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> ring_area <- function(outer, inner) {
>   circle_area <- function(r) {
>     pi * r * r
>   }
>   circle_area(outer) - circle_area(inner)
> }
> ring_area(3, 1)
> #> [1] 25.13274
> ```
>
> In R, `name <- function(parameters) { body }` defines a function, which returns the value of the last [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) in its [body](../chapters/writing-functions.llms.md#def-function-body).

> **NOTE:**
>
> *Remark 1* (Code outside a function cannot use the names of its nested functions).
>
> Calling `circle-area` from [Example 2](#exm-ring-area) outside `ring-area` stops with an error:
>
> ## Racket
>
> Show code
>
> ``` racket
> (circle-area 3)
> ; circle-area: undefined;
> ;  cannot reference an identifier before its definition
> ;   in module: top-level
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> circle_area(3)
> #> Error in `circle_area()`:
> #> ! could not find function "circle_area"
> ```
>
> So the rest of the [program](../chapters/functional-programming.llms.md#def-program) can reuse that name.

# 2 Scope

A [nested function](#def-nested-function) can use the names of the function around it.

> **NOTE:**
>
> **Definition 2 (Scope)**  
>
> The **scope** of a name is the part of a [program](../chapters/functional-programming.llms.md#def-program) where the name stands for what one definition gave it [\[1, Sec. 1.1.8\]](#ref-abelson1996structure), [\[4\]](#ref-wikipedia_scope), [\[5\]](#ref-wiktionary_scope).
>
> - The scope of a function’s [parameter](../chapters/writing-functions.llms.md#def-parameter) is the [body](../chapters/writing-functions.llms.md#def-function-body) of that function.
> - In Racket, the scope of a [nested function](#def-nested-function)’s name is the body of the function around it. In R, it is the part of that body after the line that defines the nested function.

> **NOTE:**
>
> *Remark 2* (Parameters that a nested function can use). The [body of a function](../chapters/writing-functions.llms.md#def-function-body) includes every function nested in it, so a [nested function](#def-nested-function) can use the [parameters](../chapters/writing-functions.llms.md#def-parameter) of the function around it. There is one exception. When the nested function has a parameter with the same name, the name stands for that parameter inside the nested function.

> **NOTE:**
>
> **Example 3 (A nested function that uses an outer parameter)**  
>
> `two-item-total` adds a sales tax to two prices, and returns their total. Its [nested function](#def-nested-function) `with-tax` has one [parameter](../chapters/writing-functions.llms.md#def-parameter), `price`, and uses the outer parameter `tax-rate`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (two-item-total a b tax-rate)
>   (define (with-tax price)
>     (* price (+ 1 tax-rate)))
>   (+ (with-tax a) (with-tax b)))
> (two-item-total 10 20 1/10)
> ; 33
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> two_item_total <- function(a, b, tax_rate) {
>   with_tax <- function(price) {
>     price * (1 + tax_rate)
>   }
>   with_tax(a) + with_tax(b)
> }
> two_item_total(10, 20, 1 / 10)
> #> [1] 33
> ```

> **NOTE:**
>
> **Example 4 (The names that each body can use)** [Figure 2](#fig-scope-boxes) shows the names that the two [bodies](../chapters/writing-functions.llms.md#def-function-body) in [Example 3](#exm-two-item-total) can use. `tax-rate` is a [parameter](../chapters/writing-functions.llms.md#def-parameter) of `two-item-total`. Its [scope](#def-scope) includes the body of `with-tax`.
>
> [![Two boxes, one inside the other. The outer box is the body of two-item-total, where the names a, b, tax-rate and with-tax can be used. The inner box is the body of with-tax, where the name price can be used too.](nested-functions_files/figure-html/scope-boxes-plot-1.png)](nested-functions_files/figure-html/scope-boxes-plot-1.png "Figure 2: The names defined in each body of two-item-total. The inner body can use the names in both boxes.")
>
> Figure 2: The names defined in each [body](../chapters/writing-functions.llms.md#def-function-body) of `two-item-total`. The inner body can use the names in both boxes.

> **NOTE:**
>
> **Example 5 (Replacing the outer parameters first)**  
>
> Evaluating `(two-item-total 10 20 1/10)` from [Example 3](#exm-two-item-total) starts as in [Definition: Defining a function in Racket](../chapters/writing-functions.llms.md#def-racket-define): each [parameter](../chapters/writing-functions.llms.md#def-parameter) in the [body](../chapters/writing-functions.llms.md#def-function-body) is replaced by its argument, everywhere in the parameter’s [scope](#def-scope). The scope of `tax-rate` includes the definition of `with-tax`, where `tax-rate` becomes `1/10`, the exact fraction one tenth:
>
> ``` racket
> (define (with-tax price)
>   (* price (+ 1 1/10)))
> (+ (with-tax 10) (with-tax 20))
> ```

> **NOTE:**
>
> **Example 6 (Evaluating the body of `two-item-total`)** [Figure 3](#fig-two-item-total-steps) shows the steps that follow the replacement in [Example 5](#exm-two-item-total-steps).
>
> [![Five boxes from top to bottom, joined by arrows: (+ (with-tax 10) (with-tax 20)), (+ (\* 10 (+ 1 1/10)) (\* 20 (+ 1 1/10))), (+ (\* 10 11/10) (\* 20 11/10)), (+ 11 22), and 33. The arrows are labeled "replace price by 10 and by 20", "(+ 1 1/10) is 11/10", "multiply in each part", and "(+ 11 22) is 33".](nested-functions_files/figure-html/two-item-total-steps-plot-1.png)](nested-functions_files/figure-html/two-item-total-steps-plot-1.png "Figure 3: The steps that evaluate the body of two-item-total.")
>
> Figure 3: The steps that evaluate the [body](../chapters/writing-functions.llms.md#def-function-body) of `two-item-total`.

> **NOTE:**
>
> **Exercise 1 (Moving a helper inside)** `(scaled-volume x y z factor)` multiplies each side of a box by `factor`, and returns the volume of the larger box:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (scale side factor)
>   (* side factor))
> (define (scaled-volume x y z factor)
>   (* (scale x factor) (scale y factor) (scale z factor)))
> (scaled-volume 1 2 3 2)
> ; 48
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> scale_side <- function(side, factor) {
>   side * factor
> }
> scaled_volume <- function(x, y, z, factor) {
>   scale_side(x, factor) *
>     scale_side(y, factor) *
>     scale_side(z, factor)
> }
> scaled_volume(1, 2, 3, 2)
> #> [1] 48
> ```
>
> Rewrite `scaled-volume` so that the helper is a [nested function](#def-nested-function) with only one [parameter](../chapters/writing-functions.llms.md#def-parameter).

> **NOTE:**
>
> *Solution 1*. Define the helper inside `scaled-volume`. The helper then does not need its own [parameter](../chapters/writing-functions.llms.md#def-parameter) for the factor, because its [body](../chapters/writing-functions.llms.md#def-function-body) is in the [scope](#def-scope) of the parameter `factor` of `scaled-volume`. The new version is `scaled-volume2`, since `scaled-volume` is taken:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (scaled-volume2 x y z factor)
>   (define (scale side)
>     (* side factor))
>   (* (scale x) (scale y) (scale z)))
> (scaled-volume2 1 2 3 2)
> ; 48
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> scaled_volume2 <- function(x, y, z, factor) {
>   scale_side <- function(side) {
>     side * factor
>   }
>   scale_side(x) * scale_side(y) * scale_side(z)
> }
> scaled_volume2(1, 2, 3, 2)
> #> [1] 48
> ```

# 3 Names defined twice

A [nested function](#def-nested-function) can reuse a name that the function around it already uses.

> **NOTE:**
>
> **Exercise 2 (Two parameters with the same name)** In this code, the outer function and the [nested function](#def-nested-function) each have a [parameter](../chapters/writing-functions.llms.md#def-parameter) named `x`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (f x)
>   (define (g x)
>     (* 10 x))
>   (+ x (g 2)))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> f <- function(x) {
>   g <- function(x) {
>     10 * x
>   }
>   x + g(2)
> }
> ```
>
> What does `(f 1)` return?

> **NOTE:**
>
> *Solution 2*. `(f 1)` returns 21:
>
> ## Racket
>
> Show code
>
> ``` racket
> (f 1)
> ; 21
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> f(1)
> #> [1] 21
> ```
>
> Inside `g`, the name `x` stands for the [parameter](../chapters/writing-functions.llms.md#def-parameter) of `g`, so `(g 2)` is [`(* 10 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation"), which is 20. In the last line of `f`, outside `g`, the name `x` stands for the parameter of `f`, which is 1. So replacing the parameter of `f` by 1 changes only that last line, and the sum is [`(+ 1 20)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation").

> **NOTE:**
>
> **Definition 3 (Shadowing)**  
>
> **Shadowing** is defining a name again inside the [scope](#def-scope) of an earlier definition of it [\[6\]](#ref-wikipedia_shadowing), [\[7\]](#ref-wiktionary_shadow). Listing a [parameter](../chapters/writing-functions.llms.md#def-parameter) counts as defining its name. In the scope of the inner definition, the name stands for what that definition gave it, and the inner definition is said to shadow the outer one. So the scope of the outer definition leaves out the scope of the inner one.

> **NOTE:**
>
> **Example 7 (The parameter `x` of `g`)** In [Exercise 2](#exr-same-name), the [parameter](../chapters/writing-functions.llms.md#def-parameter) `x` of `g` [shadows](#def-shadowing) the parameter `x` of `f`. [Figure 4](#fig-shadowing) shows which parameter `x` stands for in each part of `f`.
>
> [![Two boxes, one inside the other. The outer box is the body of f, where x is the parameter of f. It holds the line (+ x (g 2)). The inner box is the body of g, where x is the parameter of g. It holds the line (\* 10 x).](nested-functions_files/figure-html/shadowing-plot-1.png)](nested-functions_files/figure-html/shadowing-plot-1.png "Figure 4: What x stands for in each part of f.")
>
> Figure 4: What `x` stands for in each part of `f`.

> **TIP:**
>
> A [nested function](#def-nested-function) fits a helper that only one function uses, as `with-tax` in [Example 3](#exm-two-item-total) does. A helper that several functions use has to be defined outside them. Defining a helper outside also lets you test it by itself, since code outside the function cannot use the name of a nested one.

# Definitions on this page

- [Definition 1 (Nested function)](#def-nested-function)
- [Definition 2 (Scope)](#def-scope)
- [Definition 3 (Shadowing)](#def-shadowing)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wikipedia contributors, “Nested function — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Nested_function>

\[4\]

Wikipedia contributors, “Scope (computer programming) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Scope_(computer_programming)>

\[5\]

Wiktionary contributors, “Scope — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/scope>

\[6\]

Wikipedia contributors, “Variable shadowing — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Variable_shadowing>

\[7\]

Wiktionary contributors, “Shadow — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/shadow>

Back to top
