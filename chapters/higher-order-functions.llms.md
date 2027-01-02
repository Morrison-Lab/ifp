# Higher-order functions

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2027-01-02 02:19:42 (PST)

> **NOTE:**
>
> This page follows section 1.3.1, “Procedures as Arguments”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and chapter 5, “Higher-Order Functions”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book. It takes the place of the chapter’s opening, before its first section.

# 1 Functions as values

> **NOTE:**
>
> **Exercise 1 (A function as an argument)** The function `twice` takes a function `f` and a value `x`:
>
> ``` racket
> (define (twice f x)
>   (f (f x)))
>
> (define (add-three x)
>   (+ x 3))
> ```
>
> Evaluate `(twice add-three 10)` by hand.

> **NOTE:**
>
> *Solution 1*. As [Definition: Defining a function in Racket](../chapters/writing-functions.llms.md#def-racket-define) says, replacing `f` and `x` in the [body](../chapters/writing-functions.llms.md#def-function-body) `(f (f x))` turns `(twice add-three 10)` into `(add-three (add-three 10))`, which is `(add-three 13)`, which returns 16.
>
> Racket returns the same value:
>
> ``` racket
> (twice add-three 10)
> ; 16
> ```

> **NOTE:**
>
> **Exercise 2 (Applying a function twice)** Continuing from [Exercise 1](#exr-twice), evaluate `(twice h 4)` by hand, with `h` from [Exercise: Reading a definition](../chapters/writing-functions.llms.md#exr-formula-from-code).

> **NOTE:**
>
> *Solution 2*. Replacing `f` with `h` and `x` with 4 in the [body](../chapters/writing-functions.llms.md#def-function-body) `(f (f x))` gives `(h (h 4))`. The [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) `h` from [Exercise: Reading a definition](../chapters/writing-functions.llms.md#exr-formula-from-code) is $h(x) = x^2 - 2x$, so $h(4) = 16 - 8 = 8$ and $h(8) = 64 - 16 = 48$. So `(twice h 4)` returns 48.
>
> Racket returns the same value:
>
> ``` racket
> (twice h 4)
> ; 48
> ```

> **NOTE:**
>
> **Exercise 3 (A call to `twice` as an argument)** Continuing from [Exercise 1](#exr-twice), evaluate `(twice add-three (twice add-three 0))` by hand.

> **NOTE:**
>
> *Solution 3*. In `(twice add-three (twice add-three 0))`, the inner call `(twice add-three 0)` returns 6, so the whole [expression](../chapters/writing-functions.llms.md#def-racket-expression) is `(twice add-three 6)`, which returns 12.
>
> Racket returns the same value:
>
> ``` racket
> (twice add-three (twice add-three 0))
> ; 12
> ```

> **NOTE:**
>
> **Definition 1 (Higher-order function)** A **[higher-order function](https://en.wiktionary.org/wiki/higher-order_function)** [\[3\]](#ref-wikipedia_higher_order_function) is a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) that takes a function as an [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), or returns a function as its [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value). `twice` in [Exercise 1](#exr-twice) is a higher-order function.

> **NOTE:**
>
> Gerald Jay Sussman notices that three summing functions differ only in the function they apply, and passes that function as an argument, in [Lecture 2A, from 8:58](https://www.youtube.com/watch?v=eJeMOEiHv8c&t=538s) [\[4\]](#ref-abelson1986sicpvideos).
>
> The Functional Craft of Programming passes functions to other functions in Racket in [Racket Programming Part 1, from 11:17](https://www.youtube.com/watch?v=CLPphLbBP7w&t=677s) [\[5\]](#ref-functionalcraft2025racket).

> **NOTE:**
>
> **Example 1 (`twice` as a box that takes a box)** [Figure 1](#fig-twice-box) draws `(twice add-three 10)` from [Exercise 1](#exr-twice). `twice` is the large box. Its argument `f` is the function `add-three`, a smaller box that enters from above, and its argument `x` is 10, which enters from the left. Inside, `add-three` runs twice, so 10 becomes 13 and then 16, the value `twice` returns.
>
> [![A large box labeled twice. A small box labeled add-three, marked f, enters it from above. An arrow labeled x = 10 enters from the left and passes through two copies of add-three inside the box; the arrow between them is labeled 13, and the arrow that leaves the box on the right is labeled 16.](higher-order-functions_files/figure-html/twice-box-plot-1.png)](higher-order-functions_files/figure-html/twice-box-plot-1.png "Figure 1: twice takes the function add-three and applies it twice to 10.")
>
> Figure 1: `twice` takes the function `add-three` and applies it twice to 10.
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_function_box.R"))
> plot_function_box(
>   outer = "twice", inner = "add-three", values = c("10", "13", "16")
> )
> ```

In mathematics, a higher-order function that takes functions to functions, such as the [derivative](https://morrison-lab.github.io/mcs/chapters/functions.html#exm-operator), is an [operator](https://morrison-lab.github.io/mcs/chapters/functions.html#def-operator), and one that takes functions to numbers, such as [evaluation and integration](https://morrison-lab.github.io/mcs/chapters/functions.html#exm-functional), is a [functional](https://morrison-lab.github.io/mcs/chapters/functions.html#def-functional).

# Definitions on this page

- [Definition 1 (Higher-order function)](#def-higher-order)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wikipedia contributors, “Higher-order function — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Higher-order_function>

\[4\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[5\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

Back to top
