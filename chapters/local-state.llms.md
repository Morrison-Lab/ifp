# Local state

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Functions that remember earlier calls

Published

Last modified: 2027-01-02 00:33:52 (PST)

> **NOTE:**
>
> The notes on [local state variables](#def-local-state) follow section 3.1.1 of Abelson et al. [\[1\]](#ref-abelson1996structure). The counter in the examples is from Lecture 5A of Abelson and Sussman [\[2\]](#ref-abelson1986sicpvideos), with new code. The exercises and the figure were written for this course.

> **NOTE:**
>
> CSCI 201 does not use [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation"), so you do not need this page for that course.

# 1 Remembering between calls

The function that `(adder 3)` returns in [Example: A function that returns a function](../chapters/closures.llms.md#exm-adder) still knows `d` after `adder` has returned. The function and `d` form a [closure](../chapters/closures.llms.md#def-closure). A closure that also changes its [variable](../chapters/functional-programming.llms.md#def-variable), with Racket’s [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") or R’s `<<-`, remembers values between calls, as an object does.

> **NOTE:**
>
> **Example 1 (A function that makes counters)**  
>
> `make-counter` takes no arguments. It names a [variable](../chapters/functional-programming.llms.md#def-variable) `count`, and it returns a [`lambda`](../chapters/anonymous-functions.llms.md#def-lambda) that changes `count`:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (make-counter)
>   (let ([count 0])
>     (lambda ()
>       (set! count (+ count 1))
>       count)))
> ```
>
> [`(set! count (+ count 1))`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") changes `count` to the value of [`(+ count 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation").
>
> ## R
>
> Show code
>
> ``` downlit
> make_counter <- function() {
>   count <- 0
>   function() {
>     count <<- count + 1
>     count
>   }
> }
> ```
>
> `count <<- count + 1` changes the `count` that already exists outside the inner function. With `<-` in its place, the inner function would make a new variable `count` of its own at each call, and every call would return 1.

> **NOTE:**
>
> *Remark 1* (Two expressions in one body). In `make-counter` from [Example 1](#exm-make-counter), the [body](../chapters/writing-functions.llms.md#def-function-body) of the inner [function](../chapters/writing-functions.llms.md#def-program-function) holds two [expressions](../chapters/writing-functions.llms.md#def-racket-expression). They are evaluated in order, and the function returns the value of the last one.

> **NOTE:**
>
> **Example 2 (A function that counts its own calls)**  
>
> `ticket` is a counter that `make-counter` from [Example 1](#exm-make-counter) makes:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define ticket (make-counter))
> (list (ticket) (ticket) (ticket))
> ; '(1 2 3)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> ticket <- make_counter()
> c(ticket(), ticket(), ticket())
> #> [1] 1 2 3
> ```
>
> The call of `make-counter` is over before the first call of `ticket`. Still, `ticket` keeps the [variable](../chapters/functional-programming.llms.md#def-variable) `count`, as `(adder 3)` in [Example: A function that returns a function](../chapters/closures.llms.md#exm-adder) keeps `d`.

> **NOTE:**
>
> **Definition 1 (Local state variable)**  
>
> A **local state variable** of a [program function](../chapters/writing-functions.llms.md#def-program-function) is a [variable](../chapters/functional-programming.llms.md#def-variable) that
>
> - the function changes when it is applied,
> - keeps its value from one call to the next, and
> - is made by a [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") or by a call of another function around this one, so that code elsewhere cannot use its name
>
> [\[1, Sec. 3.1.1\]](#ref-abelson1996structure), [\[3\]](#ref-wiktionary_local), [\[4\]](#ref-wiktionary_state_variable).
>
> Changing the variable is a [side effect](../chapters/pure-functions.llms.md#def-side-effect).

> **NOTE:**
>
> **Example 3 (Two counters that do not share a count)**  
>
> In [Example 2](#exm-ticket), `count` is a [local state variable](#def-local-state) of `ticket`. Each call of `make-counter` makes a new `count`, so two counters count separately:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define door-a (make-counter))
> (define door-b (make-counter))
> (list (door-a) (door-a) (door-b) (door-a))
> ; '(1 2 1 3)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> door_a <- make_counter()
> door_b <- make_counter()
> c(door_a(), door_a(), door_b(), door_a())
> #> [1] 1 2 1 3
> ```

> **NOTE:**
>
> **Example 4 (The two counts after each call)** [Figure 1](#fig-two-counters) shows the counts of `door-a` and `door-b` after each call in [Example 3](#exm-two-counters).
>
> [![Step chart of two counts against the number of calls made, from 0 to 4. The count of door-a goes 0, 1, 2, 2, 3. The count of door-b goes 0, 0, 0, 1, 1.](local-state_files/figure-html/two-counters-plot-1.png)](local-state_files/figure-html/two-counters-plot-1.png "Figure 1: The count of two counters made by make-counter, after each of the calls (door-a), (door-a), (door-b), and (door-a). A call changes only the count of the counter that was called.")
>
> Figure 1: The `count` of two counters made by `make-counter`, after each of the calls `(door-a)`, `(door-a)`, `(door-b)`, and `(door-a)`. A call changes only the count of the counter that was called.

> **NOTE:**
>
> Gerald Jay Sussman writes `make-counter`, a function that returns a function that changes a [variable](../chapters/functional-programming.llms.md#def-variable) it captured, and draws its environments, in [Lecture 5A, from 47:43](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=2863s) [\[2\]](#ref-abelson1986sicpvideos).

> **NOTE:**
>
> **Exercise 1 (A counter that does not count)** Each call of `stuck` was meant to return the next number, starting from 1:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define stuck
>   (lambda ()
>     (let ([count 0])
>       (set! count (+ count 1))
>       count)))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> stuck <- function() {
>   count <- 0
>   count <- count + 1
>   count
> }
> ```
>
> Explain what the first three calls of `stuck` return.

> **NOTE:**
>
> *Solution 1*. Every call returns 1:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define stuck
>   (lambda ()
>     (let ([count 0])
>       (set! count (+ count 1))
>       count)))
> (list (stuck) (stuck) (stuck))
> ; '(1 1 1)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> stuck <- function() {
>   count <- 0
>   count <- count + 1
>   count
> }
> c(stuck(), stuck(), stuck())
> #> [1] 1 1 1
> ```
>
> Each call of `stuck` makes a new `count`, starts it at 0, and adds 1. In [Example 1](#exm-make-counter), `count` is made once, by the call of `make-counter`.

> **NOTE:**
>
> **Exercise 2 (Remembering the largest number)** A [program](../chapters/functional-programming.llms.md#def-program) reads the rainfall of one day at a time, in millimeters, and needs the largest one so far after each reading. Suppose that `wettest` is the value of `(make-largest 0)`. Then `(wettest 12)`, `(wettest 9)`, and `(wettest 15)`, called in that order, return 12, 12, and 15. The function `wettest` returns the largest of 0 and all the numbers it has been given so far. [`(max a b)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._max%29%29 "max in the Racket documentation") returns the larger of two numbers.
>
> Define `(make-largest start)`, which returns such a function for any starting number `start`.

> **NOTE:**
>
> *Solution 2*. The [local state variable](#def-local-state) `largest` starts at `start`. Each call replaces it with the larger of itself and the new number:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (make-largest start)
>   (let ([largest start])
>     (lambda (x)
>       (set! largest (max largest x))
>       largest)))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> make_largest <- function(start) {
>   largest <- start
>   function(x) {
>     largest <<- max(largest, x)
>     largest
>   }
> }
> ```

> **NOTE:**
>
> *Remark 2* (The largest of three numbers, one call at a time).
>
> `wettest` is a function that the `make-largest` of [Solution 2](#sol-largest-so-far) returns:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define wettest (make-largest 0))
> (list (wettest 12) (wettest 9) (wettest 15))
> ; '(12 12 15)
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> wettest <- make_largest(0)
> c(wettest(12), wettest(9), wettest(15))
> #> [1] 12 12 15
> ```
>
> `wettest` does not keep the numbers themselves. The largest one so far is all that the next call needs.

# 2 Calls whose order matters

A function with a [local state variable](#def-local-state) is not [pure](../chapters/pure-functions.llms.md#def-pure-function), because changing the [variable](../chapters/functional-programming.llms.md#def-variable) is a [side effect](../chapters/pure-functions.llms.md#def-side-effect).

> **NOTE:**
>
> **Example 5 (The same call with different values)**  
>
> `clicker` is a counter from `make-counter` in [Example 1](#exm-make-counter). For a number $x$, $x - x = 0$, but two calls of `clicker` return different values:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define clicker (make-counter))
> (- (clicker) (clicker))
> ; -1
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> clicker <- make_counter()
> clicker() - clicker()
> #> [1] -1
> ```
>
> The first call returns 1 and the second returns 2, so the difference is $1 - 2 = -1$.

> **NOTE:**
>
> *Remark 3* (The order of two calls). In [Example 5](#exm-state-order), the first call of `clicker` returns 1 and the second returns 2. If the subtraction took the value of the second call minus the value of the first, the difference would be $2 - 1 = 1$ and not $1 - 2 = -1$. So the difference depends on the order of the calls.

> **NOTE:**
>
> **Exercise 3 (The largest number without changing a variable)** The function `wettest` from [Exercise 2](#exr-largest-so-far) changes a [variable](../chapters/functional-programming.llms.md#def-variable) at every call. A [pure function](../chapters/pure-functions.llms.md#def-pure-function) can find the last value that `wettest` returns, if the [program](../chapters/functional-programming.llms.md#def-program) gives it all the numbers at once as a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list). [`(first numbers)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") returns the first element of a list, and [`(rest numbers)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") returns the list of the other elements.
>
> Define a pure function `(largest-from start numbers)`, which returns the largest of `start` and the elements of the list `numbers`.

> **NOTE:**
>
> *Solution 3*. What `wettest` keeps in a [variable](../chapters/functional-programming.llms.md#def-variable), `largest-from` passes to its next call as an argument:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (largest-from start numbers)
>   (if (empty? numbers)
>       start
>       (largest-from (max start (first numbers))
>                     (rest numbers))))
> (largest-from 0 (list 12 9 15))
> ; 15
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> largest_from <- function(start, numbers) {
>   if (length(numbers) == 0) {
>     start
>   } else {
>     largest_from(max(start, numbers[1]), numbers[-1])
>   }
> }
> largest_from(0, c(12, 9, 15))
> #> [1] 15
> ```
>
> The [recursive](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) call has a larger or equal `start`, and one number fewer to look at.

> **NOTE:**
>
> *Remark 4* (State passed as an argument). The `largest-from` of [Solution 3](#sol-state-as-argument) changes no [variable](../chapters/functional-programming.llms.md#def-variable), and its value depends only on its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so it is [pure](../chapters/pure-functions.llms.md#def-pure-function).

# Definitions on this page

- [Definition 1 (Local state variable)](#def-local-state)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[3\]

Wiktionary contributors, “Local — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/local>

\[4\]

Wiktionary contributors, “State variable — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/state_variable>

Back to top
