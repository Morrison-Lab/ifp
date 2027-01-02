# Named and default parameters

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Calls that leave arguments out, or say which is which

Published

Last modified: 2027-01-01 22:32:05 (PST)

> **NOTE:**
>
> Chapter 2, “Functions in R”, of Mailund [\[1\]](#ref-mailund2023functional) covers this topic for R. The [Racket Guide](https://docs.racket-lang.org/guide/lambda.html) covers it for Racket. The examples, the exercises, and the figure were written for this course.

A function can let its caller name an argument, or leave it out and get a default value. In Racket, the definition of the function says which arguments can be left out, and which have names. In R, `name = value` in a definition gives a default value, and `name = value` in a call names an argument.

# 1 Leaving an argument out

Many calls of a function use the same value for one of its arguments.

> **NOTE:**
>
> **Definition 1 (Default argument)**  
>
> A **default argument** is a value that a [parameter](../chapters/writing-functions.llms.md#def-parameter) of a function takes when a call leaves out the argument for it [\[2\]](#ref-wikipedia_default_argument).
>
> - In Racket, [`(define (f x [y e]) body)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") gives `y` the value of `e` as its default argument.
> - In R, `f <- function(x, y = e) body` gives `y` a default argument too.

> **NOTE:**
>
> **Example 1 (A tip with a usual rate)**  
>
> `tip` takes a restaurant bill and a rate, and returns the tip. Its [default argument](#def-default-argument) for the rate is 0.2, so a call can give the bill alone:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (tip bill [rate 0.2])
>   (* rate bill))
> (tip 50)
> ; 10.0
> (tip 50 0.15)
> ; 7.5
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> tip <- function(bill, rate = 0.2) {
>   rate * bill
> }
> tip(50)
> #> [1] 10
> tip(50, 0.15)
> #> [1] 7.5
> ```

> **NOTE:**
>
> **Example 2 (Tips at the usual rate and at another rate)** [Figure 1](#fig-tip) shows what the `tip` of [Example 1](#exm-tip) returns for bills from 0 to 100 dollars, with and without a rate in the call.
>
> [![Two straight lines through the origin, tip in dollars against bill in dollars. The dashed line for (tip bill) reaches 20 at a bill of 100. The solid line for (tip bill 0.15) reaches 15.](named-default-parameters_files/figure-html/tip-plot-1.png)](named-default-parameters_files/figure-html/tip-plot-1.png "Figure 1: The tip that the function tip returns for each bill. The dashed line leaves out the rate, so tip uses its default, 0.2. The solid line gives the rate 0.15.")
>
> Figure 1: The tip that the function `tip` returns for each bill. The dashed line leaves out the rate, so `tip` uses its default, 0.2. The solid line gives the rate 0.15.

> **NOTE:**
>
> **Exercise 1 (A default that depends on another argument)** A [default argument](#def-default-argument) can use the [parameters](../chapters/writing-functions.llms.md#def-parameter) written before it. For a rectangle of width 3 and height 5, `(box-area 3 5)` is to return the area, 15. For a square, the width is enough, so `(box-area 3)` is to return 9.
>
> Define `box-area` in Racket with one [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), and without [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") or [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation").

> **NOTE:**
>
> *Solution 1*. In [Exercise 1](#exr-box-area), the area needs a width and a height. The width is a [default argument](#def-default-argument) for the height:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (box-area width [height width])
>   (* width height))
> (box-area 3 5)
> ; 15
> (box-area 3)
> ; 9
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> box_area <- function(width, height = width) {
>   width * height
> }
> box_area(3, 5)
> #> [1] 15
> box_area(3)
> #> [1] 9
> ```

# 2 Naming an argument

When a function has several arguments, names make a call easier to read.

> **NOTE:**
>
> **Definition 2 (Named parameter)**  
>
> A **named parameter** is a [parameter](../chapters/writing-functions.llms.md#def-parameter) whose argument a call can mark with a name, so that the place of the argument in the call does not matter [\[3\]](#ref-wikipedia_named_parameter), [\[4\]](#ref-wiktionary_named_parameter).

> **NOTE:**
>
> *Remark 1* (Named parameters in Racket and in R). The two languages mark a [named parameter](#def-named-parameter) differently:
>
> - In Racket, the name is a keyword, which starts with `#:`. The keyword goes before the [parameter](../chapters/writing-functions.llms.md#def-parameter) in the definition, and before its [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) in a call.
> - In R, the name is the parameter’s own name. A call of a function like the ones on this page can name any of its parameters: `y = 5` gives the argument 5 to the parameter `y`.

> **NOTE:**
>
> **Example 3 (Naming the distance and the time)**  
>
> If `speed` told its two arguments apart by their order, a reader of `(speed 10 2)` could not tell which number is the distance. With [named parameters](#def-named-parameter), the call says so, and the two arguments can come in either order:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (speed #:distance distance #:time time)
>   (/ distance time))
> (speed #:distance 10 #:time 2)
> ; 5
> (speed #:time 2 #:distance 10)
> ; 5
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> speed <- function(distance, time) {
>   distance / time
> }
> speed(distance = 10, time = 2)
> #> [1] 5
> speed(time = 2, distance = 10)
> #> [1] 5
> ```

> **NOTE:**
>
> *Remark 2* (A keyword and its parameter). In the Racket definition of `speed` in [Example 3](#exm-speed), `#:time time` holds two names. The keyword `#:time` is what a call writes, and `time` is the [parameter](../chapters/writing-functions.llms.md#def-parameter) that the [body](../chapters/writing-functions.llms.md#def-function-body) uses.

> **NOTE:**
>
> **Example 4 (Leaving out the names)**  
>
> This call of the `speed` in [Example 3](#exm-speed) leaves out the names:
>
> ## Racket
>
> Show code
>
> ``` racket
> (speed 10 2)
> ; speed: arity mismatch;
> ;  the expected number of arguments does not match the given number
> ;   expected: 0 plus arguments with keywords #:distance and #:time
> ;   given: 2
> ;   arguments...:
> ;    10
> ;    2
> ```
>
> Neither keyword [parameter](../chapters/writing-functions.llms.md#def-parameter) has a default, so a call must write both keywords.
>
> ## R
>
> Show code
>
> ``` downlit
> speed(10, 2)
> #> [1] 5
> ```
>
> R matches the two [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) to the [parameters](../chapters/writing-functions.llms.md#def-parameter) by their order.

> **NOTE:**
>
> **Exercise 2 (One argument with a name and one without)** An R call can name some arguments and not others. For a function like the one below, R first gives each named argument to its [parameter](../chapters/writing-functions.llms.md#def-parameter). Then it gives the other arguments, in order, to the parameters that are left. This function has two parameters:
>
> Show code
>
> ``` downlit
> take_away <- function(start, amount) {
>   start - amount
> }
> ```
>
> What does `take_away(amount = 10, 3)` return?

> **NOTE:**
>
> *Solution 2*. The call in [Exercise 2](#exr-named-calls) names one argument, which makes `amount` 10. The 3 goes to the [parameter](../chapters/writing-functions.llms.md#def-parameter) that is left, `start`, although it is second in the call. So the call returns $3 - 10 = -7$:
>
> Show code
>
> ``` downlit
> take_away <- function(start, amount) {
>   start - amount
> }
> take_away(amount = 10, 3)
> #> [1] -7
> take_away(10, 3)
> #> [1] 7
> ```
>
> With no names, as in the second call, `start` is the first argument.

> **NOTE:**
>
> **Exercise 3 (Named parameters with defaults)** A keyword can also come before a [parameter](../chapters/writing-functions.llms.md#def-parameter) that has a [default argument](#def-default-argument), as in [`(define (f x #:name [y e]) body)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"). A shop sells most items one at a time, and with no discount. For three items at 8 dollars each and 4 dollars off the total, `(total 8 #:count 3 #:discount 4)` is to return 20. The call `(total 8)` is to return 8, and `(total 8 #:discount 1)` is to return 7.
>
> Define `total` in Racket so that all three calls return these values.

> **NOTE:**
>
> *Solution 3*. In [Exercise 3](#exr-label-price), most sales have a count of 1 and a discount of 0, so 1 and 0 are the [default arguments](#def-default-argument):
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (total price #:count [count 1] #:discount [discount 0])
>   (- (* count price) discount))
> (total 8)
> ; 8
> (total 8 #:discount 1)
> ; 7
> (total 8 #:count 3 #:discount 4)
> ; 20
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> total <- function(price, count = 1, discount = 0) {
>   count * price - discount
> }
> total(8)
> #> [1] 8
> total(8, discount = 1)
> #> [1] 7
> total(8, count = 3, discount = 4)
> #> [1] 20
> ```

> **NOTE:**
>
> *Remark 3* (Keywords in the definition of `total`). The [named parameters](#def-named-parameter) of `total` in [Solution 3](#sol-label-price) let a call give the discount and leave out the count. If the Racket definition had no keywords, as in [`(define (total price [count 1] [discount 0]) ...)`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation"), then a call that gives the discount would have to give the count too, as in `(total 8 1 1)`.

# Definitions on this page

- [Definition 1 (Default argument)](#def-default-argument)
- [Definition 2 (Named parameter)](#def-named-parameter)

# References

\[1\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[2\]

Wikipedia contributors, “Default argument — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Default_argument>

\[3\]

Wikipedia contributors, “Named parameter — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Named_parameter>

\[4\]

Wiktionary contributors, “Named parameter — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/named_parameter>

Back to top
