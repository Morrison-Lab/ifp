# Quotation and symbols

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Code as data that a program can take apart

Published

Last modified: 2027-01-01 09:34:47 (PST)

> **NOTE:**
>
> The notes on [symbols](#def-symbol) and [quotation](#def-quotation) follow section 2.3.1, “Quotation”, of Abelson et al. [\[1\]](#ref-abelson1996structure). The [exercise on a second quote mark](#exr-inner-quote) asks about the same idea as exercise 2.55 there. The section on [expressions as data](#sec-expressions-as-data) stores an expression as a quoted list, as section 2.3.2, “Example: Symbolic Differentiation”, does. The examples, the exercises, and the figure were written for this course.

# 1 Symbols

A name in a [program](../chapters/functional-programming.llms.md#def-program) usually stands for a value. A program can also work with the name itself.

> **NOTE:**
>
> **Definition 1 (Symbol)**  
>
> A **symbol** is a value that is a name in a [program](../chapters/functional-programming.llms.md#def-program), rather than what the name stands for [\[1, Sec. 2.3.1\]](#ref-abelson1996structure). In Racket, a quote mark in front of a name gives the symbol: `'price` is the symbol whose name is `price`. In R, `quote(price)` gives it.

> **NOTE:**
>
> **Example 1 (A name and its symbol)**  
>
> Suppose that the name `price` stands for 5. The [symbol](#def-symbol) `'price` is a different value from 5:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define price 5)
> price
> ; 5
> 'price
> ; 'price
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> price <- 5
> price
> #> [1] 5
> quote(price)
> #> price
> ```

> **NOTE:**
>
> **Example 2 (Testing for a symbol)**  
>
> [`symbol?`](https://docs.racket-lang.org/reference/symbols.html#%28def._%28%28quote._~23~25kernel%29._symbol~3f%29%29 "symbol? in the Racket documentation") in Racket and `is.symbol` in R return true for a [symbol](#def-symbol), and false for a number. Here `price` stands for 5, as in [Example 1](#exm-symbol-price):
>
> ## Racket
>
> Show code
>
> ``` racket
> (symbol? price)
> ; #f
> (symbol? 'price)
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> is.symbol(price)
> #> [1] FALSE
> is.symbol(quote(price))
> #> [1] TRUE
> ```

> **NOTE:**
>
> *Remark 1* (Symbols for names with no definition). A [symbol](#def-symbol) needs no definition. `'cost` is a symbol, although this page never defines `cost`.

# 2 Quoting a list

A quote mark in front of a list keeps everything inside it as data.

> **NOTE:**
>
> **Definition 2 (Quotation)**  
>
> In Racket, the **quotation** of a piece of code `e` is the [expression](../chapters/writing-functions.llms.md#def-racket-expression) `'e`, which is short for [`(quote e)`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation"). Racket does not evaluate `e`. The value of `'e` is `e` itself, as data [\[1, Sec. 2.3.1\]](#ref-abelson1996structure):
>
> - if `e` is a constant, such as a number, a string, `#t`, or `#f`, the value of `'e` is that constant;
> - if `e` is a name, the value of `'e` is its [symbol](#def-symbol);
> - if `e` is `(e1 ... en)`, the value of `'e` is the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) of the values of `'e1`, …, `'en`.
>
> So the value of `'()` is the empty list.

> **NOTE:**
>
> *Remark 2* (Quotation in R). In R, `quote(e)` does the job of the [quotation](#def-quotation) `'e`: it returns the [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) `e` without [evaluating](../chapters/writing-functions.llms.md#def-evaluate) it.

> **NOTE:**
>
> **Example 3 (Two ways to write a list of constants)**  
>
> When every element is a constant, the [quotation](#def-quotation) of a list has the same value that [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") returns. One quote mark covers the lists inside a list as well:
>
> Show code
>
> ``` racket
> (equal? '(1 2 3) (list 1 2 3))
> ; #t
> (equal? '((1 2) (3)) (list (list 1 2) (list 3)))
> ; #t
> ```

> **NOTE:**
>
> **Example 4 (Two ways to write a list that holds a name)**  
>
> When an element is a name, [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") and the [quotation](#def-quotation) of a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) give different values, because [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") [evaluates](../chapters/writing-functions.llms.md#def-evaluate) the name and the quote mark does not. In R, [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation") keeps a name as data in the same way. Here `price` is defined as 5:
>
> ## Racket
>
> Show code
>
> ``` racket
> (list price)
> ; '(5)
> '(price)
> ; '(price)
> (equal? '(price) (list 'price))
> ; #t
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> list(price)
> #> [[1]]
> #> [1] 5
> list(quote(price))
> #> [[1]]
> #> price
> ```

> **NOTE:**
>
> **Exercise 1 (Quoting a sum inside a list)** [`(list 1 (+ 1 1))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") evaluates the sum, and returns the list of 1 and 2.
>
> What is the value of the [quotation](#def-quotation) `'(1 (+ 1 1))`?

> **NOTE:**
>
> *Solution 1*. `'(1 (+ 1 1))` has a list of two elements as its value: the number 1, and the list of the [symbol](#def-symbol) [`+`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation") and two 1s. The [quotation](#def-quotation) does not evaluate the sum:
>
> ## Racket
>
> Show code
>
> ``` racket
> (list 1 (+ 1 1))
> ; '(1 2)
> '(1 (+ 1 1))
> ; '(1 (+ 1 1))
> (length '(1 (+ 1 1)))
> ; 2
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> computed <- list(1, 1 + 1)
> computed[[2]]
> #> [1] 2
> quoted <- list(1, quote(1 + 1))
> quoted[[2]]
> #> 1 + 1
> ```

> **NOTE:**
>
> *Remark 3* (Quoting one argument). One quote mark cannot build a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) whose elements have to be computed, but [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") can. In both languages, [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") [evaluates](../chapters/writing-functions.llms.md#def-evaluate) each of its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument). To keep one argument as data, quote that argument:
>
> ## Racket
>
> Show code
>
> ``` racket
> (list 1 '(+ 1 1))
> ; '(1 (+ 1 1))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> list(1, quote(1 + 1))
> #> [[1]]
> #> [1] 1
> #> 
> #> [[2]]
> #> 1 + 1
> ```

> **NOTE:**
>
> **Exercise 2 (A second quote mark inside a quotation)** Inside a [quotation](#def-quotation), a second quote mark is not evaluated either. There, `'e` is short for the list [`(quote e)`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation"), whose first element is the [symbol](#def-symbol) [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation").
>
> How many elements does the first element of `'('(1 2 5) 3)` have?

> **NOTE:**
>
> *Solution 2*. [`(first '('(1 2 5) 3))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") has 2 elements: the [symbol](#def-symbol) [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation"), and the list `(1 2 5)`. With only the outer quote mark, the first element is the list `(1 2 5)` itself, which has 3 elements:
>
> Show code
>
> ``` racket
> (length (first '('(1 2 5) 3)))
> ; 2
> (length (first '((1 2 5) 3)))
> ; 3
> ```

> **NOTE:**
>
> *Remark 4* (A quotation inside a quotation, in R). In R, as in [Solution 2](#sol-inner-quote), a [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation") inside a [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation") is kept as data. Applying the outer [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation") returns the call `quote(x)`, which has 2 parts of its own. The first is the [symbol](#def-symbol) [`quote`](https://docs.racket-lang.org/reference/quote.html#%28form._%28%28quote._~23~25kernel%29._quote%29%29 "quote in the Racket documentation"), and the second is the symbol `x`:
>
> Show code
>
> ``` downlit
> inner <- quote(quote(x))
> inner
> #> quote(x)
> length(inner)
> #> [1] 2
> inner[[1]]
> #> quote
> inner[[2]]
> #> x
> ```

> **TIP:**
>
> To write a list of lists as data, put one quote mark in front of the outermost parenthesis, and none inside, as in `'((1 2 3) (4 5))`.

# 3 Expressions as data

The value of a quoted application is a list, so the functions that work on lists work on it too.

> **NOTE:**
>
> **Example 5 (Taking an expression apart)**  
>
> The value of the [quotation](#def-quotation) `'(+ 1 (* 2 3))` is a list, so [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") take it apart. In R, `[[ ]]` gives one part of a quoted [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression), and `as.list` gives the list of its parts, with the operation first:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define sum '(+ 1 (* 2 3)))
> (length sum)
> ; 3
> (first sum)
> ; '+
> (rest sum)
> ; '(1 (* 2 3))
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> total <- quote(1 + 2 * 3)
> total[[3]]
> #> 2 * 3
> as.list(total)
> #> [[1]]
> #> `+`
> #> 
> #> [[2]]
> #> [1] 1
> #> 
> #> [[3]]
> #> 2 * 3
> ```

> **NOTE:**
>
> **Example 6 (A quoted expression as a tree)** [Figure 1](#fig-expression-data) draws the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) from [Example 5](#exm-expression-data) as a [tree](https://morrison-lab.github.io/dsc/chapters/trees.html#def-tree).
>
> [![A tree with a node labeled list at the root. Its children are the symbol +, the number 1, and a second node labeled list, whose children are the symbol \* and the numbers 2 and 3.](quotation_files/figure-html/expression-data-plot-1.png)](quotation_files/figure-html/expression-data-plot-1.png "Figure 1: The list '(+ 1 (* 2 3)), with the elements of each list below it.")
>
> Figure 1: The list `'(+ 1 (* 2 3))`, with the elements of each list below it.
>
> In the [parse tree](../chapters/writing-functions.llms.md#exm-racket-parse-tree) of the same [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression), each operation labels a node. In the list, the operation is the first element.

> **NOTE:**
>
> **Exercise 3 (Counting the operations in an expression)** Suppose that `e` is the value of the [quotation](#def-quotation) of a number, of a name, or of an application of an operation to two such [expressions](../chapters/writing-functions.llms.md#def-racket-expression), as in `'(+ 1 (* 2 x))`. [`(list? e)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list~3f%29%29 "list? in the Racket documentation") is true only in the last case. [`(second e)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._second%29%29 "second in the Racket documentation") and [`(third e)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._third%29%29 "third in the Racket documentation") return the second and third elements of a list.
>
> Count every use of an operation, so that `(operations '(+ 1 (+ 2 x)))` returns 2.
>
> Define a recursive function `(operations e)` that returns the number of operations in `e`.

> **NOTE:**
>
> *Solution 3*. A number or a name has no operations. An application has one, and those of its two operands:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (operations e)
>   (if (list? e)
>       (+ 1
>          (operations (second e))
>          (operations (third e)))
>       0))
> (operations 'x)
> ; 0
> (operations '(+ 1 (* 2 x)))
> ; 2
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> operations <- function(e) {
>   if (is.call(e)) {
>     1 + operations(e[[2]]) + operations(e[[3]])
>   } else {
>     0
>   }
> }
> operations(quote(x))
> #> [1] 0
> operations(quote(1 + 2 * x))
> #> [1] 2
> ```

> **NOTE:**
>
> *Remark 5* (Parentheses and minus signs in R). In R, `is.call(e)` is true when `e` is an application. R also counts grouping parentheses, as in `(1 + 2) * 3`, and a minus sign, as in `-1`, as applications to one operand. The R version of `operations` in [Solution 3](#sol-count-operations) reads two operands from every application, so it stops with an error on an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) that has either one.

# Definitions on this page

- [Definition 1 (Symbol)](#def-symbol)
- [Definition 2 (Quotation)](#def-quotation)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

Back to top
