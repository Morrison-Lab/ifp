# Functions with any number of arguments

Code

Published

Last modified: 2026-12-30 15:32:03 (PST)

> **NOTE:**
>
> This page will follow section “The”Gobble Up Everything Else” Parameter: “…”” of chapter 2, “Functions in R”, of Mailund [\[1\]](#ref-mailund2023functional), with examples in Racket and R. So far it has only a definition and one example.

A function can take any number of arguments and collect the extra ones. Racket collects them in a list held by a [rest parameter](#def-rest-parameter); R passes them on with [`...`](https://cran.r-project.org/doc/manuals/r-release/R-lang.html#Dot_002ddot_002ddot).

> **NOTE:**
>
> **Definition 1 (Rest parameter)** A **[rest parameter](https://en.wiktionary.org/wiki/rest_parameter)** of a [function](../chapters/writing-functions.llms.md#def-program-function) is a parameter that holds the rest of the [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) of a call: the arguments left over after the function’s other parameters have each taken one, collected in a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list). In Racket it is written after a dot in the function’s header, as [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") is in [`(define (f x . rest) ...)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"); the [Racket Guide](https://docs.racket-lang.org/guide/lambda.html#%28part._rest-args%29) calls it a rest argument. A function with a rest parameter can take any number of arguments, so it is a [variadic function](https://en.wikipedia.org/wiki/Variadic_function).

> **NOTE:**
>
> **Example 1 (A rest parameter)** `describe` takes one name and then any number of scores, and returns the name, how many scores it got, and their sum.
>
> ## Racket
>
> The rest parameter `scores` holds the scores as a list, which [`length`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._length%29%29 "length in the Racket documentation") and [`apply`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._apply%29%29 "apply in the Racket documentation") then use like any other list.
>
> ``` racket
> (define (describe name . scores)
>   (list name (length scores) (apply + scores)))
> (describe "Ada" 90 85 77)
> ; '("Ada" 3 252)
> (describe "Alan")
> ; '("Alan" 0 0)
> ```
>
> The first call gives `scores` the list `'(90 85 77)`; the second gives it the empty list, so the count and the sum are both 0.
>
> ## R
>
> R collects the extra arguments in [`...`](https://cran.r-project.org/doc/manuals/r-release/R-lang.html#Dot_002ddot_002ddot), which is not a list but can be passed on to another function, as `sum(...)` does here. [`...length()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/dots.html) counts its elements.
>
> ``` downlit
> describe <- function(name, ...) {
>   list(name, ...length(), sum(...))
> }
> str(describe("Ada", 90, 85, 77))
> #> List of 3
> #>  $ : chr "Ada"
> #>  $ : int 3
> #>  $ : num 252
> str(describe("Alan"))
> #> List of 3
> #>  $ : chr "Alan"
> #>  $ : int 0
> #>  $ : int 0
> ```

# Definitions on this page

- [Definition 1 (Rest parameter)](#def-rest-parameter)

# References

\[1\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
