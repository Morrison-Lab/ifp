# Writing functions

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Expressions, definitions and cases in Racket

Published

Last modified: 2026-12-20 21:10:13 (PST)

> **NOTE:**
>
> This page follows sections 1.1.1 to 1.1.6 of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Writing Functions in R” of chapter 2, “Functions in R”, of Mailund ([2023](#ref-mailund2023functional)). Its examples and exercises were written for this course, not taken from either book. Abelson et al. ([1996](#ref-abelson1996structure)) covers cases in section 1.1.6, “Conditional Expressions and Predicates”; Mailund ([2023](#ref-mailund2023functional)) has no section on them.

# 1 Expressions

> **NOTE:**
>
> **Exercise 1 (Operation first)** Racket writes $7 - 2$ as [`(- 7 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), with the operation first and the parentheses around the whole expression. Predict what each Racket expression returns:
>
> 1.  [`(* (+ 1 2) (- 10 4))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation")
> 2.  [`(- 20 (* 3 (+ 1 1)))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation")
> 3.  [`(+ 1 2 3 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation")
>
> Then write $(2 + 3) \cdot 4 - 1$ in Racket.

> **NOTE:**
>
> *Solution 1*. Work from the innermost parentheses outward.
>
> 1.  [`(+ 1 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is 3 and [`(- 10 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation") is 6, so the expression is [`(* 3 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation"), which returns 18.
> 2.  [`(+ 1 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is 2, so [`(* 3 (+ 1 1))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") is 6, and [`(- 20 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation") returns 14.
> 3.  [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") can take any number of operands, and adds them all, so the expression returns 10.
>
> The expression $(2 + 3) \cdot 4 - 1$ subtracts 1 from the product of $2 + 3$ and 4, so in Racket it is [`(- (* (+ 2 3) 4) 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), which returns 19.
>
> Racket returns the same values:
>
> ``` racket
> (* (+ 1 2) (- 10 4))
> ; 18
> (- 20 (* 3 (+ 1 1)))
> ; 14
> (+ 1 2 3 4)
> ; 10
> (- (* (+ 2 3) 4) 1)
> ; 19
> ```

> **NOTE:**
>
> **Definition 1 (Racket expression, prefix notation)** A **[Racket](https://en.wiktionary.org/wiki/Racket) [expression](https://en.wiktionary.org/wiki/expression)** ([Definition 1 in Expressions and Algorithms (Mathematics for Computational Sciences)](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression)) is one of:
>
> - a constant, such as the number `7`;
> - a name, such as `x` or [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation");
> - an application `(f e1 ... en)`: an expression `f` for an operation or function, followed by its operands `e1`, …, `en`, which are expressions too, all inside one pair of parentheses.
>
> Writing the operation before its operands is called prefix notation. Racket needs no precedence rules, because the nesting of the parentheses says which operation comes first: [`(* (+ 2 3) 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") adds first, and [`(+ 2 (* 3 4))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") multiplies first.

> **NOTE:**
>
> Harold Abelson types numbers, [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") and nested applications into Lisp and names the parts, in MIT’s 6.001 [Lecture 1A, from 30:40](https://www.youtube.com/watch?v=-J_xL4IGhJA&t=1840s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

> **NOTE:**
>
> **Example 1 (The parse tree of a Racket expression)** [Figure 1](#fig-racket-parse-tree) draws the [Racket expression](#def-racket-expression) [`(+ 1 (* 2 3))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") as a [parse tree](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-parse-tree). Each application is a node labeled by its operation, with its operands as children, and each constant or name is a leaf. Racket evaluates the tree from the leaves up: [`(* 2 3)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") is 6, so the whole [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) is [`(+ 1 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"), which is 7.
>
> [![A tree with the operation + at the root and "value 7" beside it. Its children are the leaf 1 and the operation \*, which has "value 6" beside it and the leaves 2 and 3 as its children.](writing-functions_files/figure-html/racket-parse-tree-plot-1.png)](writing-functions_files/figure-html/racket-parse-tree-plot-1.png "Figure 1: The parse tree of (+ 1 (* 2 3)), with the value of each application beside it.")
>
> Figure 1: The parse tree of [`(+ 1 (* 2 3))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"), with the value of each application beside it.
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "layout_parse_tree.R"))
> source(file.path("..", "R", "plot_parse_tree.R"))
> plot_parse_tree(
>   list("+", "1", list("*", "2", "3")),
>   values = c("7", "6")
> )
> ```

> **NOTE:**
>
> *Remark 1* (How Racket evaluates an application). To **evaluate** an application `(f e1 ... en)` ([Definition 1](#def-racket-expression)), Racket evaluates each operand `e1`, …, `en` to a value, then applies `f` to those values. In part 1 of [Exercise 1](#exr-evaluate-nested):
>
> ``` text
> (* (+ 1 2) (- 10 4))
> = (* 3 (- 10 4))
> = (* 3 6)
> = 18
> ```
>
> Each [`=`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") replaces one application by its value, and the evaluation ends with a value, which cannot be simplified further.

# 2 Functions

> **NOTE:**
>
> **Exercise 2 (Reading a definition)** This Racket code defines a function named `h`:
>
> ``` racket
> (define (h x)
>   (- (* x x) (* 2 x)))
> ```
>
> 1.  Write $h(x)$ as a formula in ordinary mathematical notation.
> 2.  What does `(h 5)` return?
> 3.  What does `(h (h 3))` return?

> **NOTE:**
>
> *Solution 2*.
>
> 1.  $h(x) = x^2 - 2x$, since [`(* x x)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") is $x^2$ and [`(* 2 x)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") is $2x$.
> 2.  $h(5) = 25 - 10 = 15$, so `(h 5)` returns 15.
> 3.  Racket first evaluates the argument `(h 3)`, which is $9 - 6 = 3$, and then applies `h` to it, so `(h (h 3))` is `(h 3)` again and returns 3.
>
> Racket returns the same values:
>
> ``` racket
> (h 5)
> ; 15
> (h (h 3))
> ; 3
> ```

> **NOTE:**
>
> **Definition 2 (Function in a program, procedure)**  
>
> A **[function](https://en.wiktionary.org/wiki/function)** in a program ([Wikipedia contributors 2026a](#ref-wikipedia_function_programming)), also called a **[procedure](https://en.wiktionary.org/wiki/procedure)**, **[subroutine](https://en.wiktionary.org/wiki/subroutine)**, **[routine](https://en.wiktionary.org/wiki/routine)**, or **[subprogram](https://en.wiktionary.org/wiki/subprogram)**, is a named piece of code with parameters. Applying it to [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) runs the code, with each parameter standing for its argument, and the run may return a [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value).
>
> A function in a program is not always a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) in the mathematical sense:
>
> - it can have [side effects](../chapters/pure-functions.llms.md#def-side-effect) (defined on a later page), such as printing or changing a variable;
> - its value can depend on more than its arguments, such as the time of day or a variable outside it;
> - it can run forever, or stop with an error, and return no value.
>
> A [pure function](../chapters/pure-functions.llms.md#def-pure-function) (also defined on a later page) has no side effects and depends only on its arguments, so when it returns a value for every argument, it computes a mathematical function of them.

> **NOTE:**
>
> **Example 2 (Two functions in a program that are not mathematical functions)** `greet` prints a line, a side effect, besides returning a value:
>
> ``` racket
> (define (greet name)
>   (displayln "Welcome!")
>   (string-append "Hi, " name))
>
> (greet "Ada")
> ; Welcome!
> ; "Hi, Ada"
> ```
>
> `next-ticket` changes the variable `count` outside it, so applying it twice to the same argument returns two different values:
>
> ``` racket
> (define count 0)
>
> (define (next-ticket prefix)
>   (set! count (+ count 1))
>   (list prefix count))
>
> (next-ticket "A")
> ; '("A" 1)
> (next-ticket "A")
> ; '("A" 2)
> ```
>
> No mathematical function gives two values at the same argument, so `next-ticket` does not compute one.

> **NOTE:**
>
> *Remark 2* (Names that mark a difference). Some languages use two of these names for different kinds of [function in a program](#def-program-function). In Ada, a subprogram is either a procedure or a function: a call of a procedure is a statement, while a call of a function is an expression and returns a value ([ISO/IEC JTC 1/SC 22/WG 9 Ada Rapporteur Group 2023, sec. 6](#ref-ada2022rm)). Racket uses “function” and “procedure” as synonyms: its guide calls `(proc-expr arg-expr ...)` “a function call”, “also known as a procedure application” ([Flatt et al. 2026, sec. 4.3](#ref-racketguide)).

> **NOTE:**
>
> **Definition 3 (Defining a function in Racket)** The Racket definition
>
> ``` racket
> (define (f x1 ... xn)
>   body)
> ```
>
> defines a function named `f` with **parameters** `x1`, …, `xn`: names that stand for its arguments ([Definition 2 in Functions (Mathematics for Computational Sciences)](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument)). To evaluate an application `(f a1 ... an)`, Racket evaluates the arguments `a1`, …, `an`, replaces each parameter in `body` by the value of its argument, and evaluates the result. The value of the application is the value ([Definition 3 in Functions (Mathematics for Computational Sciences)](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value)) of `f` at those arguments.

> **NOTE:**
>
> **Example 3 (Replacing a parameter by its argument)** [Figure 2](#fig-racket-substitution) shows how [Definition 3](#def-racket-define) evaluates `(h 5)`, with `h` from [Exercise 2](#exr-formula-from-code). Its first step replaces each `x` in the body of `h` by the argument 5. Each later step replaces one application by its value ([Remark 1](#rem-evaluation)).
>
> [![Five boxes from top to bottom, joined by arrows: (h 5), (- (\* 5 5) (\* 2 5)), (- 25 (\* 2 5)), (- 25 10), and 15. The arrows are labeled "replace x by 5 in the body of h", "(\* 5 5) is 25", "(\* 2 5) is 10", and "(- 25 10) is 15".](writing-functions_files/figure-html/racket-substitution-plot-1.png)](writing-functions_files/figure-html/racket-substitution-plot-1.png "Figure 2: The steps that evaluate (h 5), each labeled by its replacement.")
>
> Figure 2: The steps that evaluate `(h 5)`, each labeled by its replacement.
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_reduction.R"))
> plot_reduction(
>   steps = c(
>     "(h 5)", "(- (* 5 5) (* 2 5))", "(- 25 (* 2 5))", "(- 25 10)", "15"
>   ),
>   rules = c(
>     "replace x by 5 in the body of h",
>     "(* 5 5) is 25", "(* 2 5) is 10", "(- 25 10) is 15"
>   )
> )
> ```

> **NOTE:**
>
> Gerald Jay Sussman evaluates applications step by step with the substitution model in [Lecture 1B, from 2:31](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=151s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

> **NOTE:**
>
> *Remark 3* (Methods). In object-oriented programming, a **method** ([Wikipedia contributors 2026b](#ref-wikipedia_method_programming)) is a [function in a program](#def-program-function) that belongs to a class of objects. In R, calling a generic function such as [`print`](https://docs.racket-lang.org/reference/Writing.html#%28def._%28%28quote._~23~25kernel%29._print%29%29 "print in the Racket documentation") or `summary` on an object runs the method for that object’s class: `summary` of a numeric vector reports its quartiles and mean, while `summary` of a factor counts the elements at each level:
>
> ``` downlit
> summary(c(2, 4, 4, 5, 10))
> #>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
> #>       2       4       4       5       5      10
> summary(factor(c("cat", "dog", "cat")))
> #> cat dog 
> #>   2   1
> ```
>
> So which code runs depends on the class of the argument, not only on the function’s name.

> **TIP:**
>
> [Is an expression an algorithm?](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#exr-expression-or-algorithm), in *Math for Computer Science*, asks how a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function), an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) and an [algorithm](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-algorithm) differ, and its follow-up parts work through examples.

# 3 Cases

> **NOTE:**
>
> **Exercise 3 (Choosing a case)** A museum sets its ticket price, in dollars, by age:
>
> ``` racket
> (define (ticket-price age)
>   (cond [(< age 5) 0]
>         [(< age 18) 8]
>         [else 12]))
> ```
>
> Each line in square brackets pairs a test with a value. Evaluate `(ticket-price 4)`, `(ticket-price 5)`, `(ticket-price 17)`, and `(ticket-price 70)` by hand.

> **NOTE:**
>
> *Solution 3*. Racket tries the tests in order and returns the value beside the first true one:
>
> - `(ticket-price 4)` returns 0, since $4 < 5$.
> - `(ticket-price 5)` returns 8, since $5 < 5$ is false but $5 < 18$ is true.
> - `(ticket-price 17)` returns 8, since $17 < 18$.
> - `(ticket-price 70)` returns 12, since neither test is true, so the [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") line applies.
>
> Racket returns the same values:
>
> ``` racket
> (ticket-price 4)
> ; 0
> (ticket-price 5)
> ; 8
> (ticket-price 17)
> ; 8
> (ticket-price 70)
> ; 12
> ```

> **NOTE:**
>
> **Exercise 4 (The ticket price by cases)** Continuing from [Exercise 3](#exr-ticket-price), write `ticket-price` as a mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $p$ defined by cases, for a whole number of years $a \ge 0$.

> **NOTE:**
>
> *Solution 4*. In `ticket-price`, Racket reaches the second test only when the first test is false, so the condition for the second case is $5 \le a < 18$ rather than $a < 18$:
>
> $$p(a) =
> \begin{cases}
> 0 & \text{if } a < 5, \\
> 8 & \text{if } 5 \le a < 18, \\
> 12 & \text{if } a \ge 18.
> \end{cases}$$
>
> The [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $p$ gives the values that Racket returns in [Solution 3](#sol-ticket-price): $p(4) = 0$, $p(5) = 8$, $p(17) = 8$, and $p(70) = 12$.

> **NOTE:**
>
> **Definition 4 (True and false in Racket)** Racket writes the two truth values as `#t` (true) and `#f` (false). A comparison such as [`(< 4 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3c%29%29 "< in the Racket documentation") or [`(= 3 7)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") returns one of them, and [`and`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation"), [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation") and [`not`](https://docs.racket-lang.org/reference/booleans.html#%28def._%28%28quote._~23~25kernel%29._not%29%29 "not in the Racket documentation") combine them: [`(and (< 1 2) (< 3 2))`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation") returns `#f`.

> **NOTE:**
>
> **Definition 5 ([`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation"))** The expression [`(if test a b)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") evaluates [`test`](https://docs.python.org/3.14/library/test.html#module-test "test in the Python documentation"), and returns the value of `a` if [`test`](https://docs.python.org/3.14/library/test.html#module-test "test in the Python documentation") is true and the value of `b` if it is false.
>
> The expression
>
> ``` racket
> (cond [test1 a1]
>       [test2 a2]
>       ...
>       [else an])
> ```
>
> evaluates the tests in order and returns the value of the expression beside the first true one, or the value of `an` if none is true. Like a function defined by cases in mathematics, each case of a [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") applies only when every case before it fails.
>
> [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") look like applications ([Definition 1](#def-racket-expression)), but they are not: an application evaluates all of its operands ([Remark 1](#rem-evaluation)), while [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") evaluate only the tests they need and the one branch they return. [`and`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation"), [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation") and [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") are not applications either.

> **NOTE:**
>
> **Example 4 (Absolute value with [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"))** The absolute value $$\mathopen{}\left|x\right|\mathclose{} =
> \begin{cases}
> -x & \text{if } x < 0, \\
> x & \text{otherwise}
> \end{cases}$$ has two cases, so one [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") ([Definition 5](#def-if-cond)) is enough:
>
> ``` racket
> (define (absolute x)
>   (if (< x 0)
>       (- x)
>       x))
> ```
>
> Applied to $-7$ and to $2$, it returns their absolute values:
>
> ``` racket
> (absolute -7)
> ; 7
> (absolute 2)
> ; 2
> ```
>
> Racket already has this function, under the name [`abs`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._abs%29%29 "abs in the Racket documentation").

> **NOTE:**
>
> **Example 5 (The branches of `absolute`)** [Figure 3](#fig-absolute-value-branches) draws the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") in `absolute` ([Example 4](#exm-absolute-value)) as a flowchart. For `(absolute -7)`, the test [`(< -7 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3c%29%29 "< in the Racket documentation") is true, so the evaluation follows the arrow down and returns [`(- -7)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), which is 7. For `(absolute 2)`, the test is false, so it follows the arrow right and returns 2.
>
> [![A diamond holding the test (\< x 0). An arrow labeled true goes down from it to a box holding (- x), and an arrow labeled false goes right from it to a box holding x.](writing-functions_files/figure-html/absolute-value-branches-plot-1.png)](writing-functions_files/figure-html/absolute-value-branches-plot-1.png "Figure 3: The two branches of (if (< x 0) (- x) x).")
>
> Figure 3: The two branches of [`(if (< x 0) (- x) x)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation").
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_cond_flowchart.R"))
> plot_cond_flowchart(tests = "(< x 0)", results = c("(- x)", "x"))
> ```

> **NOTE:**
>
> **Exercise 5 (Ordering the cases of a [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation"))** Here, in shuffled order, are the lines of a definition of `(letter-grade score)`, a function that returns `"A"` for a score of at least 90, `"B"` for at least 80, `"C"` for at least 70, and `"F"` otherwise:
>
> Show code
>
> ``` racket
>         [(>= score 80) "B"]
>         [else "F"]))
> (define (letter-grade score)
>         [(>= score 70) "C"]
>   (cond [(>= score 90) "A"]
> ```
>
> Give the order of these lines that makes `letter-grade` return those grades.

> **NOTE:**
>
> *Solution 5*. In a correct order, the [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") line comes first, and the [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") line comes last, since it closes the [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") and the [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"). The three tests go from the highest bound down:
>
> Show code
>
> ``` racket
> (define (letter-grade score)
>   (cond [(>= score 90) "A"]
>         [(>= score 80) "B"]
>         [(>= score 70) "C"]
>         [else "F"]))
> ```
>
> The order of the tests matters, because [`cond` returns the value beside the first true test](#def-if-cond). With `[(>= score 70) "C"]` first, a score of 95 would pass that test and get `"C"`.
>
> Racket returns those grades:
>
> Show code
>
> ``` racket
> (letter-grade 95)
> ; "A"
> (letter-grade 85)
> ; "B"
> (letter-grade 70)
> ; "C"
> (letter-grade 42)
> ; "F"
> ```

# Definitions on this page

- [Definition 1 (Racket expression, prefix notation)](#def-racket-expression)
- [Definition 2 (Function in a program, procedure)](#def-program-function)
- [Definition 3 (Defining a function in Racket)](#def-racket-define)
- [Definition 4 (True and false in Racket)](#def-booleans)
- [Definition 5 (`if` and `cond`)](#def-if-cond)

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Flatt, Matthew, Robert Bruce Findler, and PLT. 2026. *The Racket Guide*. <https://docs.racket-lang.org/guide/application.html>.

ISO/IEC JTC 1/SC 22/WG 9 Ada Rapporteur Group. 2023. *Ada Reference Manual: Language and Standard Libraries (Ada 2022)*. <http://www.ada-auth.org/standards/22rm/html/RM-6.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Wikipedia contributors. 2026a. *Function (Computer Programming) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Function_(computer_programming)>.

Wikipedia contributors. 2026b. *Method (Computer Programming) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Method_(computer_programming)>.

Back to top
