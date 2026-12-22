# The structure of a recursive function

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Base cases, recursive calls, and the processes they generate

Published

Last modified: 2026-12-22 14:37:53 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers recursive functions in the first half of section 1.2.1, “Linear Recursion and Iteration”. Mailund [\[2\]](#ref-mailund2023functional) covers them in the section “The Structure of a Recursive Function” in chapter 3. The examples and exercises on recursive functions here were written for this course, not taken from either book. The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes covers the mathematics of recursive definitions.

# 1 Base cases and recursive calls

A recursive function has base cases, which it answers directly, and recursive cases, which it answers from the answers to smaller cases.

> **NOTE:**
>
> **Exercise 1 (Adding the numbers up to `n`)** For each non-negative integer `n`, adding the numbers from 1 to `n` gives `n` more than adding the numbers from 1 to `n - 1`, and adding no numbers, for `n` equal to 0, gives 0.
>
> Define a Racket function `(sum-to n)` that returns the sum of the numbers from 1 to `n` by calling itself on `n - 1`.

> **NOTE:**
>
> *Solution 1*. The two facts in [Exercise 1](#exr-sum-to) become the two branches of an [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"):
>
> Show code
>
> ``` racket
> (define (sum-to n)
>   (if (= n 0)
>       0
>       (+ n (sum-to (- n 1)))))
> ```
>
> Racket gives the sums of 1 to 4 and of 1 to 100:
>
> Show code
>
> ``` racket
> (sum-to 4)
> ; 10
> (sum-to 100)
> ; 5050
> ```

> **NOTE:**
>
> *Remark 1* (The three questions, answered for `sum-to`). The [three questions for writing a recursive function](https://morrison-lab.github.io/mcs/chapters/recursion.html#rem-racket-recursion) remark applies to `sum-to` in [Solution 1](#sol-sum-to):
>
> - the base case answers 0 for the input 0;
> - the recursive call is `(sum-to (- n 1))`, on an input one smaller;
> - the combination adds `n` to the result of the recursive call.

> **NOTE:**
>
> **Example 1 (A recursive factorial)** The [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) of 0 is 1, and the factorial of each positive integer is that integer times the factorial of the integer before it. For example, ${{4}!} = 4 \cdot {{3}!}$. Each of those two facts becomes one branch of a recursive function.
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

> **NOTE:**
>
> **Example 2 (The process that computes** ${{4}!}$) Replacing each call of `fact` from [Example 1](#exm-fact) with its body shows the steps:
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
> The [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) grows until `(fact 0)` returns, then shrinks as the multiplications are done.

Show code

``` downlit
fact_steps <- c(
  "(fact 4)",
  "(* 4 (fact 3))",
  "(* 4 (* 3 (fact 2)))",
  "(* 4 (* 3 (* 2 (fact 1))))",
  "(* 4 (* 3 (* 2 (* 1 (fact 0)))))",
  "(* 4 (* 3 (* 2 (* 1 1))))",
  "(* 4 (* 3 (* 2 1)))",
  "(* 4 (* 3 2))",
  "(* 4 6)",
  "24"
)
star_matches <- gregexpr("*", fact_steps, fixed = TRUE)
waiting <- lengths(regmatches(fact_steps, star_matches))
barplot(
  waiting,
  names.arg = seq_along(fact_steps),
  xlab = "Step",
  ylab = "Multiplications waiting"
)
```

[![Bar chart of waiting multiplications against step number for (fact 4): the bars rise from 0 at step 1 to 4 at steps 5 and 6, then fall back to 0 at step 10.](recursive-functions_files/figure-html/fig-fact-waiting-1.png)](recursive-functions_files/figure-html/fig-fact-waiting-1.png "Figure 1: The number of multiplications waiting at each step of computing (fact 4), counted from the Racket steps of Example 2.")

Figure 1: The number of multiplications waiting at each step of computing `(fact 4)`, counted from the Racket steps of [Example 2](#exm-factorial-process).

# 2 Linear recursive processes

> **NOTE:**
>
> **Definition 1 (Linear recursive process)** A **linear recursive process** is a computation that builds up a chain of operations it cannot do yet, one for each call of a function on a smaller input, and does them only after the calls reach a base case [\[1, Sec. 1.2.1\]](#ref-abelson1996structure), [\[3\]](#ref-wiktionary_linear), [\[4\]](#ref-wiktionary_recursive), [\[5\]](#ref-wiktionary_process). The length of the chain grows linearly with the input.
>
> `(fact 4)` in [Example 2](#exm-factorial-process) is a linear recursive process: its longest [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) holds one waiting operation for each call that has not returned, as [Figure 1](#fig-fact-waiting) shows.

> **NOTE:**
>
> **Exercise 2 (The steps of `(sum-to 3)`)** [Example 2](#exm-factorial-process) shows the steps that Racket takes to compute `(fact 4)`, replacing one call of `fact` or doing one multiplication in each step.
>
> List the steps that Racket takes to compute `(sum-to 3)` with the function `sum-to` from [Solution 1](#sol-sum-to), replacing one call of `sum-to` or doing one addition in each step.

> **NOTE:**
>
> *Solution 2*.
>
> ``` text
> (sum-to 3)
> = (+ 3 (sum-to 2))
> = (+ 3 (+ 2 (sum-to 1)))
> = (+ 3 (+ 2 (+ 1 (sum-to 0))))
> = (+ 3 (+ 2 (+ 1 0)))
> = (+ 3 (+ 2 1))
> = (+ 3 3)
> = 6
> ```
>
> The additions wait until the call `(sum-to 0)` returns 0, so the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) holds three of them at its longest. Racket agrees with the last line:
>
> Show code
>
> ``` racket
> (sum-to 3)
> ; 6
> ```

> **NOTE:**
>
> Matthew Flatt writes functions that process lists in [Processing lists](https://www.youtube.com/watch?v=9eH4mX_GfOM) (5 min) [\[6\]](#ref-flatt2014htdplight).
>
> David Brailsford explains recursion with factorial and shows the stack that keeps track of the calls, in [What on Earth is Recursion?](https://www.youtube.com/watch?v=Mv9NEXX1VHc) (10 min) [\[7\]](#ref-brailsford2014recursion).

# Definitions on this page

- [Definition 1 (Linear recursive process)](#def-linear-recursive-process)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wiktionary contributors, “Linear — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/linear>

\[4\]

Wiktionary contributors, “Recursive — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/recursive>

\[5\]

Wiktionary contributors, “Process — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/process>

\[6\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[7\]

D. Brailsford, “What on earth is recursion?” Computerphile, YouTube, 2014. Available: <https://www.youtube.com/watch?v=Mv9NEXX1VHc>

Back to top
