# The structure of a recursive function

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Base cases, recursive calls, and the processes they generate

Published

Last modified: 2026-12-22 13:49:11 (PST)

> **NOTE:**
>
> This page follows the first half of section 1.2.1, “Linear Recursion and Iteration”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “The Structure of a Recursive Function” of chapter 3, “Pure Functional Programming”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book. The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes covers the mathematics of recursive definitions.

# 1 Base cases and recursive calls

> **NOTE:**
>
> **Exercise 1 (Adding the numbers up to** $n$) The sum $1 + 2 + \cdots + n$ is $n$ more than the sum $1 + 2 + \cdots + (n - 1)$, and the sum of no numbers, for $n = 0$, is 0.
>
> Write a Racket function `(sum-to n)` that returns $1 + 2 + \cdots + n$ for each non-negative integer $n$ by calling itself on $n - 1$.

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
> Following the [three questions for writing a recursive function](https://morrison-lab.github.io/mcs/chapters/recursion.html#rem-racket-recursion):
>
> - the base case answers 0 for the input 0;
> - the recursive call is `(sum-to (- n 1))`, on an input one smaller;
> - the combination adds `n` to the result of the recursive call.
>
> Racket gives the sums of 1 to 0, 1 to 4, and 1 to 100:
>
> Show code
>
> ``` racket
> (sum-to 0)
> ; 0
> (sum-to 4)
> ; 10
> (sum-to 100)
> ; 5050
> ```

> **NOTE:**
>
> **Example 1 (The process that computes** $4!$) The [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) satisfies $0! = 1$ and $n! = n \cdot (n - 1)!$ for $n \ge 1$, and each of those facts becomes one branch of a recursive function.
>
> ## Racket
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
> Replacing each call of `fact` with its body shows the steps Racket takes:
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
> Replacing each call of `fact` with its body shows the steps R takes:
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
> The expression grows while the calls go down to the base case, since no multiplication can happen until `fact` returns. It then shrinks as the multiplications are done, from the innermost out.

# 2 Linear recursive processes

> **NOTE:**
>
> **Exercise 2 (The steps of `(sum-to 3)`)** Using the function `sum-to` from [Solution 1](#sol-sum-to), write the steps that Racket takes to compute `(sum-to 3)`, replacing one call of `sum-to` or doing one addition in each step, as [Example 1](#exm-factorial-process) does for `(fact 4)`.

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
> The additions wait until the call `(sum-to 0)` returns 0, so the expression holds three of them at its longest. Racket agrees with the last line:
>
> Show code
>
> ``` racket
> (sum-to 3)
> ; 6
> ```

> **NOTE:**
>
> **Definition 1 (Linear recursive process)** A **linear recursive process** [\[1, Sec. 1.2.1\]](#ref-abelson1996structure) is a computation that builds up a chain of operations it cannot do yet, one for each call of a function on a smaller input, and does them only after the calls reach a base case [\[3\]](#ref-wiktionary_linear), [\[4\]](#ref-wiktionary_recursive), [\[5\]](#ref-wiktionary_process). The length of the chain grows linearly with the input.
>
> `(fact 4)` in [Example 1](#exm-factorial-process) and `(sum-to 3)` in [Solution 2](#sol-sum-to-trace) are linear recursive processes: the longest expression in each holds one waiting operation for each call that has not returned.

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
