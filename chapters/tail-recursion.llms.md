# Tail recursion

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Recursive calls with nothing left to do after them

Published

Last modified: 2027-01-01 16:45:42 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers tail recursion in the second half of section 1.2.1, “Linear Recursion and Iteration”. Mailund [\[2\]](#ref-mailund2023functional) covers it in the section “Tail-Recursion” of chapter 3. The examples and exercises on tail recursion here were written for this course, not taken from either book.

# 1 Tail calls

A [program](../chapters/functional-programming.llms.md#def-program) needs memory for each call that is waiting for another one.

> **NOTE:**
>
> **Definition 1 (Call stack)**  
>
> The **call stack** of a running [program](../chapters/functional-programming.llms.md#def-program) is a [stack](https://morrison-lab.github.io/dsc/chapters/expression-trees.html#def-stack) with one entry for the call that is running and one for each call that the program still has to come back to [\[3\]](#ref-wiktionary_call_stack), [\[4\]](#ref-wikipedia_call_stack). Each entry records what its call still has to do. Returning from a call removes its entry.

> **NOTE:**
>
> **Example 1 (The call stack of `(fact 4)`)**  
>
> While `(fact 0)` runs in [the computation of `(fact 4)`](../chapters/recursive-functions.llms.md#exm-factorial-process), the [call stack](#def-call-stack) has five entries. From top to bottom:
>
> 1.  `(fact 0)`, which is running;
> 2.  `(fact 1)`, which waits to multiply by 1;
> 3.  `(fact 2)`, which waits to multiply by 2;
> 4.  `(fact 3)`, which waits to multiply by 3;
> 5.  `(fact 4)`, which waits to multiply by 4.
>
> Computing `(fact 5)` puts one more entry on the [call stack](#def-call-stack), so it needs more memory.

A call that has nothing left to do does not have to wait on the [call stack](#def-call-stack).

> **NOTE:**
>
> **Definition 2 (Tail position)**  
>
> An [expression](../chapters/writing-functions.llms.md#def-racket-expression) in the [body of a function](../chapters/writing-functions.llms.md#def-function-body) is in **tail position** when the function has nothing left to do after [evaluating](../chapters/writing-functions.llms.md#def-evaluate) it but return its value [\[5, Sec. 1.1.2\]](#ref-racketreference_tail).

> **NOTE:**
>
> **Example 2 (Expressions in tail position and elsewhere)**  
>
> - In [`(define (f n) (g (h n)))`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), the call of `g` is in [tail position](#def-tail-position). The call of `h` is not, since `g` still has to run on its value.
> - In the [body](../chapters/writing-functions.llms.md#def-function-body) [`(if (= n 0) 1 (* n (fact (- n 1))))`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") of `fact` from [Example: A recursive factorial](../chapters/recursive-functions.llms.md#exm-fact), both [branches](../chapters/writing-functions.llms.md#def-branch) are in tail position, since the function returns the value of the branch that runs. The test [`(= n 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") is not, since [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") still has to choose a branch after it. The call `(fact (- n 1))` is not either, since its value still has to be multiplied by `n`.

> **NOTE:**
>
> **Definition 3 (Tail call)**  
>
> A **tail call** is a function call that is in [tail position](#def-tail-position) [\[1, Sec. 1.2.1\]](#ref-abelson1996structure), [\[6\]](#ref-wiktionary_tail_call).

> **NOTE:**
>
> **Example 3 (A factorial that carries its product along)** This version of the [factorial](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-factorial) passes the product so far, `acc`, to each call, so that its [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) is a [tail call](#def-tail-call). [Figure 1](#fig-fact-iter-acc) shows `acc` at each call of `(fact-iter 4 1)`.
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
> *Remark 1* (Tail calls need no more memory in Racket). Racket guarantees that a [tail call](#def-tail-call) takes no extra memory [\[7, Sec. 2.3.3\]](#ref-racketguide_tail): the new call replaces the one that made it, so the [call stack](#def-call-stack) does not grow.

> **NOTE:**
>
> *Remark 2* ([`force()`](https://rdrr.io/r/base/force.html) and [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html) in R). R evaluates an argument only when the function first uses it, so `force(acc)` in [Example 3](#exm-fact-iter) multiplies at each call instead of leaving a chain of products to do at the end. [`Tailcall()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Tailcall.html) is an experimental function added in R 4.4.0. It replaces the current call with the new one instead of adding a call on top of it. An ordinary [tail call](#def-tail-call) in R adds an entry to the [call stack](#def-call-stack), as any other call does.

> **NOTE:**
>
> **Example 4 (The process that `fact-iter` generates)** Replacing each call of `fact-iter` from [Example 3](#exm-fact-iter) with its [body](../chapters/writing-functions.llms.md#def-function-body) shows the steps. Each step is one call with two numbers, so the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) stays the same size. [Figure 2](#fig-waiting-compare) compares them with those of the [recursive `fact`](../chapters/recursive-functions.llms.md).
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

> **NOTE:**
>
> **Definition 4 (Accumulator)**  
>
> An **accumulator** of a [recursive](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) function is a [parameter](../chapters/writing-functions.llms.md#def-parameter) that carries the result so far from each call of the function to the next one [\[8\]](#ref-wiktionary_accumulator).

> **NOTE:**
>
> **Example 5 (The accumulator of `fact-iter`)**  
>
> In [Example 3](#exm-fact-iter), `acc` is an [accumulator](#def-accumulator). As [Figure 1](#fig-fact-iter-acc) shows, it carries the product so far from each call to the next, and the last call returns it. The other [parameter](../chapters/writing-functions.llms.md#def-parameter), `n`, is not an accumulator, since it counts the numbers that are left to multiply.

> **NOTE:**
>
> **Exercise 1 (Ordering a sum with an accumulator)** Here, in shuffled order, are the lines of a definition of `(sum-acc xs total)`, a function that returns `total` plus the sum of the numbers in the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `xs`. The [accumulator](#def-accumulator) is `total`, and the [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) is a [tail call](#def-tail-call).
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
> *Solution 1*. Put the header first, then the test for an empty list, then the value `total` for that case, then the [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call). Racket then returns 6:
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
> *Remark 3* (The order of the lines is unique). In [Solution 1](#sol-sum-list-acc-parsons), no other order works. The [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) has to come last, since its closing parentheses end the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and the definition. The line [`(if (empty? xs)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") opens the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), so it comes before both of its [branches](../chapters/writing-functions.llms.md#def-branch). That leaves `total` between the test and the recursive call, as the branch [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") returns when the list is empty.

> **NOTE:**
>
> Gerald Jay Sussman compares two ways to add numbers, one that defers work and one that does not, in [Lecture 1B, from 17:22](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1042s) [\[9\]](#ref-abelson1986sicpvideos).
>
> Graham Hutton rewrites factorial and Fibonacci with an [accumulator](#def-accumulator) so that they are tail recursive, in [Tail Recursion Explained](https://www.youtube.com/watch?v=_JtPhF8MshA) (16 min) [\[10\]](#ref-hutton2020tail).

> **NOTE:**
>
> - The [Using Helper Functions with Accumulators](https://opendsa-server.cs.vt.edu/OpenDSA/Books/PL/html/FP4.html) page of the free online textbook OpenDSA builds a function that reverses a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) step by step [\[11\]](#ref-opendsa2026pl). Its last exercise picks a function and a list at random, and asks what the call returns. In some of those functions, work remains after the function calls itself, so that call is not a [tail call](#def-tail-call). The code on that page is in JavaScript, where `fp.hd`, `fp.tl`, and `fp.isNull` do the work of Racket’s [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation"), [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation"), and [`empty?`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._empty~3f%29%29 "empty? in the Racket documentation").

# Definitions on this page

- [Definition 1 (Call stack)](#def-call-stack)
- [Definition 2 (Tail position)](#def-tail-position)
- [Definition 3 (Tail call)](#def-tail-call)
- [Definition 4 (Accumulator)](#def-accumulator)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

Wiktionary contributors, “Call stack — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/call_stack>

\[4\]

Wikipedia contributors, “Call stack — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Call_stack>

\[5\]

M. Flatt and PLT, *The Racket reference*. 2026. Available: <https://docs.racket-lang.org/reference/eval-model.html>

\[6\]

Wiktionary contributors, “Tail call — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/tail_call>

\[7\]

M. Flatt, R. B. Findler, and PLT, *The Racket guide*. 2026. Available: <https://docs.racket-lang.org/guide/Lists__Iteration__and_Recursion.html>

\[8\]

Wiktionary contributors, “Accumulator — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/accumulator>

\[9\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[10\]

G. Hutton, “Tail recursion explained.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=_JtPhF8MshA>

\[11\]

OpenDSA Project Contributors, “Programming languages.” 2026. Available: <https://opendsa-server.cs.vt.edu/OpenDSA/Books/PL/html/>

Back to top
