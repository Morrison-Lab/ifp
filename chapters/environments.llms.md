# Environments and functions

Code

Published

Last modified: 2027-01-01 09:48:43 (PST)

> **NOTE:**
>
> This page follows section 1.3.2, “Constructing Procedures Using Lambda”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Environments and Functions” of chapter 4, “Scope and Closures”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book.

# 1 Local names

> **NOTE:**
>
> **Definition 1 (`let`)** The [Racket expression](../chapters/writing-functions.llms.md#def-racket-expression)
>
> ``` racket
> (let ([name1 e1]
>       ...
>       [namen en])
>   body)
> ```
>
> evaluates `e1`, …, `en`, gives each value its name, and returns the value of `body`, which can use those names. The names last only inside `body`.

> **NOTE:**
>
> *Remark 1* (`let` as a `lambda` applied to its values). A [`let`](#def-let) [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) is shorthand for applying a [`lambda` expression](../chapters/anonymous-functions.llms.md#def-lambda): [`(let ([name1 e1] ... [namen en]) body)`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") has the same value as `((lambda (name1 ... namen) body) e1 ... en)`. So [`(let ([s (+ 1 2)]) (* s s))`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") and `((lambda (s) (* s s)) (+ 1 2))` both return 9.

> **NOTE:**
>
> Cain uses [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") to save a result that would otherwise be computed twice, and shows how [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") becomes a [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"), in [CS 107 Lecture 22](https://www.youtube.com/watch?v=3LeCydausnk) [\[3\]](#ref-cain2008cs107videos).
>
> The Functional Craft of Programming shows how [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") makes a new frame of names and how Racket looks a name up, in [Racket Programming Part 15: Let Revisited](https://www.youtube.com/watch?v=LkK7fZG8US0) (11 min) [\[4\]](#ref-functionalcraft2025racket).

> **NOTE:**
>
> **Example 1 (Naming a value used twice)** The solutions of $a x^2 + b x + c = 0$ with $a \ne 0$ and $b^2 - 4ac \ge 0$ are $$x = \frac{-b \pm s}{2a}, \qquad \text{where } s = \sqrt{b^2 - 4ac}.$$ Both solutions use $s$, so a [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") names it and computes it once:
>
> ``` racket
> (define (roots a b c)
>   (let ([s (sqrt (- (* b b) (* 4 a c)))])
>     (list (/ (+ (- b) s) (* 2 a))
>           (/ (- (- b) s) (* 2 a)))))
> ```

> **NOTE:**
>
> **Example 2 (Calling `roots`)** Since $x^2 - 3x + 2 = (x - 1)(x - 2)$, the roots of $x^2 - 3x + 2$ are 2 and 1, as the function of [Example 1](#exm-quadratic-roots) finds:
>
> ``` racket
> (roots 1 -3 2)
> ; '(2 1)
> ```
>
> [Figure 1](#fig-quadratic-roots) shows the graph meeting zero at 1 and at 2.
>
> [![The graph of y = x^2 - 3x + 2 for x from -0.5 to 3.5, a parabola that crosses zero at x = 1 and x = 2.](environments_files/figure-html/quadratic-roots-plot-1.png)](environments_files/figure-html/quadratic-roots-plot-1.png "Figure 1: The graph of x^2 - 3x + 2 is zero at the two roots.")
>
> Figure 1: The graph of $x^2 - 3x + 2$ is zero at the two roots.
>
> The [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") in [Example 1](#exm-quadratic-roots) does not change a [variable](../chapters/functional-programming.llms.md#def-variable): inside its [body](../chapters/writing-functions.llms.md#def-function-body), `s` stands for one value, as a name does in algebra. So `roots` is a [pure function](../chapters/pure-functions.llms.md#def-pure-function).

# Definitions on this page

- [Definition 1 (`let`)](#def-let)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

J. Cain, “Programming paradigms (Stanford CS107), lectures 19–23.” Stanford Engineering Everywhere, 2008. Available: <https://see.stanford.edu/Course/CS107>

\[4\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

Back to top
