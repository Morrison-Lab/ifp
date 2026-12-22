# Tail recursion

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Recursive calls with nothing left to do after them

Published

Last modified: 2026-12-22 14:18:04 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers tail recursion in the second half of section 1.2.1, “Linear Recursion and Iteration”. Mailund [\[2\]](#ref-mailund2023functional) covers it in the section “Tail-Recursion” of chapter 3. The examples and exercises on tail recursion here were written for this course, not taken from either book.

# 1 Tail calls

A call is in tail position when its value is the value of the whole function. Racket runs such calls in constant stack space, and R does so only for a call written with [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html).

> **NOTE:**
>
> **Definition 1 (Tail call)** A **[tail call](https://en.wiktionary.org/wiki/tail_call)** is a call that a function makes as its last step, so that the value of the call is the value of the whole function [\[1, Sec. 1.2.1\]](#ref-abelson1996structure). The function has nothing left to do with that value but return it.
>
> In [`(define (f n) (g (h n)))`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), the call of `g` is a tail call, and the call of `h` is not, since `g` still has to run on its value.

> **NOTE:**
>
> **Example 1 (A factorial that carries its product along)** This version of the [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) passes the product so far, `acc`, to each call, so that its recursive call is a [tail call](#def-tail-call).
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
> Replacing each call of `fact-iter` with its body shows the steps Racket takes:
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
> R evaluates an argument only when the function first uses it, so `force(acc)` multiplies at each call instead of leaving a chain of products to do at the end. [`Tailcall()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Tailcall.html) is an experimental function added in R 4.4.0. It replaces the current call with the new one instead of adding a call on top of it.
>
> Replacing each call of `fact_iter` with its body shows the steps R takes:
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
> Each step is one call with two numbers, so the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) stays the same size, and nothing waits for a call to return. Racket runs `(fact-iter 4 1)` in constant stack space, and so does R with [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html).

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
> *Solution 1*. A working order puts the header first, then the test, then the value for an empty list, then the recursive call:
>
> Show code
>
> ``` racket
> (define (sum-acc xs total)
>   (if (empty? xs)
>       total
>       (sum-acc (rest xs) (+ total (first xs)))))
> ```
>
> The base case returns `total`, which by then holds the whole sum. The recursive call is a [tail call](#def-tail-call): it adds the first element to `total` before the call, so nothing is left to do after it returns.
>
> Racket returns 6:
>
> Show code
>
> ``` racket
> (sum-acc (list 1 2 3) 0)
> ; 6
> ```

> **NOTE:**
>
> Gerald Jay Sussman compares two ways to add numbers, one that defers work and one that does not, in [Lecture 1B, from 17:22](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1042s) [\[3\]](#ref-abelson1986sicpvideos).
>
> Graham Hutton rewrites factorial and Fibonacci with an accumulator so that they are tail recursive, in [Tail Recursion Explained](https://www.youtube.com/watch?v=_JtPhF8MshA) (16 min) [\[4\]](#ref-hutton2020tail).

# Definitions on this page

- [Definition 1 (Tail call)](#def-tail-call)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[4\]

G. Hutton, “Tail recursion explained.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=_JtPhF8MshA>

Back to top
