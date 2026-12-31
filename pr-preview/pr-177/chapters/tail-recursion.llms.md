# Tail recursion

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Recursive calls with nothing left to do after them

Published

Last modified: 2026-12-31 11:53:53 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers tail recursion in the second half of section 1.2.1, “Linear Recursion and Iteration”. Mailund [\[2\]](#ref-mailund2023functional) covers it in the section “Tail-Recursion” of chapter 3. The examples and exercises on tail recursion here were written for this course, not taken from either book.

# 1 Tail calls

A call is in tail position when its value is the value of the whole function. Racket runs such calls in constant stack space, and R does so only for a call written with [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html).

> **NOTE:**
>
> **Definition 1 (Tail call)** A **tail call** is a call that a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) makes as its last step, so that the value of the call is the value of the whole function [\[1, Sec. 1.2.1\]](#ref-abelson1996structure), [\[3\]](#ref-wiktionary_tail_call). The function has nothing left to do with that value but return it.
>
> In [`(define (f n) (g (h n)))`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), the call of `g` is a tail call, and the call of `h` is not, since `g` still has to run on its value.

> **NOTE:**
>
> **Example 1 (A factorial that carries its product along)** This version of the [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) passes the product so far, `acc`, to each call, so that its recursive call is a [tail call](#def-tail-call). [Figure 1](#fig-fact-iter-acc) shows `acc` at each call of `(fact-iter 4 1)`.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (fact-iter n acc)
>   (if (= n 0)
>       acc
>       (fact-iter (- n 1) (* acc n))))
> (fact-iter 4 1)
> ; 24
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> fact_iter <- function(n, acc) {
>   force(acc)
>   if (n == 0) {
>     acc
>   } else {
>     Tailcall(fact_iter, n - 1, acc * n)
>   }
> }
> fact_iter(4, 1)
> #> [1] 24
> ```
>
> [![Bar chart of acc against n for the calls of (fact-iter 4 1): acc is 1 when n is 4, 4 when n is 3, 12 when n is 2, and 24 when n is 1 and when n is 0.](tail-recursion_files/figure-html/fact-iter-acc-plot-1.png)](tail-recursion_files/figure-html/fact-iter-acc-plot-1.png "Figure 1: The value of acc in each call of (fact-iter 4 1).")
>
> Figure 1: The value of `acc` in each call of `(fact-iter 4 1)`.

> **NOTE:**
>
> *Remark 1* ([`force()`](https://rdrr.io/r/base/force.html) and [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html) in R). R evaluates an argument only when the function first uses it, so `force(acc)` in [Example 1](#exm-fact-iter) multiplies at each call instead of leaving a chain of products to do at the end. [`Tailcall()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Tailcall.html) is an experimental function added in R 4.4.0. It replaces the current call with the new one instead of adding a call on top of it.

> **NOTE:**
>
> **Example 2 (The process that `fact-iter` generates)** Replacing each call of `fact-iter` from [Example 1](#exm-fact-iter) with its body shows the steps. Each step is one call with two numbers, so the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) stays the same size. [Figure 2](#fig-waiting-compare) compares them with those of the [recursive `fact`](../chapters/recursive-functions.llms.md).
>
> ## Racket
>
> ``` text
> (fact-iter 4 1)
> = (fact-iter 3 4)
> = (fact-iter 2 12)
> = (fact-iter 1 24)
> = (fact-iter 0 24)
> = 24
> ```
>
> ## R
>
> ``` text
> fact_iter(4, 1)
> = fact_iter(3, 4)
> = fact_iter(2, 12)
> = fact_iter(1, 24)
> = fact_iter(0, 24)
> = 24
> ```
>
> [![Line chart of waiting multiplications against step number. The line for (fact 4) rises from 0 at step 1 to 4 at steps 5 and 6, then falls to 0 at step 10. The line for (fact-iter 4 1) stays at 0 for all six of its steps.](tail-recursion_files/figure-html/waiting-compare-plot-1.png)](tail-recursion_files/figure-html/waiting-compare-plot-1.png "Figure 2: Multiplications waiting at each Racket step.")
>
> Figure 2: Multiplications waiting at each Racket step.

# 2 Accumulators

An accumulator is a parameter that carries the answer so far, as `acc` does in [Example 1](#exm-fact-iter).

> **NOTE:**
>
> **Exercise 1 (Ordering a sum with an accumulator)** Here, in shuffled order, are the lines of a definition of `(sum-acc xs total)`, a tail-recursive function that returns `total` plus the sum of the numbers in the list `xs`:
>
> Show code
>
> ``` racket
>       (sum-acc (rest xs) (+ total (first xs)))))
>   (if (empty? xs)
> (define (sum-acc xs total)
>       total
> ```
>
> Give an order of these lines that makes `(sum-acc (list 1 2 3) 0)` return 6.

> **NOTE:**
>
> *Solution 1*. Put the header first, then the test for an empty list, then the value `total` for that case, then the recursive call. Racket then returns 6:
>
> Show code
>
> ``` racket
> (define (sum-acc xs total)
>   (if (empty? xs)
>       total
>       (sum-acc (rest xs) (+ total (first xs)))))
> (sum-acc (list 1 2 3) 0)
> ; 6
> ```
>
> The recursive call is a [tail call](#def-tail-call): it adds the first element to `total` before the call, so the base case returns the whole sum.

> **NOTE:**
>
> *Remark 2* (The order of the lines is unique). In [Solution 1](#sol-sum-list-acc-parsons), no other order works. The recursive call has to come last, since its closing parentheses end the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and the definition. The line [`(if (empty? xs)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") opens the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), so it comes before both of its branches. That leaves `total` between the test and the recursive call, as the branch [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") returns when the list is empty.

> **NOTE:**
>
> Gerald Jay Sussman compares two ways to add numbers, one that defers work and one that does not, in [Lecture 1B, from 17:22](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1042s) [\[4\]](#ref-abelson1986sicpvideos).
>
> Graham Hutton rewrites factorial and Fibonacci with an accumulator so that they are tail recursive, in [Tail Recursion Explained](https://www.youtube.com/watch?v=_JtPhF8MshA) (16 min) [\[5\]](#ref-hutton2020tail).

> **NOTE:**
>
> - The [Using Helper Functions with Accumulators](https://opendsa-server.cs.vt.edu/OpenDSA/Books/PL/html/FP4.html) page of the free online textbook OpenDSA builds a function that reverses a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) step by step [\[6\]](#ref-opendsa2026pl). Its last exercise picks a function and a list at random, and asks what the call returns. In some of those functions, work remains after the function calls itself, so that call is not a [tail call](#def-tail-call). The code on that page is in JavaScript, where `fp.hd`, `fp.tl`, and `fp.isNull` do the work of Racket’s [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation"), [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation"), and [`empty?`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._empty~3f%29%29 "empty? in the Racket documentation").

# Definitions on this page

- [Definition 1 (Tail call)](#def-tail-call)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wiktionary contributors, “Tail call — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/tail_call>

\[4\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[5\]

G. Hutton, “Tail recursion explained.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=_JtPhF8MshA>

\[6\]

OpenDSA Project Contributors, “Programming languages.” 2026. Available: <https://opendsa-server.cs.vt.edu/OpenDSA/Books/PL/html/>

Back to top
