# Environments and functions

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page follows section 1.3.2, “Constructing Procedures Using Lambda”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Environments and Functions” of chapter 4, “Scope and Closures”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book.

# 1 Local names

> **NOTE:**
>
> **Definition 1 ([`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation"))** The Racket expression
>
> ``` racket
> (let ([name1 e1]
>       ...
>       [namen en])
>   body)
> ```
>
> evaluates `e1`, …, `en`, gives each value its name, and returns the value of `body`, which can use those names. The names last only inside `body`.
>
> A [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") expression is shorthand for applying a [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation") expression ([Definition: `lambda`](../chapters/anonymous-functions.llms.md#def-lambda)): it has the same value as `((lambda (name1 ... namen) body) e1 ... en)`. So [`(let ([s (+ 1 2)]) (* s s))`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") and `((lambda (s) (* s s)) (+ 1 2))` both return 9.
>
> > **NOTE:**
> >
> > Cain uses [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") to save a result that would otherwise be computed twice, and shows how [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") becomes a [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"), in [CS 107 Lecture 22](https://www.youtube.com/watch?v=3LeCydausnk) ([Cain 2008](#ref-cain2008cs107videos)).
> >
> > The Functional Craft of Programming shows how [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") makes a new frame of names and how Racket looks a name up, in [Racket Programming Part 15: Let Revisited](https://www.youtube.com/watch?v=LkK7fZG8US0) (11 min) ([The Functional Craft of Programming 2025](#ref-functionalcraft2025racket)).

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
>
> Since $x^2 - 3x + 2 = (x - 1)(x - 2)$, the roots of $x^2 - 3x + 2$ are 2 and 1:
>
> ``` racket
> (roots 1 -3 2)
> ; '(2 1)
> ```
>
> [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation") does not change a variable: inside the body, `s` stands for one value, as a name does in algebra. So `roots` is a pure function ([Definition: Pure function](../chapters/pure-functions.llms.md#def-pure-function)).

# Definitions on this page

- [Definition 1 (`let`)](#def-let)

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Cain, Jerry. 2008. *Programming Paradigms (Stanford CS107), Lectures 19–23*. Stanford Engineering Everywhere. <https://see.stanford.edu/Course/CS107>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

The Functional Craft of Programming. 2025. *Racket and Functional Programming Videos*. YouTube. <https://www.youtube.com/@stumblingtosomething>.

Back to top
