# Writing functions

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Expressions, definitions and cases in Racket

Published

Last modified: 2027-01-02 00:36:15 (PST)

> **NOTE:**
>
> This page follows sections 1.1.1 to 1.1.6 of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Writing Functions in R” of chapter 2, “Functions in R”, of Mailund [\[2\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from either book. Abelson et al. [\[1\]](#ref-abelson1996structure) covers cases in section 1.1.6, “Conditional Expressions and Predicates”; Mailund [\[2\]](#ref-mailund2023functional) has no section on them.

# 1 Expressions

> **NOTE:**
>
> **Exercise 1 (Operation first)** Racket writes $7 - 2$ as [`(- 7 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), with the operation first and the parentheses around the whole expression. Predict what each Racket expression returns:
>
> 1.  [`(* (+ 1 2) (- 10 4))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation")
> 2.  [`(- 20 (* 3 (+ 1 1)))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation")
> 3.  [`(+ 1 2 3 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation")

> **NOTE:**
>
> *Solution 1*. Work from the innermost parentheses outward.
>
> 1.  [`(+ 1 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is 3 and [`(- 10 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation") is 6, so [`(* 3 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") returns 18.
> 2.  [`(+ 1 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is 2 and [`(* 3 2)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") is 6, so [`(- 20 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation") returns 14.
> 3.  [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") takes any number of operands, so [`(+ 1 2 3 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") returns 10.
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
> ```

> **NOTE:**
>
> **Exercise 2 (Translating a formula into Racket)** Write $(2 + 3) \cdot 4 - 1$ in Racket.

> **NOTE:**
>
> *Solution 2*. The expression $(2 + 3) \cdot 4 - 1$ subtracts 1 from the product of $2 + 3$ and 4, so in Racket it is [`(- (* (+ 2 3) 4) 1)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), which returns 19:
>
> Show code
>
> ``` racket
> (- (* (+ 2 3) 4) 1)
> ; 19
> ```

> **NOTE:**
>
> **Definition 1 (Racket expression)**  
>
> A **Racket expression** is an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) written in one of these forms:
>
> - a constant, such as the number `7`;
> - a name, such as `x` or [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation");
> - an application `(f e1 ... en)`: an expression `f` for an operation or function, followed by its operands `e1`, …, `en`, which are expressions too, all inside one pair of parentheses.

> **NOTE:**
>
> Harold Abelson types numbers, [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") and nested applications into Lisp and names the parts, in MIT’s 6.001 [Lecture 1A, from 30:40](https://www.youtube.com/watch?v=-J_xL4IGhJA&t=1840s) [\[3\]](#ref-abelson1986sicpvideos).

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
> **Definition 2 (Prefix notation)**  
>
> **Prefix notation** is a way of writing an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) with each operation before its operands [\[4\]](#ref-wiktionary_prefix_notation).

> **NOTE:**
>
> *Remark 1* (No precedence rules in Racket). [Racket expressions](#def-racket-expression) use [prefix notation](#def-prefix-notation). They need no precedence rules, because the nesting of the parentheses says which operation comes first: [`(* (+ 2 3) 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") adds first, and [`(+ 2 (* 3 4))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") multiplies first.

> **NOTE:**
>
> **Definition 3 (Evaluate)**  
>
> To **evaluate** a [Racket expression](#def-racket-expression) is to compute the [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value) that it stands for [\[5\]](#ref-wiktionary_evaluate).

> **NOTE:**
>
> *Remark 2* (How Racket evaluates an application).
>
> To [evaluate](#def-evaluate) an [application](#def-racket-expression) `(f e1 ... en)`, Racket evaluates each operand `e1`, …, `en` to a value, then applies `f` to those values. In part 1 of [Exercise 1](#exr-evaluate-nested):
>
> ``` text
> (* (+ 1 2) (- 10 4))
> = (* 3 (- 10 4))
> = (* 3 6)
> = 18
> ```
>
> Each [`=`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") replaces one application by its value, and the evaluation ends with a value, which cannot be simplified further.

> **NOTE:**
>
> *Remark 3* (Program expressions and mathematical expressions). The mathematical [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) $0.1 + 0.2$ stands for its [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value), whether or not anyone works that value out. A computer has to [evaluate](#def-evaluate) a [Racket expression](#def-racket-expression), and that work can go differently from the mathematics. In [Solution 2](#sol-formula-to-racket) it does not: the Racket expression there has the same value as the formula.

> **NOTE:**
>
> *Remark 4* (Ways a program can differ from the mathematics). When Racket [evaluates](#def-evaluate) an [expression](#def-racket-expression):
>
> - It can round a decimal such as `0.1`, and round the result of each operation on decimals.
> - It can stop with an error, or run forever, and return no value.
> - It can have a [side effect](../chapters/pure-functions.llms.md#def-side-effect) such as printing (defined on a later page).
> - It can return a different value the next time: [`(random 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._random%29%29 "random in the Racket documentation") returns a random [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) from 0 to 5.

> **NOTE:**
>
> **Example 2 (Rounding a sum of decimals)**  
>
> In mathematics, $0.1 + 0.2 = 0.3$. Racket [rounds](#rem-evaluation-differences) when the numbers are written as decimals, but is exact when they are written as fractions:
>
> Show code
>
> ``` racket
> (+ 0.1 0.2)
> ; 0.30000000000000004
> (+ 1/10 2/10)
> ; 3/10
> ```

> **NOTE:**
>
> **Example 3 (An expression that returns no value)**  
>
> In mathematics, $1/0$ stands for no number. Racket accepts [`(/ 1 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2F%29%29 "/ in the Racket documentation") as an [expression](#def-racket-expression), and stops with an error when it [evaluates](#def-evaluate) it:
>
> Show code
>
> ``` racket
> (/ 1 0)
> ; /: division by zero
> ```

# 2 Functions

> **NOTE:**
>
> **Exercise 3 (Reading a definition)** This Racket code defines a function named `h`:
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
> *Solution 3*.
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
> **Definition 4 (Program function, procedure)**  
>
> A **program function**, also called a **procedure**, **[subroutine](https://en.wiktionary.org/wiki/subroutine)**, **[routine](https://en.wiktionary.org/wiki/routine)**, or **[subprogram](https://en.wiktionary.org/wiki/subprogram)** [\[6\]](#ref-wikipedia_function_programming), [\[7\]](#ref-wiktionary_function), [\[8\]](#ref-wiktionary_procedure), is a named piece of code with parameters. Applying it to [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) runs the code, with each parameter standing for its argument, and the run may return a [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value).

> **NOTE:**
>
> *Remark 5* (Program functions and mathematical functions). A [program function](#def-program-function) is not always a [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) in the mathematical sense:
>
> - it can have [side effects](../chapters/pure-functions.llms.md#def-side-effect) (defined on a later page), such as printing or changing a [variable](../chapters/functional-programming.llms.md#def-variable) outside it;
> - its value can depend on more than its arguments, such as the time of day or a variable outside it;
> - it can run forever, or stop with an error, and return no value.

> **NOTE:**
>
> *Remark 6* (Pure functions and mathematical functions). A [pure function](../chapters/pure-functions.llms.md#def-pure-function) (defined on a later page) has no [side effects](../chapters/pure-functions.llms.md#def-side-effect) and depends only on its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument). So when it returns a [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value) for every argument, it computes a mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of them.

> **NOTE:**
>
> **Example 4 (A program function that prints)**  
>
> The [program function](#def-program-function) `greet` returns a value and also prints a line:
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
> Printing is a [side effect](../chapters/pure-functions.llms.md#def-side-effect) (defined on a later page). A [mathematical function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) only gives a value, so `greet` is not one.

> **NOTE:**
>
> **Example 5 (Two values at the same argument)**  
>
> The [program function](#def-program-function) `next-ticket` changes the [variable](../chapters/functional-programming.llms.md#def-variable) `count` outside it:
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
> No mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) gives two values at the same [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so `next-ticket` does not compute one.

> **NOTE:**
>
> **Definition 5 (Body of a function)**  
>
> The **body** of a [program function](#def-program-function) is the part of its definition that runs when the function is applied [\[1, Sec. 1.1.4\]](#ref-abelson1996structure), [\[9\]](#ref-wiktionary_body).

> **NOTE:**
>
> **Example 6 (The body of `greet`)**  
>
> In [Example 4](#exm-program-function), the [body](#def-function-body) of `greet` is its second and third lines:
>
> - [`(displayln "Welcome!")`](https://docs.racket-lang.org/reference/Writing.html#%28def._%28%28lib._racket%2Fprivate%2Fmisc..rkt%29._displayln%29%29 "displayln in the Racket documentation")
> - [`(string-append "Hi, " name)`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string-append%29%29 "string-append in the Racket documentation")
>
> The first line, [`(define (greet name)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), is not part of the body. It names the function and its input.

> **NOTE:**
>
> **Definition 6 (Parameter)**  
>
> A **parameter** of a [program function](#def-program-function) is a [variable](../chapters/functional-programming.llms.md#def-variable) in its definition that stands for one of its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) in its [body](#def-function-body) [\[1, Sec. 1.1.4\]](#ref-abelson1996structure), [\[10\]](#ref-wiktionary_parameter).

> **NOTE:**
>
> **Example 7 (The parameter of `greet`)**  
>
> In [Example 4](#exm-program-function), `greet` has one [parameter](#def-parameter), `name`. In the [application](#def-racket-expression) `(greet "Ada")`, the [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) is `"Ada"`, and `name` stands for `"Ada"` in the [body](#def-function-body).

> **NOTE:**
>
> *Remark 7* (Names that mark a difference). Some languages use two of these names for different kinds of [program function](#def-program-function). In Ada, a subprogram is either a procedure or a function: a call of a procedure is a statement, while a call of a function is an expression and returns a value [\[11, Sec. 6\]](#ref-ada2022rm). Racket uses “function” and “procedure” as synonyms: its guide calls `(proc-expr arg-expr ...)` “a function call”, “also known as a procedure application” [\[12, Sec. 4.3\]](#ref-racketguide).

> **NOTE:**
>
> **Definition 7 (Defining a function in Racket)**  
>
> The Racket definition
>
> ``` racket
> (define (f x1 ... xn)
>   body)
> ```
>
> defines a function named `f` with [parameters](#def-parameter) `x1`, …, `xn`. To evaluate an application `(f a1 ... an)`, Racket evaluates the arguments `a1`, …, `an`, replaces each parameter in the [body](#def-function-body) by the value of its argument, and evaluates the result. The value of the application is the [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value) of `f` at those arguments.

> **NOTE:**
>
> **Example 8 (Replacing a parameter by its argument)** [Figure 2](#fig-racket-substitution) shows how [Definition 7](#def-racket-define) evaluates `(h 5)`, with `h` from [Exercise 3](#exr-formula-from-code). Its first step replaces each `x` in the [body](#def-function-body) of `h` by the argument 5. Each later step [replaces one application by its value](#rem-evaluation).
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
> Gerald Jay Sussman evaluates applications step by step with the substitution model in [Lecture 1B, from 2:31](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=151s) [\[3\]](#ref-abelson1986sicpvideos).

> **NOTE:**
>
> **Exercise 4 (A call inside a call)**  
>
> A [program](../chapters/functional-programming.llms.md#def-program) defines this [function](#def-program-function):
>
> Show code
>
> ``` racket
> (define (double x) (* 2 x))
> ```
>
> What is the value of `(double (+ 1 (double 3)))`?
>
> 1.  $14$
> 2.  $13$
> 3.  $8$
> 4.  $7$

> **NOTE:**
>
> *Solution 4*. (a). Work from the inside out: `(double 3)` is 6, then [`(+ 1 6)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") is 7, and then `(double 7)` is 14.
>
> Show code
>
> ``` racket
> (double (+ 1 (double 3)))
> ; 14
> ```
>
> - Choice (b) doubles 3 twice and then adds 1.
> - Choice (c) skips the inner call, and finds `(double (+ 1 3))`.
> - Choice (d) stops before the outer call.

> **NOTE:**
>
> *Remark 8* (Methods). In [object-oriented programming](../chapters/functional-programming.llms.md#def-object-oriented-programming), a **method** [\[13\]](#ref-wikipedia_method_programming) is a [program function](#def-program-function) that belongs to a class of objects. In R, calling a generic function such as [`print`](https://docs.racket-lang.org/reference/Writing.html#%28def._%28%28quote._~23~25kernel%29._print%29%29 "print in the Racket documentation") or `summary` on an object runs the method for that object’s class: `summary` of a numeric vector reports its quartiles and mean, while `summary` of a factor counts the elements at each level:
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
> **Exercise 5 (Choosing a case)** A museum sets its ticket price, in dollars, by age:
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
> *Solution 5*. Racket returns the value beside the first true test:
>
> - `(ticket-price 4)` returns 0, since $4 < 5$.
> - `(ticket-price 5)` returns 8: $5 < 5$ is false, but $5 < 18$ is true.
> - `(ticket-price 17)` returns 8, since $17 < 18$.
> - `(ticket-price 70)` returns 12: neither test is true, so the [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") line applies.

> **NOTE:**
>
> **Example 9 (Running the four calls)**  
>
> Racket returns the values that [Solution 5](#sol-ticket-price) finds by hand:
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
> **Exercise 6 (The ticket price by cases)** Continuing from [Exercise 5](#exr-ticket-price), write `ticket-price` as a mathematical [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $p$ defined by cases, for a whole number of years $a \ge 0$.

> **NOTE:**
>
> *Solution 6*. In `ticket-price`, Racket reaches the second test only when the first test is false, so the condition for the second case is $5 \le a < 18$ rather than $a < 18$:
>
> $$p(a) =
> \begin{cases}
> 0 & \text{if } a < 5, \\
> 8 & \text{if } 5 \le a < 18, \\
> 12 & \text{if } a \ge 18.
> \end{cases}$$
>
> The [function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) $p$ gives the values that Racket returns in [Example 9](#exm-ticket-price-run): 0 at age 4, 8 at age 5, 8 at age 17, and 12 at age 70.

> **NOTE:**
>
> **Definition 8 (Boolean)**  
>
> A **Boolean** is a [value](https://morrison-lab.github.io/mcs/chapters/functions.html#def-value) that is either true or false [\[14\]](#ref-wiktionary_boolean). Racket writes the two Booleans as `#t` (true) and `#f` (false). A comparison such as [`(< 4 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3c%29%29 "< in the Racket documentation") or [`(= 3 7)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3d%29%29 "= in the Racket documentation") returns a Boolean, and [`and`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation"), [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation"), and [`not`](https://docs.racket-lang.org/reference/booleans.html#%28def._%28%28quote._~23~25kernel%29._not%29%29 "not in the Racket documentation") combine Booleans: [`(and (< 1 2) (< 3 2))`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation") returns `#f`.

> **NOTE:**
>
> **Definition 9 (`if`)**  
>
> The [expression](#def-racket-expression) [`(if test a b)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") evaluates `test`, and returns the value of `a` if `test` is true and the value of `b` if it is false.

> **NOTE:**
>
> **Example 10 (Absolute value with `if`)** The absolute value $$\mathopen{}\left|x\right|\mathclose{} =
> \begin{cases}
> -x & \text{if } x < 0, \\
> x & \text{otherwise}
> \end{cases}$$ has two cases, so [one `if`](#def-if-cond) is enough:
>
> ``` racket
> (define (absolute x)
>   (if (< x 0)
>       (- x)
>       x))
> ```
>
> Racket already has this function, under the name [`abs`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._abs%29%29 "abs in the Racket documentation").

> **NOTE:**
>
> **Example 11 (Calling `absolute`)** Applied to $-7$ and to $2$, the function of [Example 10](#exm-absolute-value) returns their absolute values:
>
> ``` racket
> (absolute -7)
> ; 7
> (absolute 2)
> ; 2
> ```
>
> [Figure 3](#fig-absolute-value) shows that the two cases meet at 0, so no output is negative.
>
> [![The graph of the absolute value of x for x from -8 to 8. It falls in a straight line to 0 at x = 0, then rises in a straight line.](writing-functions_files/figure-html/absolute-value-plot-1.png)](writing-functions_files/figure-html/absolute-value-plot-1.png "Figure 3: The absolute value of x, with the two inputs above marked.")
>
> Figure 3: The absolute value of $x$, with the two inputs above marked.

> **NOTE:**
>
> **Definition 10 (Branch)**  
>
> A **branch** is one of the pieces of code that a [program](../chapters/functional-programming.llms.md#def-program) chooses between by the result of a test [\[15\]](#ref-wiktionary_branch).

> **NOTE:**
>
> **Example 12 (The branches of `absolute`)** [Figure 4](#fig-absolute-value-branches) draws the [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") in [the `absolute` function](#exm-absolute-value) as a flowchart. For `(absolute -7)`, the test [`(< -7 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._~3c%29%29 "< in the Racket documentation") is true, so the evaluation follows the arrow down and returns [`(- -7)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._-%29%29 "- in the Racket documentation"), which is 7. For `(absolute 2)`, the test is false, so it follows the arrow right and returns 2.
>
> [![A diamond holding the test (\< x 0). An arrow labeled true goes down from it to a box holding (- x), and an arrow labeled false goes right from it to a box holding x.](writing-functions_files/figure-html/absolute-value-branches-plot-1.png)](writing-functions_files/figure-html/absolute-value-branches-plot-1.png "Figure 4: The two branches of (if (< x 0) (- x) x).")
>
> Figure 4: The two [branches](#def-branch) of [`(if (< x 0) (- x) x)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation").
>
> Show code
>
> ``` downlit
> source(file.path("..", "R", "plot_cond_flowchart.R"))
> plot_cond_flowchart(tests = "(< x 0)", results = c("(- x)", "x"))
> ```

> **NOTE:**
>
> **Definition 11 (`cond`)**  
>
> The [expression](#def-racket-expression)
>
> ``` racket
> (cond [test1 a1]
>       [test2 a2]
>       ...
>       [else an])
> ```
>
> evaluates the tests in order and returns the value of the expression beside the first true one, or the value of `an` if none is true. Like a function defined by cases in mathematics, each case of a [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") applies only when every case before it fails.

> **NOTE:**
>
> *Remark 9* (`if` and `cond` are not applications). [`if`](#def-if-cond) and [`cond`](#def-cond) look like [applications](#def-racket-expression), but they are not: an application [evaluates all of its operands](#rem-evaluation), while [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") and [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") evaluate only the tests they need and the one [branch](#def-branch) they return. [`and`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation"), [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation") and [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") are not applications either.

> **NOTE:**
>
> **Exercise 7 (Ordering the cases of a `cond`)** Here, in shuffled order, are the lines of a definition of `(letter-grade score)`, a function that returns `"A"` for a score of at least 90, `"B"` for at least 80, `"C"` for at least 70, and `"F"` otherwise:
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
> *Solution 7*. In a correct order, the [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") line comes first, and the [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation") line comes last, since it closes the [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") and the [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"). The three tests go from the highest bound down:
>
> Show code
>
> ``` racket
> (define (letter-grade score)
>   (cond [(>= score 90) "A"]
>         [(>= score 80) "B"]
>         [(>= score 70) "C"]
>         [else "F"]))
>
> (letter-grade 95)
> ; "A"
> (letter-grade 85)
> ; "B"
> (letter-grade 70)
> ; "C"
> (letter-grade 42)
> ; "F"
> ```

> **NOTE:**
>
> *Remark 10* (The order of the tests matters). In `letter-grade` from [Exercise 7](#exr-letter-grade-parsons), the test for the highest bound has to come first, because [`cond` returns the value beside the first true test](#def-cond). With `[(>= score 70) "C"]` first, a score of 95 would pass that test and get `"C"`.

# Definitions on this page

- [Definition 1 (Racket expression)](#def-racket-expression)
- [Definition 2 (Prefix notation)](#def-prefix-notation)
- [Definition 3 (Evaluate)](#def-evaluate)
- [Definition 4 (Program function, procedure)](#def-program-function)
- [Definition 5 (Body of a function)](#def-function-body)
- [Definition 6 (Parameter)](#def-parameter)
- [Definition 7 (Defining a function in Racket)](#def-racket-define)
- [Definition 8 (Boolean)](#def-booleans)
- [Definition 9 (`if`)](#def-if-cond)
- [Definition 10 (Branch)](#def-branch)
- [Definition 11 (`cond`)](#def-cond)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[4\]

Wiktionary contributors, “Prefix notation — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/prefix_notation>

\[5\]

Wiktionary contributors, “Evaluate — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/evaluate>

\[6\]

Wikipedia contributors, “Function (computer programming) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Function_(computer_programming)>

\[7\]

Wiktionary contributors, “Function — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/function>

\[8\]

Wiktionary contributors, “Procedure — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/procedure>

\[9\]

Wiktionary contributors, “Body — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/body>

\[10\]

Wiktionary contributors, “Parameter — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/parameter>

\[11\]

ISO/IEC JTC 1/SC 22/WG 9 Ada Rapporteur Group, *Ada reference manual: Language and standard libraries (Ada 2022)*. 2023. Available: <http://www.ada-auth.org/standards/22rm/html/RM-6.html>

\[12\]

M. Flatt, R. B. Findler, and PLT, *The Racket guide*. 2026. Available: <https://docs.racket-lang.org/guide/application.html>

\[13\]

Wikipedia contributors, “Method (computer programming) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Method_(computer_programming)>

\[14\]

Wiktionary contributors, “Boolean — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/Boolean>

\[15\]

Wiktionary contributors, “Branch — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/branch>

Back to top
