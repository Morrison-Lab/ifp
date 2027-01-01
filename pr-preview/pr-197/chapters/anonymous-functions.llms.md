# Functions without names

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Published

Last modified: 2027-01-01 09:34:47 (PST)

> **NOTE:**
>
> This page follows section 1.3.2, “Constructing Procedures Using Lambda”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Functions Don’t Have Names” of chapter 2, “Functions in R”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book. Local names with [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation"), which the course used to teach beside [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"), are now on [Environments and functions](../chapters/environments.llms.md).

# 1 Anonymous functions

> **NOTE:**
>
> **Exercise 1 (A function with no name)** The function `pair-with` takes a list `L` and a value `y`:
>
> ``` racket
> (define (pair-with L y)
>   (map (lambda (x) (list x y)) L))
> ```
>
> Predict what each expression returns:
>
> 1.  `((lambda (x) (* x x)) 7)`
> 2.  [`(map (lambda (x) (* 2 x)) (list 1 2 3))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation")
> 3.  `(pair-with (list 1 2 3) "a")`

> **NOTE:**
>
> *Solution 1*. [`(lambda (x) (* x x))`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") is the function that squares its argument, written in place without a name.
>
> 1.  Applying it to 7 returns 49.
> 2.  [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") applies the doubling function to each element, and returns `'(2 4 6)`.
> 3.  In the [body](../chapters/writing-functions.llms.md#def-function-body) of `pair-with`, `y` is `"a"`, so [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") applies the function $x \mapsto (x, \text{"a"})$ to each element, and returns `'((1 "a") (2 "a") (3 "a"))`.

> **NOTE:**
>
> *Remark 1* (The same three values from Racket). Racket returns the values that [Solution 1](#sol-pair-with) finds by hand:
>
> Show code
>
> ``` racket
> ((lambda (x) (* x x)) 7)
> ; 49
> (map (lambda (x) (* 2 x)) (list 1 2 3))
> ; '(2 4 6)
> (pair-with (list 1 2 3) "a")
> ; '((1 "a") (2 "a") (3 "a"))
> ```

> **NOTE:**
>
> **Definition 1 (`lambda`)**  
>
> The Racket expression
>
> ``` racket
> (lambda (x1 ... xn)
>   body)
> ```
>
> is a **[`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") expression**. Its value is the function with parameters `x1`, …, `xn` whose value at its arguments is the value of `body`, found as in [Definition: Defining a function in Racket](../chapters/writing-functions.llms.md#def-racket-define). The function has no name.

> **NOTE:**
>
> *Remark 2* (Names that the body of a `lambda` can use). The [body](../chapters/writing-functions.llms.md#def-function-body) of a [`lambda` expression](#def-lambda) may use any name defined where the expression appears, as the body of the [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") in the `pair-with` function of [Exercise 1](#exr-pair-with) uses `y`, a [parameter](../chapters/writing-functions.llms.md#def-parameter) of `pair-with`.

> **NOTE:**
>
> *Remark 3* (`define` as a shorthand for `lambda`). The definition [`(define (f x) body)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") is shorthand for [`(define f (lambda (x) body))`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"): it gives the name `f` to the function the [`lambda` expression](#def-lambda) makes.

> **NOTE:**
>
> Jerry Cain uses [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") with [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") in Scheme, the language Racket grew out of, in [Stanford CS 107 Lecture 22](https://www.youtube.com/watch?v=3LeCydausnk) [\[3\]](#ref-cain2008cs107videos).
>
> Harold Abelson defines `square` with [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") and explains that [`(define (square x) ...)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") is shorthand for it, in [Lecture 1A, from 43:17](https://www.youtube.com/watch?v=-J_xL4IGhJA&t=2597s) [\[4\]](#ref-abelson1986sicpvideos).

# 2 The lambda calculus

> **NOTE:**
>
> **Definition 2 (Lambda term)**  
>
> A **lambda term** is an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) written in one of three forms [\[5\]](#ref-barendregt2000introduction), definition 2.1, [\[6\]](#ref-wiktionary_lambda_term):
>
> - a [variable](../chapters/functional-programming.llms.md#def-variable), such as $x$;
> - $\lambda x.\, M$, where $x$ is a variable and $M$ is a lambda term: the function with [parameter](../chapters/writing-functions.llms.md#def-parameter) $x$ and [body](../chapters/writing-functions.llms.md#def-function-body) $M$;
> - $M\; N$, where $M$ and $N$ are lambda terms: the function $M$ applied to the [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) $N$.

> **NOTE:**
>
> *Remark 4* (Grouping in a lambda term). Parentheses show how a [lambda term](#def-lambda-term) is grouped. Without them, [applications](../chapters/writing-functions.llms.md#def-racket-expression) group from the left, so $L\; M\; N$ means $(L\; M)\; N$, and the [body](../chapters/writing-functions.llms.md#def-function-body) of a function extends as far to the right as it can.

> **NOTE:**
>
> **Example 1 (Two groupings of the same symbols)**  
>
> The [lambda term](#def-lambda-term) $\lambda x.\, x\; y$ is a function, and its [body](../chapters/writing-functions.llms.md#def-function-body) is $x\; y$. The lambda term $(\lambda x.\, x)\; y$ is not: it applies the function $\lambda x.\, x$ to $y$.

> **NOTE:**
>
> **Definition 3 (Beta reduction)** **Beta reduction** is the step that replaces a [lambda term](#def-lambda-term) of the form $(\lambda x.\, M)\; N$, a function applied to an [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), by the [body](../chapters/writing-functions.llms.md#def-function-body) of the function with the argument in place of the [parameter](../chapters/writing-functions.llms.md#def-parameter) [\[7, Sec. 2\]](#ref-church1936unsolvable), [\[8\]](#ref-wiktionary_beta_reduction):
>
> $$(\lambda x.\, M)\; N \;\to\; M[x := N]
> \tag{1}$$
>
> Here $M[x := N]$ is the body $M$ with each $x$ replaced by $N$. Before that replacement, each parameter inside $M$ that is named $x$, or has the name of a [variable](../chapters/functional-programming.llms.md#def-variable) in $N$, is renamed, after its $\lambda$ and in its body, to a name used nowhere else in $M$ or $N$, so that two different variables never share a name.

> **NOTE:**
>
> **Example 2 (Two beta reductions)**  
>
> The [lambda term](#def-lambda-term) $\lambda x.\, \lambda y.\, x$ is a function that returns another function. Applying it to $a$, and then applying the result to $b$, takes two [beta reductions](#def-beta-reduction):
>
> $$\begin{aligned}
> ((\lambda x.\, \lambda y.\, x)\; a)\; b
> &\to (\lambda y.\, a)\; b \\
> &\to a
> \end{aligned}
> \tag{2}$$
>
> The first step replaces $x$ by $a$. The second replaces each $y$ in the [body](../chapters/writing-functions.llms.md#def-function-body) $a$ by $b$, and there is none, so $b$ disappears.

> **NOTE:**
>
> **Example 3 (The same two beta reductions in Racket)** With the numbers 1 and 2 in place of $a$ and $b$, the [lambda term](#def-lambda-term) of [Example 2](#exm-lambda-calculus) returns its first [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument):
>
> Show code
>
> ``` racket
> (((lambda (x) (lambda (y) x)) 1) 2)
> ; 1
> ```
>
> [Figure 1](#fig-lambda-calculus) shows the two [beta reductions](#def-beta-reduction).
>
> [![Three boxes from top to bottom, joined by arrows: (((lambda (x) (lambda (y) x)) 1) 2), ((lambda (y) 1) 2), and 1. The arrows are labeled "replace x by 1" and "replace y by 2 (the body has no y)".](anonymous-functions_files/figure-html/lambda-calculus-plot-1.png)](anonymous-functions_files/figure-html/lambda-calculus-plot-1.png "Figure 1: The two steps, with the replacement each one makes beside its arrow.")
>
> Figure 1: The two steps, with the replacement each one makes beside its arrow.
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_reduction.R"))
> plot_reduction(
>   steps = c(
>     "(((lambda (x) (lambda (y) x)) 1) 2)", "((lambda (y) 1) 2)", "1"
>   ),
>   rules = c("replace x by 1", "replace y by 2 (the body has no y)")
> )
> ```

> **NOTE:**
>
> **Definition 4 (Lambda calculus)**  
>
> The **lambda calculus** is a model of computation, a set of rules that says exactly what a computation is [\[9\]](#ref-wiktionary_lambda_calculus). In it, functions, their [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), and their results are all [lambda terms](#def-lambda-term). A computation starts from a lambda term and repeats one step, [beta reduction](#def-beta-reduction), on any part of the term that has the form $(\lambda x.\, M)\; N$. It ends when no part has that form [\[7, Sec. 2\]](#ref-church1936unsolvable), and some computations never end.

> **NOTE:**
>
> **Example 4 (A computation that never ends)**  
>
> The [lambda term](#def-lambda-term) $\lambda x.\, x\; x$ applies its [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) to itself. Applying this function to itself gives a computation in the [lambda calculus](#def-lambda-calculus) whose first [beta reduction](#def-beta-reduction) returns the term it started from:
>
> $$(\lambda x.\, x\; x)\; (\lambda x.\, x\; x) \;\to\; (\lambda x.\, x\; x)\; (\lambda x.\, x\; x)
> \tag{3}$$
>
> The next step is the same step again, so the computation never ends.

> **NOTE:**
>
> *Remark 5* (Where the name comes from).
>
> The word [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") comes from the [lambda calculus](#def-lambda-calculus): Racket spells the function $\lambda x.\, M$ as [`(lambda (x) M)`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"). The lambda calculus has no numbers, strings, or loops [\[10\]](#ref-crichton2019cs242), and Racket adds them. With numbers and multiplication added, the function in [Exercise 1](#exr-pair-with) that squares its [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) is $\lambda x.\, x \cdot x$.
>
> *Media:* Will Crichton’s [notes on the lambda calculus](https://stanford-cs242.github.io/f19/lectures/02-1-lambda-calculus), from Stanford’s CS 242, *Programming Languages*, go further.

> **NOTE:**
>
> Graham Hutton introduces the lambda calculus, from Church’s idea of a function to encoding true and false, in [Lambda Calculus](https://www.youtube.com/watch?v=eis11j_iGMs) (13 min) [\[11\]](#ref-hutton2017lambda).

> **NOTE:**
>
> *Remark 6* (Racket evaluates the argument first).
>
> When Racket replaces a [parameter](../chapters/writing-functions.llms.md#def-parameter) by its [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), as in [Example: Replacing a parameter by its argument](../chapters/writing-functions.llms.md#exm-racket-substitution), it does a [beta reduction](#def-beta-reduction) whose argument it has already [evaluated](../chapters/writing-functions.llms.md#def-evaluate). The [lambda calculus](#def-lambda-calculus) does not require that order [\[5, Ch. 4\]](#ref-barendregt2000introduction). In the next [expression](../chapters/writing-functions.llms.md#def-racket-expression), replacing `x` at once would give 5, because the body has no `x`. Racket evaluates [`(/ 1 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2F%29%29 "/ in the Racket documentation") first, and stops with an error:
>
> Show code
>
> ``` racket
> ((lambda (x) 5) (/ 1 0))
> ; /: division by zero
> ```

> **NOTE:**
>
> *Remark 7* (Using the lambda calculus to describe meaning).
>
> Linguists also use the [lambda calculus](#def-lambda-calculus), to say what words and phrases mean [\[12\]](#ref-janssen2025montague). The phrase “is wise” can mean the function $\lambda x.\, W\; x$, where $W\; x$ says that $x$ is wise. Applying it to Socrates, denoted $s$, takes one [beta reduction](#def-beta-reduction), and gives the meaning of the sentence “Socrates is wise”:
>
> $$(\lambda x.\, W\; x)\; s \;\to\; W\; s
> \tag{4}$$
>
> The step is the same as in [Racket](#rem-racket-beta-reduction).

> **NOTE:**
>
> *Remark 8* (Comparing the linguists’ lambda calculus with Racket). The [lambda calculus](#def-lambda-calculus) of [Remark 7](#rem-lambda-semantics) serves a different purpose from a Racket [program](../chapters/functional-programming.llms.md#def-program):
>
> - Racket [evaluates](../chapters/writing-functions.llms.md#def-evaluate) an [expression](../chapters/writing-functions.llms.md#def-racket-expression) to find its value. A linguist’s term says how the meanings of the parts of a sentence combine.
> - Linguists usually give each [lambda term](#def-lambda-term) a type, which says what the term can be applied to [\[13, Secs. 1.1, 5.1\]](#ref-benzmuller2024church). Many programming languages use types too, but the terms on this page have no types.

# Definitions on this page

- [Definition 1 (`lambda`)](#def-lambda)
- [Definition 2 (Lambda term)](#def-lambda-term)
- [Definition 3 (Beta reduction)](#def-beta-reduction)
- [Definition 4 (Lambda calculus)](#def-lambda-calculus)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

J. Cain, “Programming paradigms (Stanford CS107), lectures 19–23.” Stanford Engineering Everywhere, 2008. Available: <https://see.stanford.edu/Course/CS107>

\[4\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[5\]

H. Barendregt and E. Barendsen, “Introduction to lambda calculus.” 2000. Available: <https://www.karlin.mff.cuni.cz/~krajicek/lambda.pdf>

\[6\]

Wiktionary contributors, “Lambda term — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/lambda_term>

\[7\]

A. Church, “An unsolvable problem of elementary number theory,” *American Journal of Mathematics*, vol. 58, no. 2, pp. 345–363, 1936, doi: [10.2307/2371045](https://doi.org/10.2307/2371045).

\[8\]

Wiktionary contributors, “Beta reduction — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/beta_reduction>

\[9\]

Wiktionary contributors, “Lambda calculus — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/lambda_calculus>

\[10\]

W. Crichton, “CS 242: Programming languages, fall 2019.” Stanford University, 2019. Available: <https://stanford-cs242.github.io/f19/>

\[11\]

G. Hutton, “Lambda calculus.” Computerphile, YouTube, 2017. Available: <https://www.youtube.com/watch?v=eis11j_iGMs>

\[12\]

T. M. V. Janssen and T. E. Zimmermann, “Montague semantics,” in *The Stanford encyclopedia of philosophy*, Metaphysics Research Lab, Stanford University, 2025. Available: <https://plato.stanford.edu/entries/montague-semantics/>

\[13\]

C. Benzmüller and P. Andrews, “Church’s type theory,” in *The Stanford encyclopedia of philosophy*, Metaphysics Research Lab, Stanford University, 2024. Available: <https://plato.stanford.edu/entries/type-theory-church/>

Back to top
