# Writing pure functions

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page follows section 1.1.5, “The Substitution Model for Procedure Application”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Writing Pure Functions” of chapter 3, “Pure Functional Programming”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book.

# 1 Pure functions

> **NOTE:**
>
> **Exercise 1 (Same call, different answer)** This Python code hands out ID numbers:
>
> ``` python
> count = 0
>
> def next_id():
>     global count
>     count = count + 1
>     return count
> ```
>
> The program calls `next_id()` twice in a row. What does each call return?

> **NOTE:**
>
> *Solution 1*. The first call changes [`count`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._count%29%29 "count in the Racket documentation") from 0 to 1 and returns 1. The second call changes [`count`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._count%29%29 "count in the Racket documentation") from 1 to 2 and returns 2.

> **NOTE:**
>
> **Exercise 2 (Is the ID counter a function?)** Continuing from [Exercise 1](#exr-next-id), is there a mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $f$ with no arguments whose value is what `next_id()` returns every time it is called?

> **NOTE:**
>
> *Solution 2*. No. A function with no arguments has exactly one value, but `next_id()` returned 1 and then 2 in [Solution 1](#sol-next-id). What it returns depends on the variable [`count`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._count%29%29 "count in the Racket documentation"), which is not an argument and which each call changes.

> **NOTE:**
>
> **Definition 1 (Side effect)** A **[side effect](https://en.wiktionary.org/wiki/side_effect)** of a piece of code is any change it makes besides returning a value, such as changing a variable, printing, or writing a file. `next_id` in [Exercise 1](#exr-next-id) has a side effect: it changes [`count`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._count%29%29 "count in the Racket documentation").

> **NOTE:**
>
> **Definition 2 (Pure function)** A function in a program is **pure** ([Wikipedia contributors 2026b](#ref-wikipedia_pure_function)) if
>
> - it returns the same value whenever it is called with the same arguments, and
> - it has no side effects ([Definition 1](#def-side-effect)).
>
> A pure function computes a mathematical function ([Definition 1 in Functions (Math for Computer Science)](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function)) of its arguments.

> **NOTE:**
>
> **Definition 3 (Functional programming)** **[Functional programming](https://en.wiktionary.org/wiki/functional_programming)** ([Wikipedia contributors 2026a](#ref-wikipedia_functional_programming)) is a style of programming in which a program is built by defining and applying pure functions ([Definition 2](#def-pure-function)), rather than by running statements that change variables.
>
> > **NOTE:**
> >
> > Brian Harvey opens Berkeley’s CS 61A with [functional programming](https://archive.org/details/ucberkeley_webcast_l28HAzKy0N8) (51 min) ([Harvey 2011](#ref-harvey2011cs61avideos)).

> **NOTE:**
>
> *Remark 1* (Why this course uses functional programming). In a program built from pure functions ([Definition 2](#def-pure-function)), an expression can be replaced by its value anywhere it appears without changing what the program does. That is what makes evaluation by substitution ([Example: Replacing a parameter by its argument](../chapters/writing-functions.llms.md#exm-racket-substitution)) work, and it is also how algebra works: $h(5)$ can be replaced by 15 in any formula. So a pure function can be checked with the same reasoning as a formula, and this course proves facts about programs that way.
>
> `next_id` in [Exercise 1](#exr-next-id) is not pure, so `next_id() + next_id()` cannot be simplified to `2 * next_id()`. On a fresh start, `next_id() + next_id()` returns 3, from $1 + 2$, but `2 * next_id()` returns 2. Racket can change variables too, with [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation"), but this course does not use it.
>
> > **NOTE:**
> >
> > Gerald Jay Sussman explains why the programs written so far can be understood by substitution, and why changing a variable with [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") breaks that, in [Lecture 5A, from 1:43 to 10:30](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=103s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# Definitions on this page

- [Definition 1 (Side effect)](#def-side-effect)
- [Definition 2 (Pure function)](#def-pure-function)
- [Definition 3 (Functional programming)](#def-functional-programming)

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Harvey, Brian. 2011. *Computer Science 61A, Spring 2011: The Structure and Interpretation of Computer Programs*. University of California, Berkeley, via the Internet Archive. <https://archive.org/details/ucberkeley-webcast-PL3E89002AA9B9879E>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Wikipedia contributors. 2026a. *Functional Programming — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Functional_programming>.

Wikipedia contributors. 2026b. *Pure Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Pure_function>.

Back to top
