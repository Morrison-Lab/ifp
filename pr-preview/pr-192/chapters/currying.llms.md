# Currying

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Taking arguments one at a time

Published

Last modified: 2027-01-01 00:17:27 (PST)

> **NOTE:**
>
> The notes on [currying](#def-currying) follow the section “Currying” of chapter 5, “[Higher-Order Functions](../chapters/higher-order-functions.llms.md#def-higher-order)”, of Mailund [\[1\]](#ref-mailund2023functional). Section 1.3.4 of Abelson et al. [\[2\]](#ref-abelson1996structure) covers functions that return functions. The function `curry-two` is the usual one for this job, and the examples, the exercises, and the figure were written for this course.

# 1 One argument at a time

Some functions take one argument, and return a function that takes the next one.

> **NOTE:**
>
> **Definition 1 (Currying)** Let $f$ be a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of two arguments, one from a set $X$ and one from a set $Y$. **Currying** $f$ is making the function $g$ that takes an $x \in X$ and returns a function of $y \in Y$, where
>
> $$g(x)(y) = f(x, y) \tag{1}$$
>
> for every $x \in X$ and every $y \in Y$ [\[3\]](#ref-wikipedia_currying), [\[4\]](#ref-wiktionary_currying). The function $g$ is called the curried form of $f$. It is a [higher-order function](../chapters/higher-order-functions.llms.md#def-higher-order), because its value is a function.

> **NOTE:**
>
> **Example 1 (The area of a rectangle, one side at a time)**  
>
> `area` takes the width and the height of a rectangle together. Its [curried](#def-currying) form, `curried-area`, takes only the width. It returns a function that takes the height:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (area width height)
>   (* width height))
> (define (curried-area width)
>   (lambda (height) (* width height)))
> (area 3 5)
> ; 15
> ((curried-area 3) 5)
> ; 15
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> area <- function(width, height) {
>   width * height
> }
> curried_area <- function(width) {
>   function(height) width * height
> }
> area(3, 5)
> #> [1] 15
> curried_area(3)(5)
> #> [1] 15
> ```

> **NOTE:**
>
> **Example 2 (One step and two steps to an area)** [Figure 1](#fig-curried-area) shows the two calls of [Example 1](#exm-curried-area). `(curried-area 3)` remembers that the width is 3, as `(adder 3)` in [Example: A function that returns a function](../chapters/closures.llms.md#exm-adder) remembers that `d` is 3.
>
> [![Two rows of boxes joined by arrows. In the top row, 3 and 5 enter the box area together, and 15 comes out. In the bottom row, 3 enters the box curried-area, which returns a second box, the function (curried-area 3). Then 5 enters that box, and 15 comes out.](currying_files/figure-html/curried-area-plot-1.png)](currying_files/figure-html/curried-area-plot-1.png "Figure 1: Two ways to find the area of a rectangle of width 3 and height 5. Arrows lead from arguments to functions, and from functions to what they return. (area 3 5) (first row) takes both sides at once. ((curried-area 3) 5) (second row) first makes the function (curried-area 3), which then takes the 5.")
>
> Figure 1: Two ways to find the area of a rectangle of width 3 and height 5. Arrows lead from arguments to functions, and from functions to what they return. `(area 3 5)` (first row) takes both sides at once. `((curried-area 3) 5)` (second row) first makes the function `(curried-area 3)`, which then takes the 5.

> **NOTE:**
>
> Graham Hutton explains curried functions, which take their arguments one at a time, in [Curried Functions](https://www.youtube.com/watch?v=psmu_VAuiag) (10 min) [\[5\]](#ref-hutton2020curried).

> **NOTE:**
>
> **Exercise 1 (Calls with the wrong number of arguments)** [Example 1](#exm-curried-area) defines `area` and its [curried](#def-currying) form `curried-area`. In Racket, each of these functions stops with an error when it gets more or fewer arguments than it has [parameters](../chapters/writing-functions.llms.md#def-racket-define).
>
> Which of `(area 3)`, `(curried-area 3)`, and `(curried-area 3 5)` stop with an error?

> **NOTE:**
>
> *Solution 1*. `(area 3)` and `(curried-area 3 5)` stop with an error:
>
> - `area` has two [parameters](../chapters/writing-functions.llms.md#def-racket-define), so it needs both sides at once;
> - `curried-area` has only one parameter, `width`, so it cannot take the height in the same call.
>
> `(curried-area 3)` returns a function.

> **NOTE:**
>
> *Remark 1* (The error from `area` with one side). This call gives the `area` of [Solution 1](#sol-number-of-arguments) only its first [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument):
>
> ## Racket
>
> Show code
>
> ``` racket
> (area 3)
> ; area: arity mismatch;
> ;  the expected number of arguments does not match the given number
> ;   expected: 2
> ;   given: 1
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> area(3)
> #> Error in `area()`:
> #> ! argument "height" is missing, with no default
> ```

> **NOTE:**
>
> *Remark 2* (The error from `curried-area` with two sides). In [Solution 1](#sol-number-of-arguments), `curried-area` has one [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) too many:
>
> ## Racket
>
> Show code
>
> ``` racket
> (curried-area 3 5)
> ; curried-area: arity mismatch;
> ;  the expected number of arguments does not match the given number
> ;   expected: 1
> ;   given: 2
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> curried_area(3, 5)
> #> Error in `curried_area()`:
> #> ! unused argument (5)
> ```

# 2 Currying a function and undoing it

One function can [curry](#def-currying) any function of two arguments, and another can undo the currying.

> **NOTE:**
>
> **Exercise 2 (Currying any function of two arguments)** In [Example 1](#exm-curried-area), `curried-area` was written out by hand. One function can do the same for every function of two arguments.
>
> Define `(curry-two f)`, which returns the [curried](#def-currying) form of a function `f` of two arguments.

> **NOTE:**
>
> *Solution 2*. In [Exercise 2](#exr-curry-two), `f` is a function of two arguments. By [Equation 1](#eq-currying), the value of `(curry-two f)` takes an `x` and returns a function of `y`, whose value is `(f x y)`. So the definition has one [`lambda`](../chapters/anonymous-functions.llms.md#def-lambda) for `x`, and another one inside it for `y`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (curry-two f)
>   (lambda (x)
>     (lambda (y)
>       (f x y))))
> (((curry-two area) 3) 5)
> ; 15
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> curry_two <- function(f) {
>   function(x) {
>     function(y) f(x, y)
>   }
> }
> curry_two(area)(3)(5)
> #> [1] 15
> ```

> **NOTE:**
>
> *Remark 3* (Currying `+`).
>
> The `curry-two` of [Solution 2](#sol-curry-two) also works on [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"), which is a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of two numbers here:
>
> ## Racket
>
> Show code
>
> ``` racket
> (((curry-two +) 1) 2)
> ; 3
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> curry_two(`+`)(1)(2)
> #> [1] 3
> ```
>
> In R, [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is a function too. Backquotes around its name let it be passed as an [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument).

> **NOTE:**
>
> **Exercise 3 (Undoing currying)** [Currying](#def-currying) can be undone. Suppose that `g` is the [curried](#def-currying) form of some function of two arguments.
>
> Define `(uncurry-two g)`, which returns that function of two arguments.

> **NOTE:**
>
> *Solution 3*. The function that [Exercise 3](#exr-uncurry-two) asks for takes a function `g`. It returns a function that takes `x` and `y` together and passes them to `g` one at a time:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (uncurry-two g)
>   (lambda (x y)
>     ((g x) y)))
> ((uncurry-two curried-area) 3 5)
> ; 15
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> uncurry_two <- function(g) {
>   function(x, y) g(x)(y)
> }
> uncurry_two(curried_area)(3, 5)
> #> [1] 15
> ```

> **NOTE:**
>
> *Remark 4* (Currying and then undoing it).
>
> This call [curries](#def-currying) `area` with the `curry-two` of [Solution 2](#sol-curry-two), and undoes that with the `uncurry-two` of [Solution 3](#sol-uncurry-two):
>
> ## Racket
>
> Show code
>
> ``` racket
> ((uncurry-two (curry-two area)) 3 5)
> ; 15
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> uncurry_two(curry_two(area))(3, 5)
> #> [1] 15
> ```
>
> The [function](../chapters/writing-functions.llms.md#def-program-function) that `uncurry-two` returns gives the same values as `area`, because `((uncurry-two (curry-two f)) x y)` is `(((curry-two f) x) y)`, which is `(f x y)`.

> **NOTE:**
>
> *Remark 5* (Racket’s own `curry`).
>
> Racket has a built-in function [`curry`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Ffunction..rkt%29._curry%29%29 "curry in the Racket documentation"). For a function that takes exactly two arguments, as `area` does, it does what `curry-two` from [Solution 2](#sol-curry-two) does. It also accepts both arguments in one call, which the [curried](#def-currying) form does not:
>
> Show code
>
> ``` racket
> (((curry area) 3) 5)
> ; 15
> ((curry area) 3 5)
> ; 15
> ```

# 3 Curried functions as arguments

A [curried](#def-currying) function helps when another function needs a function of one argument.

> **NOTE:**
>
> **Example 3 (The areas of several rectangles)**  
>
> [`(map f L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") applies `f` to each element of the list `L`, and returns the list of results, so `f` has to be a function of one argument. The [curried](#def-currying) function `curried-area` from [Example 1](#exm-curried-area) makes one. `(curried-area 3)` gives the area of a rectangle of width 3, here for the heights 1, 2, and 5:
>
> ## Racket
>
> Show code
>
> ``` racket
> (map (curried-area 3) (list 1 2 5))
> ; '(3 6 15)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> vapply(c(1, 2, 5), curried_area(3), numeric(1))
> #> [1]  3  6 15
> ```
>
> R’s `vapply` applies a function to each element of a vector, and `numeric(1)` says that each result is one number.

> **NOTE:**
>
> **Example 4 (The same areas with a `lambda`)**  
>
> `area` from [Example 1](#exm-curried-area) takes two [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so it cannot be the `f` in [`(map f L)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation"). A [`lambda`](../chapters/anonymous-functions.llms.md#def-lambda) that fixes the width gives the areas that [Example 3](#exm-curried-map) found:
>
> ## Racket
>
> Show code
>
> ``` racket
> (map (lambda (height) (area 3 height)) (list 1 2 5))
> ; '(3 6 15)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> vapply(c(1, 2, 5), function(height) area(3, height), numeric(1))
> #> [1]  3  6 15
> ```

> **NOTE:**
>
> **Exercise 4 (Subtracting with a curried function)** The function `curried-minus` is the [curried](#def-currying) form of subtraction:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (curried-minus x)
>   (lambda (y) (- x y)))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> curried_minus <- function(x) {
>   function(y) x - y
> }
> ```
>
> What does [`(map (curried-minus 10) (list 1 2 3))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") return?

> **NOTE:**
>
> *Solution 4*. In [Exercise 4](#exr-curried-minus), `(curried-minus 10)` is the function of `y` whose value is [`(- 10 y)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"). So the call returns the list of 9, 8, and 7:
>
> ## Racket
>
> Show code
>
> ``` racket
> (map (curried-minus 10) (list 1 2 3))
> ; '(9 8 7)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> vapply(c(1, 2, 3), curried_minus(10), numeric(1))
> #> [1] 9 8 7
> ```
>
> The function `(curried-minus 10)` subtracts its argument from 10, not 10 from its argument.

> **NOTE:**
>
> *Remark 6* (A function that subtracts 10). A [curried](#def-currying) function fixes its first argument first, so a function that subtracts 10 needs the two [parameters](../chapters/writing-functions.llms.md#def-racket-define) of the `curried-minus` of [Exercise 4](#exr-curried-minus) in the other order:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (subtract-by y)
>   (lambda (x) (- x y)))
> (map (subtract-by 10) (list 11 12 13))
> ; '(1 2 3)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> subtract_by <- function(y) {
>   function(x) x - y
> }
> vapply(c(11, 12, 13), subtract_by(10), numeric(1))
> #> [1] 1 2 3
> ```

# Definitions on this page

- [Definition 1 (Currying)](#def-currying)

# References

\[1\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[2\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[3\]

Wikipedia contributors, “Currying — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Currying>

\[4\]

Wiktionary contributors, “Currying — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/currying>

\[5\]

G. Hutton, “Curried functions.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=psmu_VAuiag>

Back to top
