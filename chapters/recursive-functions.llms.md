# The structure of a recursive function

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Base cases, recursive calls, and the processes they generate

Published

Last modified: 2027-01-02 00:33:52 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers recursive functions in the first half of section 1.2.1, “Linear Recursion and Iteration”. Mailund [\[2\]](#ref-mailund2023functional) covers them in the section “The Structure of a Recursive Function” in chapter 3. The examples and exercises on recursive functions here were written for this course, not taken from either book. The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes covers the mathematics of recursive definitions.

# 1 Base cases and recursive calls

A [recursive](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) function answers some inputs directly, and answers the others from its own answers to smaller inputs.

> **NOTE:**
>
> **Exercise 1 (Building a string of stars)** A row of `n` stars, for a positive integer `n`, is one star followed by a row of `n - 1` stars. A row of no stars, for `n` equal to 0, is the empty string `""`.
>
> Racket’s [`string-append`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string-append%29%29 "string-append in the Racket documentation") joins two strings into one: [`(string-append "ab" "c")`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string-append%29%29 "string-append in the Racket documentation") returns `"abc"`.
>
> Define a Racket function `(stars n)` that returns a string of `n` stars, such as `"***"` for `n` equal to 3, by calling itself on `n - 1`.

> **NOTE:**
>
> *Solution 1*. The two facts in [Exercise 1](#exr-stars) become the two [branches](../chapters/writing-functions.llms.md#def-branch) of an [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"):
>
> Show code
>
> ``` racket
> (define (stars n)
>   (if (= n 0)
>       ""
>       (string-append "*" (stars (- n 1)))))
> ```
>
> Racket gives rows of 4 and of 10 stars:
>
> Show code
>
> ``` racket
> (stars 4)
> ; "****"
> (stars 10)
> ; "**********"
> ```

> **NOTE:**
>
> **Definition 1 (Recursive call)**  
>
> A **recursive call** is a call that a [program function](../chapters/writing-functions.llms.md#def-program-function) makes to itself, either directly or through a chain of calls to other [program functions](../chapters/writing-functions.llms.md#def-program-function) that ends by calling the first function again [\[1, Sec. 1.2.1\]](#ref-abelson1996structure), [\[3\]](#ref-wikipedia_recursion_computer_science).

> **NOTE:**
>
> **Example 1 (The recursive call in `stars`)**  
>
> The [body](../chapters/writing-functions.llms.md#def-function-body) of `stars` in [Solution 1](#sol-stars) holds the call `(stars (- n 1))`. This call is [recursive](#def-recursive-call), since `stars` calls itself there. A call `(stars 4)` typed at the prompt is not recursive, since the call does not come from `stars`.

> **NOTE:**
>
> **Definition 2 (Recursive case)**  
>
> A **recursive case** of a [program function](../chapters/writing-functions.llms.md#def-program-function) is a case in which the function makes a [recursive call](#def-recursive-call) [\[3\]](#ref-wikipedia_recursion_computer_science).

> **NOTE:**
>
> **Example 2 (The two cases of `stars`)**  
>
> In [Solution 1](#sol-stars), `stars` has two cases:
>
> - When `n` is 0, `stars` returns `""` and makes no [recursive call](#def-recursive-call), so this case is a [base case](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm).
> - When `n` is positive, `stars` calls itself on `n - 1`, so this case is a [recursive case](#def-recursive-case).

> **NOTE:**
>
> *Remark 1* (The three questions, answered for `stars`). The [three questions for writing a recursive function](https://morrison-lab.github.io/mcs/chapters/recursion.html#rem-racket-recursion) remark applies to `stars` in [Solution 1](#sol-stars):
>
> - the base case answers `""` for the input 0;
> - the [recursive call](#def-recursive-call) is `(stars (- n 1))`, on an input one smaller;
> - the combination joins one star to the front of the result of the recursive call.

> **NOTE:**
>
> **Example 3 (A recursive factorial)** The [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) of 0 is 1, and the factorial of each positive integer is that integer times the factorial of the integer before it. For example, ${{4}!} = 4 \cdot {{3}!}$. Each of those two facts becomes one [branch](../chapters/writing-functions.llms.md#def-branch) of a recursive function, and [Figure 1](#fig-fact-values) shows how fast the values grow.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (fact n)
>   (if (= n 0)
>       1
>       (* n (fact (- n 1)))))
> (fact 4)
> ; 24
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> fact <- function(n) {
>   if (n == 0) {
>     1
>   } else {
>     n * fact(n - 1)
>   }
> }
> fact(4)
> #> [1] 24
> ```
>
> [![Bar chart of fact(n) against n for n from 0 to 5, with bar heights 1, 1, 2, 6, 24, and 120.](recursive-functions_files/figure-html/fact-values-plot-1.png)](recursive-functions_files/figure-html/fact-values-plot-1.png "Figure 1: The values of fact from 0 to 5, computed by the R version.")
>
> Figure 1: The values of `fact` from 0 to 5, computed by the R version.

> **NOTE:**
>
> **Example 4 (The process that computes** ${{4}!}$) Replacing each call of `fact` from [Example 3](#exm-fact) with its [body](../chapters/writing-functions.llms.md#def-function-body) shows the steps, and [Figure 2](#fig-fact-waiting) counts the multiplications waiting at each one.
>
> ## Racket
>
> ``` text
> (fact 4)
> = (* 4 (fact 3))
> = (* 4 (* 3 (fact 2)))
> = (* 4 (* 3 (* 2 (fact 1))))
> = (* 4 (* 3 (* 2 (* 1 (fact 0)))))
> = (* 4 (* 3 (* 2 (* 1 1))))
> = (* 4 (* 3 (* 2 1)))
> = (* 4 (* 3 2))
> = (* 4 6)
> = 24
> ```
>
> ## R
>
> ``` text
> fact(4)
> = 4 * fact(3)
> = 4 * (3 * fact(2))
> = 4 * (3 * (2 * fact(1)))
> = 4 * (3 * (2 * (1 * fact(0))))
> = 4 * (3 * (2 * (1 * 1)))
> = 4 * (3 * (2 * 1))
> = 4 * (3 * 2)
> = 4 * 6
> = 24
> ```
>
> [![Bar chart of waiting multiplications against step number for (fact 4): the bars rise from 0 at step 1 to 4 at steps 5 and 6, then fall back to 0 at step 10.](recursive-functions_files/figure-html/fact-waiting-plot-1.png)](recursive-functions_files/figure-html/fact-waiting-plot-1.png "Figure 2: The multiplications waiting at each Racket step of (fact 4).")
>
> Figure 2: The multiplications waiting at each Racket step of `(fact 4)`.
>
> The [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) grows until `(fact 0)` returns, then shrinks.

# 2 Linear recursive processes

> **NOTE:**
>
> **Definition 3 (Linear recursive process)** A **linear recursive process** is a computation that builds up a chain of operations it cannot do yet, one for each call of a function on a smaller input, and does them only after the calls reach a base case [\[1, Sec. 1.2.1\]](#ref-abelson1996structure), [\[4\]](#ref-wiktionary_linear), [\[5\]](#ref-wiktionary_recursive), [\[6\]](#ref-wiktionary_process). The length of the chain grows linearly with the input.
>
> `(fact 4)` in [Example 4](#exm-factorial-process) is a linear recursive process: its longest [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) holds one waiting operation for each call that has not returned, as [Figure 2](#fig-fact-waiting) shows.

> **NOTE:**
>
> **Exercise 2 (The steps of `(stars 3)`)** [Example 4](#exm-factorial-process) shows the steps that Racket takes to compute `(fact 4)`, replacing one call of `fact` or doing one multiplication in each step.
>
> List the steps that Racket takes to compute `(stars 3)` with the function `stars` from [Solution 1](#sol-stars), replacing one call of `stars` or joining two strings in each step.

> **NOTE:**
>
> *Solution 2*.
>
> ``` text
> (stars 3)
> = (string-append "*" (stars 2))
> = (string-append "*" (string-append "*" (stars 1)))
> = (string-append "*" (string-append "*" (string-append "*" (stars 0))))
> = (string-append "*" (string-append "*" (string-append "*" "")))
> = (string-append "*" (string-append "*" "*"))
> = (string-append "*" "**")
> = "***"
> ```
>
> The calls of [`string-append`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string-append%29%29 "string-append in the Racket documentation") wait until the call `(stars 0)` returns `""`, so the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) holds three of them at its longest. Racket agrees with the last line:
>
> Show code
>
> ``` racket
> (stars 3)
> ; "***"
> ```

> **NOTE:**
>
> Matthew Flatt writes functions that process lists in [Processing lists](https://www.youtube.com/watch?v=9eH4mX_GfOM) (5 min) [\[7\]](#ref-flatt2014htdplight).
>
> David Brailsford explains recursion with factorial and shows the stack that keeps track of the calls, in [What on Earth is Recursion?](https://www.youtube.com/watch?v=Mv9NEXX1VHc) (10 min) [\[8\]](#ref-brailsford2014recursion).

# Definitions on this page

- [Definition 1 (Recursive call)](#def-recursive-call)
- [Definition 2 (Recursive case)](#def-recursive-case)
- [Definition 3 (Linear recursive process)](#def-linear-recursive-process)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wikipedia contributors, “Recursion (computer science) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Recursion_(computer_science)>

\[4\]

Wiktionary contributors, “Linear — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/linear>

\[5\]

Wiktionary contributors, “Recursive — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/recursive>

\[6\]

Wiktionary contributors, “Process — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/process>

\[7\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[8\]

D. Brailsford, “What on earth is recursion?” Computerphile, YouTube, 2014. Available: <https://www.youtube.com/watch?v=Mv9NEXX1VHc>

Back to top
