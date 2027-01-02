# Introduction

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Functional programming in Racket and R

Published

Last modified: 2027-01-02 02:19:42 (PST)

> **NOTE:**
>
> Kameron Decker Harris’s Fall 2026 syllabus opens the course with an introduction to [functional programming](../chapters/pure-functions.llms.md#def-functional-programming). These notes, their examples, and their exercises are new. Chapters 2 to 8 of these notes follow sections of the book chapters 1 to 3 of Abelson et al. [\[1\]](#ref-abelson1996structure), which teaches functional programming in Scheme, the language Racket grew from. Chapter 9 of these notes follows the sections of Mailund [\[2\]](#ref-mailund2023functional), which teaches functional programming in R, that have no counterpart in Abelson et al. [\[1\]](#ref-abelson1996structure). The notes teach each idea in Racket first, and add R beside it. The history in “Where the ideas came from” draws on Church [\[3\]](#ref-church1936unsolvable) and McCarthy [\[4\]](#ref-mccarthy1960recursive). The section [Criticizing the von Neumann style](#sec-von-neumann-style) draws on Backus [\[5\]](#ref-backus1978liberated).

# 1 Previewing functional programming

> **NOTE:**
>
> **Definition 1 (Program)**  
>
> A **program** is a text, written in a [programming language](https://en.wikipedia.org/wiki/Programming_language), that a computer can run [\[6\]](#ref-wiktionary_program).

> **NOTE:**
>
> **Example 1 (A program and a recipe)**  
>
> This [program](#def-program), written in Racket, prints the product of 3 and 4. Its first line, `#lang racket`, tells Racket which language the file is written in.
>
> Show code
>
> ``` racket
> #lang racket
> (* 3 4)
> ; 12
> ```
>
> A bread recipe in English lists instructions too, but no computer can run it, so it is not a program.

> **NOTE:**
>
> *Remark 1* (Reading a line of Racket).
>
> Racket puts an operation before its inputs, inside parentheses, so [`(* 3 4)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") in [Example 1](#exm-program) means 3 times 4. Racket ignores the rest of a line after a `;`, and these notes use that in two ways:
>
> - a line that starts with `;` shows what Racket printed;
> - a number after code, such as `; (1)`, points to the note with that number under the code.
>
> The later [programs](#def-program) leave out the line `#lang racket`. Add it as the first line when you put one of them in a file.

[Functional programming](../chapters/pure-functions.llms.md#def-functional-programming) is a [programming paradigm](#def-programming-paradigm), one of several styles in which to write a [program](#def-program).

> **NOTE:**
>
> *Remark 2* (The ideas behind functional programming). [Functional programming](../chapters/pure-functions.llms.md#def-functional-programming) rests on four ideas. The first two are about [programs](#def-program) and functions:
>
> - A [program](#def-program) is an [expression](../chapters/writing-functions.llms.md#def-racket-expression) to evaluate. Running a program computes the value of an [expression](../chapters/writing-functions.llms.md#def-racket-expression), the way a calculation computes the value of a formula, rather than carrying out a list of commands one after another.
> - Functions are values. A function can be passed to another function, returned from one, or stored in a list, like a number can; a function that takes or returns a function is [higher-order](../chapters/higher-order-functions.llms.md#def-higher-order).

> **NOTE:**
>
> *Remark 3* (The third idea: values do not change). The third idea behind [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) is that values do not change. A program makes new values instead of changing old ones, as [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") and [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in [Example: `map`](../chapters/mapping.llms.md#exm-map-filter) and [Example: `filter`](../chapters/mapping.llms.md#exm-filter) return new [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) and leave their input alone. A function that also does no input or output returns the same value for the same arguments and has no side effects, so it is [pure](../chapters/pure-functions.llms.md#def-pure-function).

> **NOTE:**
>
> *Remark 4* (The fourth idea: programs are mathematics). The fourth idea behind [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) is that [programs](#def-program) are mathematics. A [pure function](../chapters/pure-functions.llms.md#def-pure-function) that returns a value for every [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) computes a [mathematical function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function), so [the reasoning of algebra and proof applies to programs](../chapters/pure-functions.llms.md#rem-replace-by-value) built from them.

> **NOTE:**
>
> *Remark 5* (Where the ideas came from). The ideas of [Remark 2](#rem-fp-ideas), [Remark 3](#rem-fp-ideas-values), and [Remark 4](#rem-fp-ideas-mathematics) are older than electronic computers. [Alonzo Church](https://en.wikipedia.org/wiki/Alonzo_Church)’s [lambda calculus](../chapters/anonymous-functions.llms.md#def-lambda-calculus) (defined on a later page) is a model of computation built from functions alone. In 1936 he proposed that a function can be calculated exactly when the lambda calculus can define it, a claim now called the [Church-Turing thesis](https://en.wikipedia.org/wiki/Church%E2%80%93Turing_thesis), and used it to show that some problems cannot be solved by calculation [\[3\]](#ref-church1936unsolvable). [John McCarthy](https://en.wikipedia.org/wiki/John_McCarthy_(computer_scientist))’s language [Lisp](https://en.wikipedia.org/wiki/Lisp_(programming_language)) [\[4\]](#ref-mccarthy1960recursive), the ancestor of [Scheme and Racket](#rem-scheme-racket), defined programs as recursive functions of symbolic expressions, the nested lists in which Racket code is still written.

> **NOTE:**
>
> The Functional Craft of Programming defines functional programming and contrasts it with step-by-step, machine-inspired programming, with examples in Racket, in [Functional Programming: Essentials, from 0:49](https://www.youtube.com/watch?v=D1MiMtoC7y0&t=49s) [\[7\]](#ref-functionalcraft2025racket).

# 2 Comparing functional programming with other paradigms

This section compares four [paradigms](#def-programming-paradigm), with one main [program](#def-program) for each. Each main program adds the numbers 3, 1, and 4. Compare what the programs are made of. The numbered notes under each one say what its code does, and later pages teach the Racket in the first one. Three of the programs also have a Python version and an R version, for readers who know those languages. Comments in Python and R start with `#`, and comments in Racket start with `;`.

> **NOTE:**
>
> **Definition 2 (Programming paradigm)**  
>
> A **programming paradigm** is a style of writing [programs](#def-program), described by what its programs are built from and what running one of them does [\[8\]](#ref-wikipedia_programming_paradigm).

> **NOTE:**
>
> **Example 2 (Adding a list by evaluating an expression)** In this [functional](../chapters/pure-functions.llms.md#def-functional-programming) [program](#def-program), the function `add-all` adds the first number of a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) to the total of the rest. No [variable](#def-variable) changes. The call works out the sum $3 + (1 + (4 + 0))$.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (add-all numbers) ; (1)
>   (if (empty? numbers) ; (2)
>       0 ; (3)
>       (+ (first numbers) ; (4)
>          (add-all (rest numbers)))))
> (add-all (list 3 1 4)) ; (5)
> ; 8
> ```
>
> 1.  This line starts the [definition of a function](../chapters/writing-functions.llms.md#def-racket-define) named `add-all`, with one input, `numbers`.
> 2.  [`empty?`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._empty~3f%29%29 "empty? in the Racket documentation") tests whether the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) has no items. The `?` marks a name that answers true or false [\[9, Sec. 6.6\]](#ref-racketstyle).
> 3.  If the test is true, [`if`](../chapters/writing-functions.llms.md#def-if-cond) returns 0.
> 4.  If the test is false, [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation") returns this sum: the first item, plus the total of the list of the others.
> 5.  [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") makes the list, and this line calls `add-all` on it.
>
> ## Python
>
> Show code
>
> ``` python
> def add_all(numbers):  # (1)
>     if numbers == []:  # (2)
>         return 0  # (3)
>     return numbers[0] + add_all(numbers[1:])  # (4)
>
> print(add_all([3, 1, 4]))  # (5)
> #> 8
> ```
>
> 1.  `def` starts the code of a function named `add_all`, with one input, `numbers`.
> 2.  `[]` is the empty [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), and `==` tests whether two values are equal.
> 3.  If the test is true, the function returns 0.
> 4.  If the test is false, the function returns this sum. `numbers[0]` is the first item, and `numbers[1:]` is the list of the others.
> 5.  `[3, 1, 4]` is the list, and [`print()`](https://docs.python.org/3.14/builtins/functions.html#print "print in the Python documentation") shows the total.
>
> ## R
>
> Show code
>
> ``` downlit
> add_all <- function(numbers) { # (1)
>   if (length(numbers) == 0) { # (2)
>     0 # (3)
>   } else {
>     numbers[1] + add_all(numbers[-1]) # (4)
>   }
> }
> add_all(c(3, 1, 4)) # (5)
> #> [1] 8
> ```
>
> 1.  `function` makes a function with one input, `numbers`, and `<-` names it `add_all`.
> 2.  R keeps the numbers in a *vector*. A vector is R’s basic kind of sequence. This line tests whether the vector is empty.
> 3.  If the test is true, the function returns 0.
> 4.  If the test is false, the function returns this sum. `numbers[1]` is the first number, and `numbers[-1]` is the vector of the others.
> 5.  [`c()`](https://rdrr.io/r/base/c.html) makes the vector, and this line calls `add_all` on it.
>
> [Figure 1](#fig-functional-total) shows the value of each part of that sum.
>
> [![Parse tree of the expression (+ 3 (+ 1 (+ 4 0))). The root is a plus sign with value 8, and its children are 3 and a plus sign with value 5. The children of that plus sign are 1 and a plus sign with value 4, whose children are 4 and 0.](functional-programming_files/figure-html/functional-total-plot-1.png)](functional-programming_files/figure-html/functional-total-plot-1.png "Figure 1: The Racket expression (+ 3 (+ 1 (+ 4 0))), with the value of each sum. ")
>
> Figure 1: The [Racket expression](../chapters/writing-functions.llms.md#def-racket-expression) [`(+ 3 (+ 1 (+ 4 0)))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"), with the value of each sum.

The program for the next paradigm is made of commands, which are called [statements](#def-program-statement).

> **NOTE:**
>
> **Definition 3 (Statement)**  
>
> A **statement** of a [program](#def-program) is a command that is carried out for what it does, not for a value that it returns [\[10\]](#ref-wiktionary_statement).

> **NOTE:**
>
> **Example 3 (A statement and an expression)**  
>
> In the language Python, the line `import math` is a [statement](#def-program-statement): it is carried out to load Python’s [`math`](https://docs.python.org/3.14/library/math.html#module-math "math in the Python documentation") library. The code `2 + 3` is an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression): it is there for its value, 5.

> **NOTE:**
>
> *Remark 6* (Two meanings of “statement”). In mathematics, a [statement](https://morrison-lab.github.io/mcs/chapters/propositional-logic.html#def-proposition) is a sentence that is true or false. A [statement of a program](#def-program-statement) is a command, which is neither.

> **NOTE:**
>
> **Definition 4 (Variable)**  
>
> A **variable** of a [program](#def-program) is a name for a value, or for a place whose value the program can replace [\[1, Sec. 3.1.3\]](#ref-abelson1996structure), [\[11\]](#ref-wiktionary_variable).

> **NOTE:**
>
> **Example 4 (A variable whose value changes)**  
>
> This [program](#def-program) defines one [variable](#def-variable), `price`, which stands first for 5 and then for 6:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define price 5)
> (+ price 2)
> ; 7
> (set! price 6)
> (+ price 2)
> ; 8
> ```
>
> ## Python
>
> Show code
>
> ``` python
> price = 5
> print(price + 2)
> price = 6
> print(price + 2)
> #> 7
> #> 8
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> price <- 5
> price + 2
> #> [1] 7
> price <- 6
> price + 2
> #> [1] 8
> ```
>
> The code that adds 2 to `price` appears twice, and its value is different the second time.

> **NOTE:**
>
> **Definition 5 (Assignment statement)**  
>
> An **assignment statement** is a [statement](#def-program-statement) that gives a [variable](#def-variable) a value, in place of any value the variable had [\[12\]](#ref-wikipedia_assignment_computer_science).

> **NOTE:**
>
> **Example 5 (An expression inside a statement)**  
>
> In the language Python, the line `total = total + 3` is an [assignment statement](#def-assignment-statement). Its right side, `total + 3`, is an [expression](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression): it stands for a value, and changes nothing. The whole line is a [statement](#def-program-statement): it changes `total` to that value. The `=` does not claim that its two sides are equal. If `total` is 5, the line changes it to 8.

> **NOTE:**
>
> **Definition 6 (Imperative programming)**  
>
> **Imperative programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is a sequence of [statements](#def-program-statement) [\[13\]](#ref-wiktionary_imperative_programming). Running the program carries out the statements in order, and each statement can change the values of [variables](#def-variable).

> **NOTE:**
>
> **Example 6 (Adding a list by changing a variable)** This [imperative](#def-imperative-programming) [program](#def-program) adds the numbers in a [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list). It starts `total` at 0, and changes `total` once for each number. [Figure 2](#fig-imperative-total) shows the values that `total` takes.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define total 0) ; (1)
> (for ([number (list 3 1 4)]) ; (2)
>   (set! total (+ total number))) ; (3)
> total ; (4)
> ; 8
> ```
>
> 1.  [`define`](https://docs.racket-lang.org/reference/define.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._define%29%29 "define in the Racket documentation") makes a new [variable](#def-variable), `total`, whose value is 0.
> 2.  [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation") runs the rest of its code once for each item of the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), and calls the item `number`.
> 3.  [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") replaces the value of `total` with the sum of `total` and `number`. The `!` marks a name that changes something [\[9, Sec. 6.6\]](#ref-racketstyle).
> 4.  This line shows the value of `total`.
>
> ## Python
>
> Show code
>
> ``` python
> total = 0  # (1)
> for number in [3, 1, 4]:  # (2)
>     total = total + number  # (3)
> print(total)  # (4)
> #> 8
> ```
>
> 1.  `=` makes a new [variable](#def-variable), `total`, whose value is 0.
> 2.  `for` runs the indented line once for each item of the [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), and calls the item `number`.
> 3.  This line replaces the value of `total` with the sum of `total` and `number`.
> 4.  This line shows the value of `total`.
>
> ## R
>
> Show code
>
> ``` downlit
> total <- 0 # (1)
> for (number in c(3, 1, 4)) { # (2)
>   total <- total + number # (3)
> }
> total # (4)
> #> [1] 8
> ```
>
> 1.  `<-` makes a new [variable](#def-variable), `total`, whose value is 0.
> 2.  [`c()`](https://rdrr.io/r/base/c.html) puts the numbers in a *vector*. A vector is R’s basic kind of sequence. `for` runs the code in braces once for each number, and calls it `number`.
> 3.  This line replaces the value of `total` with the sum of `total` and `number`.
> 4.  This line shows the value of `total`.
>
> [![Bar chart of total after each step of the imperative program: total is 0 at the start, 3 after adding 3, 4 after adding 1, and 8 after adding 4.](functional-programming_files/figure-html/imperative-total-plot-1.png)](functional-programming_files/figure-html/imperative-total-plot-1.png "Figure 2: The value of total at the start and after each number is added.")
>
> Figure 2: The value of `total` at the start and after each number is added.

> **NOTE:**
>
> *Remark 7* (A Racket statement is also an expression). Racket’s guide calls a line such as [`(set! total 3)`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") an [expression](../chapters/writing-functions.llms.md#def-racket-expression), one whose result holds no information [\[14, Sec. 4.9\]](#ref-racketguide_assignment). These notes also call it a [statement](#def-program-statement), because a [program](#def-program) runs it for what it does.

> **NOTE:**
>
> *Remark 8* (Imperative programs have functions too). Many [imperative](#def-imperative-programming) [programs](#def-program) are split into [functions](../chapters/writing-functions.llms.md#def-program-function), whose code is made of [statements](#def-program-statement) [\[15\]](#ref-wikipedia_procedural_programming). Having functions does not make a program [functional](../chapters/pure-functions.llms.md#def-functional-programming). What matters is how the functions work: in a functional program they find values without [assignment](#def-assignment-statement), while an imperative program uses assignment often [\[1, Sec. 3.1.3\]](#ref-abelson1996structure).

> **NOTE:**
>
> **Example 7 (A function that changes a variable outside it)**  
>
> This [imperative](#def-imperative-programming) [program](#def-program) puts its [assignment statement](#def-assignment-statement) in a [function](../chapters/writing-functions.llms.md#def-program-function), `add!`:
>
> Show code
>
> ``` racket
> (define total 0)
> (define (add! number)
>   (set! total (+ total number)))
> (add! 3)
> (add! 1)
> (add! 4)
> total
> ; 8
> ```
>
> Each call changes `total`, a [variable](#def-variable) outside the function. That change is a [side effect](../chapters/pure-functions.llms.md#def-side-effect), and the `!` in the name warns about it.

> **NOTE:**
>
> **Example 8 (Changing a variable inside a function)**  
>
> This `add-all` has the same name and call as the Racket [function](../chapters/writing-functions.llms.md#def-program-function) in [Example 2](#exm-functional-total), but its code is [imperative](#def-imperative-programming):
>
> Show code
>
> ``` racket
> (define (add-all numbers)
>   (define total 0)
>   (for ([number numbers])
>     (set! total (+ total number)))
>   total)
> (add-all (list 3 1 4))
> ; 8
> ```
>
> Here `total` exists only inside the function, so the call has no [side effect](../chapters/pure-functions.llms.md#def-side-effect). The two versions of `add-all` in Racket return the same value for the same [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list), and both are [pure](../chapters/pure-functions.llms.md#def-pure-function).

> **NOTE:**
>
> **Definition 7 (Object-oriented programming)**  
>
> **Object-oriented programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is built from objects [\[16\]](#ref-wiktionary_object_oriented_programming). Each object holds some data and has methods, which are functions that use the data [\[17\]](#ref-wikipedia_object_oriented_programming). Running the program creates objects and calls their methods.

> **NOTE:**
>
> **Example 9 (Adding a list with an object)**  
>
> In this [object-oriented](#def-object-oriented-programming) [program](#def-program), `tally` is an object.
>
> One method of `tally` changes the total that it holds, and the other returns that total.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define tally% ; (1)
>   (class object% ; (2)
>     (super-new) ; (3)
>     (define total 0) ; (4)
>     (define/public (add number) ; (5)
>       (set! total (+ total number)))
>     (define/public (get-total) total))) ; (5)
> (define tally (new tally%)) ; (6)
> (for ([number (list 3 1 4)])
>   (send tally add number)) ; (7)
> (send tally get-total) ; (7)
> ; 8
> ```
>
> 1.  A `%` at the end of a name marks a class, which describes the data and methods that its objects have [\[18\]](#ref-racketguide_classes).
> 2.  [`class`](https://docs.racket-lang.org/reference/createclass.html#%28form._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._class%29%29 "class in the Racket documentation") makes a class that starts from [`object%`](https://docs.racket-lang.org/reference/createclass.html#%28def._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._object~25%29%29 "object% in the Racket documentation"), the class that every other one builds on.
> 3.  [`super-new`](https://docs.racket-lang.org/reference/objcreation.html#%28form._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._super-new%29%29 "super-new in the Racket documentation") sets up the part of each object that comes from [`object%`](https://docs.racket-lang.org/reference/createclass.html#%28def._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._object~25%29%29 "object% in the Racket documentation").
> 4.  Each object gets its own `total`.
> 5.  [`define/public`](https://docs.racket-lang.org/reference/createclass.html#%28form._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._define%2Fpublic%29%29 "define/public in the Racket documentation") defines a method.
> 6.  [`new`](https://docs.racket-lang.org/reference/objcreation.html#%28form._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._new%29%29 "new in the Racket documentation") makes an object of the class.
> 7.  [`send`](https://docs.racket-lang.org/reference/ivaraccess.html#%28form._%28%28lib._racket%2Fprivate%2Fclass-internal..rkt%29._send%29%29 "send in the Racket documentation") calls a method of an object: here, `add` with the input `number`, and `get-total` with none.
>
> ## Python
>
> Show code
>
> ``` python
> class Tally:  # (1)
>     def __init__(self):  # (2)
>         self.total = 0
>
>     def add(self, number):  # (3)
>         self.total = self.total + number
>
>     def get_total(self):  # (3)
>         return self.total
>
> tally = Tally()  # (4)
> for number in [3, 1, 4]:
>     tally.add(number)  # (5)
> print(tally.get_total())  # (5)
> #> 8
> ```
>
> 1.  `class` makes a class, which describes the data and methods that its objects have.
> 2.  Python runs `__init__` on each new object. Inside it, `self` is that object, which gets its own `total`.
> 3.  A `def` inside a class defines a method. Its first input, `self`, is the object that the method is called on. Python fills it in, so a call of `add` gives only `number`.
> 4.  Calling the class makes an object.
> 5.  The dot calls a method of an object: here, `add` with the input `number`, and `get_total` with none.
>
> ## R
>
> Show code
>
> ``` downlit
> tally_class <- setRefClass( # (1)
>   "Tally",
>   fields = list(total = "numeric"), # (2)
>   methods = list( # (3)
>     add = function(number) {
>       total <<- total + number # (4)
>     },
>     get_total = function() {
>       total
>     }
>   )
> )
> tally <- tally_class$new(total = 0) # (5)
> for (number in c(3, 1, 4)) {
>   tally$add(number) # (6)
> }
> tally$get_total() # (6)
> #> [1] 8
> ```
>
> 1.  `setRefClass()` makes a class, which describes the data and methods that its objects have.
> 2.  Each object gets its own `total`, which is a number.
> 3.  `methods` holds the methods, each written as a [function](../chapters/writing-functions.llms.md#def-program-function).
> 4.  `<<-` changes the `total` of the object. A `<-` here would make a new [variable](#def-variable) inside the method instead.
> 5.  `new` makes an object of the class, whose `total` starts at 0.
> 6.  `$` calls a method of an object: here, `add` with the input `number`, and `get_total` with none.

> **NOTE:**
>
> *Remark 9* (Paradigms can overlap). The Racket [program](#def-program) in [Example 9](#exm-object-total) is [object-oriented](#def-object-oriented-programming), and also [imperative](#def-imperative-programming), because [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") changes the [variable](#def-variable) `total`. Only the methods of `tally` can reach that variable, while any later line of the Racket program in [Example 6](#exm-imperative-total) can change its `total`.

> **NOTE:**
>
> **Definition 8 (Logic programming)**  
>
> **Logic programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is a set of facts and rules, written as sentences of logic [\[19\]](#ref-wiktionary_logic_programming). Running the program answers a question by deducing the answer from the facts and rules [\[20\]](#ref-wikipedia_logic_programming).

> **NOTE:**
>
> **Example 10 (Adding a list by asking a question)**  
>
> This [logic](#def-logic-programming) [program](#def-program) uses Racket’s library [Racklog](https://docs.racket-lang.org/racklog/) to state a fact and a rule:
>
> - The total of the empty list is 0.
> - If the total of the list `xs` is `r`, then the total of `x` followed by `xs` is `x + r`.
>
> Show code
>
> ``` racket
> (require racklog) ; (1)
> (define %total ; (2)
>   (%rel (x xs r t) ; (3)
>     [((list) 0)] ; (4)
>     [((cons x xs) t) ; (5)
>      (%total xs r) ; (6)
>      (%is t (+ x r))])) ; (6)
> (%which (t) ; (7)
>   (%total (list 3 1 4) t)) ; (7)
> ; '((t . 8))
> ```
>
> 1.  [`require`](https://docs.racket-lang.org/reference/require.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._require%29%29 "require in the Racket documentation") loads the library, which supplies `%rel`, `%is`, and `%which` [\[21, Secs. 2, 12\]](#ref-racklog).
> 2.  A `%` at the start marks a name from Racklog, and this [program](#def-program) follows that habit for `%total`.
> 3.  `%rel` holds the fact and the rule, each in its own square brackets. The names `x`, `xs`, `r`, and `t` stand for values that are not known yet.
> 4.  The fact: the total of the empty [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) is 0. Each pair of square brackets starts with a list and its total, inside parentheses.
> 5.  The rule: the total of [`(cons x xs)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation"), which is `x` followed by `xs`, is `t` if the next two lines are true.
> 6.  The total of `xs` is `r`, and `t` is `x + r`.
> 7.  The question: which `t` is the total of the numbers 3, 1, and 4?
>
> The answer pairs the name `t` with its value, 8. The mark `'` is a [quotation](../chapters/quotation.llms.md#def-quotation): what follows is data, not code to run. If no value worked, the answer would be `#f`, Racket’s “false”.

| [Paradigm](#def-programming-paradigm) | A [program](#def-program) consists of | To find the total, the program |
|:---|:---|:---|
| [Functional](../chapters/pure-functions.llms.md#def-functional-programming) | functions, and an [expression](../chapters/writing-functions.llms.md#def-racket-expression) | evaluates the expression |
| [Imperative](#def-imperative-programming) | [statements](#def-program-statement) | changes a [variable](#def-variable) |
| [Object-oriented](#def-object-oriented-programming) | classes, and [statements](#def-program-statement) | changes an object’s data |
| [Logic](#def-logic-programming) | facts, rules, and a question | deduces the answer |

Table 1: How four paradigms add the numbers in a list.

> **NOTE:**
>
> *Remark 10* (A language is not a paradigm). Most programming languages support more than one [paradigm](#def-programming-paradigm) [\[8\]](#ref-wikipedia_programming_paradigm). The four [programs](#def-program) that [Table 1](#tbl-paradigms) describes are all written in Racket, and three of them have versions in Python and in R. The fourth has only a Racket version, because neither Python nor R has [logic programming](#def-logic-programming) built in.

> **NOTE:**
>
> **Example 11 (Three paradigms in R)**  
>
> R supports several [paradigms](#def-programming-paradigm):
>
> - `add_all` in the R version of [Example 2](#exm-functional-total) is [functional](../chapters/pure-functions.llms.md#def-functional-programming), and so is `lapply(list(4, 9), sqrt)`, which passes the function `sqrt` to another function;
> - the loop in the R version of [Example 6](#exm-imperative-total) is [imperative](#def-imperative-programming);
> - the class in the R version of [Example 9](#exm-object-total) is [object-oriented](#def-object-oriented-programming), and so is the call of `summary` in [Remark: Methods](../chapters/writing-functions.llms.md#rem-method), which runs a method that depends on the class of its input.

> **NOTE:**
>
> *Remark 11* (One program can mix paradigms). Each of the four main [programs](#def-program) in this section was written to show one [paradigm](#def-programming-paradigm). A program can also use several at once, as [Remark 9](#rem-paradigm-overlap) says of the [object-oriented](#def-object-oriented-programming) one. The remark [Most programs mix the two styles](../chapters/conclusions.llms.md#rem-fp-mixed) describes a common way to mix them.

> **NOTE:**
>
> **Example 12 (A program in two styles)**  
>
> This [program](#def-program) adds the squares of 3, 1, and 4:
>
> Show code
>
> ``` racket
> (define (square x)
>   (* x x))
> (define total 0)
> (for ([number (list 3 1 4)])
>   (set! total (+ total (square number))))
> total
> ; 26
> ```
>
> `square` is in the [functional](../chapters/pure-functions.llms.md#def-functional-programming) style: it is a [pure function](../chapters/pure-functions.llms.md#def-pure-function), and its code is one [expression](../chapters/writing-functions.llms.md#def-racket-expression) that changes no [variable](#def-variable). The rest is [imperative](#def-imperative-programming): its loop changes `total`.

> **NOTE:**
>
> *Remark 12* (Teaching languages by paradigm). Krishnamurthi [\[22\]](#ref-krishnamurthi2008teaching) argues that courses should stop teaching languages by [paradigm](#def-programming-paradigm), because the designers of modern languages do not respect the categories. The comparison in [Table 1](#tbl-paradigms) is of four small [programs](#def-program), each written to show one style. It does not sort languages.

What [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) does well and what it does less well are compared in the section [Why functional programming?](../chapters/conclusions.llms.md#sec-why-functional-programming), once the notes have taught the ideas that the comparison uses.

# 3 Criticizing the von Neumann style

The [program](#def-program) in [Example 6](#exm-imperative-total) changes a [variable](#def-variable) once for each number. Such changes are typical of one style of [imperative programming](#def-imperative-programming). Backus [\[5\]](#ref-backus1978liberated) criticized that style.

> **NOTE:**
>
> **Definition 9 (Control statement)**  
>
> A **control statement** is a [statement](#def-program-statement) that decides which statement runs next [\[23\]](#ref-wikipedia_control_flow).

> **NOTE:**
>
> **Example 13 (One command that repeats another)**  
>
> The [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation") in the Racket [program](#def-program) in [Example 6](#exm-imperative-total) is a [control statement](#def-control-statement). It decides that the [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") line runs next as long as a number is left, and that the last line runs after the last number.

The style is named after the design of most computers. The processor of such a computer reaches the memory through a connection that carries one small piece of data, of a fixed size, at a time [\[5, Sec. 3\]](#ref-backus1978liberated). Such a piece is called a *word*.

> **NOTE:**
>
> **Definition 10 (Von Neumann style)**  
>
> The **von Neumann style** is the kind of [imperative programming](#def-imperative-programming) that follows the design of the [von Neumann computer](https://en.wikipedia.org/wiki/Von_Neumann_architecture). In this style [\[5, Secs. 3, 4\]](#ref-backus1978liberated):
>
> - a [variable](#def-variable) stands for a place in the memory;
> - an [assignment statement](#def-assignment-statement) replaces what is in that place;
> - [control statements](#def-control-statement) decide what runs next.

> **NOTE:**
>
> **Example 14 (Two ways to add a list)**  
>
> The Racket [program](#def-program) in [Example 6](#exm-imperative-total) is in the [von Neumann style](#def-von-neumann-style):
>
> - its [variable](#def-variable) `total` is a place in the memory;
> - its [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") line is an [assignment statement](#def-assignment-statement), which puts one new number in that place;
> - its [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation") is a [control statement](#def-control-statement), which repeats the [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") line for each number.
>
> The program in [Example 2](#exm-functional-total) is not in that style, since it never replaces the value of a name.

> **NOTE:**
>
> *Remark 13* (Backus’s case against the von Neumann style). [John Backus](https://en.wikipedia.org/wiki/John_Backus), who led the team that designed [Fortran](https://en.wikipedia.org/wiki/Fortran), argued for [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) in his 1977 [Turing Award](https://en.wikipedia.org/wiki/Turing_Award) lecture, whose title asks whether programming can be liberated from the [von Neumann style](#def-von-neumann-style) [\[5\]](#ref-backus1978liberated).

> **NOTE:**
>
> *Remark 14* (Expressions and statements, in Backus’s criticism). John Backus said that most programming languages follow the design of the computer they run on [\[5\]](#ref-backus1978liberated), the [von Neumann architecture](https://en.wikipedia.org/wiki/Von_Neumann_architecture). A [program](#def-program) in such a language changes the memory one word at a time, and splits into a world of [expressions](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-expression) and a world of [statements](#def-program-statement). The [assignment statement](#def-assignment-statement) makes that split: its right side is in the world of expressions, and the whole line is in the world of statements, as in [Example 5](#exm-assignment-statement). That design, he argued, makes programs hard to combine and gives them few mathematical properties to reason with.

Backus [\[5, Sec. 7\]](#ref-backus1978liberated) judged a language partly by its ways to build large [programs](#def-program) from small ones.

> **NOTE:**
>
> **Definition 11 (Combining form)**  
>
> A **combining form** is an operation that builds a new [program](#def-program), or a new part of a program, from existing ones [\[5, Sec. 7\]](#ref-backus1978liberated).

> **NOTE:**
>
> **Example 15 (Combining statements)**  
>
> The [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation") in the Racket [program](#def-program) in [Example 6](#exm-imperative-total) is a [combining form](#def-combining-form). It builds a command that adds all of the numbers from a command that adds one number. Backus names `for`, `while`, and `if` as combining forms for [statements](#def-program-statement) in languages of the [von Neumann style](#def-von-neumann-style) [\[5, Sec. 7\]](#ref-backus1978liberated).

> **NOTE:**
>
> **Example 16 (Composing two functions)**  
>
> [Composition](https://morrison-lab.github.io/mcs/chapters/functions.html#def-composition) is a [combining form](#def-combining-form) too: it builds a new function from two others. Racket’s [`compose`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._compose%29%29 "compose in the Racket documentation") builds the function that applies its second function and then its first. Here it combines [`sqrt`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._sqrt%29%29 "sqrt in the Racket documentation"), the square root, with [`add1`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._add1%29%29 "add1 in the Racket documentation"), which adds 1, and applies the new function to 8:
>
> Show code
>
> ``` racket
> ((compose sqrt add1) 8)
> ; 3
> ```

> **NOTE:**
>
> *Remark 15* (Backus’s combining forms). Backus’s alternative to the [von Neumann style](#def-von-neumann-style) was a style built on what he called [combining forms](#def-combining-form). Most of the combining forms that he chose build a [function](../chapters/writing-functions.llms.md#def-program-function) from other ones, so they are [higher-order functions](../chapters/higher-order-functions.llms.md#def-higher-order), which a later page defines. The style has an algebra for transforming [programs](#def-program) “in much the same way one transforms equations in high school algebra” [\[5\]](#ref-backus1978liberated).

# 4 Navigating the chapters

Chapters 2 to 8 of these notes follow, in order, sections of the book chapters 1 to 3 of [*Structure and Interpretation of Computer Programs*](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html) [\[1\]](#ref-abelson1996structure), free online. Each chapter of these notes is one or two sections of that book, and each page is one of its subsections or part of one. A page’s **Source** note names the subsection. The [Racket labs](https://morrison-lab.github.io/csci201/chapters/labs.html) take these ideas in a similar order: expressions, functions and recursion on numbers first, then lists, sets and trees. Chapter 9 of these notes holds the sections of Mailund [\[2\]](#ref-mailund2023functional), which teaches [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) in R, that have no counterpart in the Scheme book. A page marked “Planned page” has no notes yet.

1.  Introduction (this page)
2.  The elements of programming (section 1.1): [writing functions](../chapters/writing-functions.llms.md), [writing pure functions](../chapters/pure-functions.llms.md), [nested functions](../chapters/nested-functions.llms.md)
3.  Procedures and the processes they generate (section 1.2): [the structure of a recursive function](../chapters/recursive-functions.llms.md), [tail recursion](../chapters/tail-recursion.llms.md), [tree recursion](../chapters/tree-recursion.llms.md), [runtime of recursion](../chapters/recursion-runtime.llms.md)
4.  Higher-order functions (section 1.3): [functions as values](../chapters/higher-order-functions.llms.md), [functions without names](../chapters/anonymous-functions.llms.md), [environments and functions](../chapters/environments.llms.md), [closures](../chapters/closures.llms.md), [currying](../chapters/currying.llms.md), [binding parameters](../chapters/parameter-binding.llms.md), [function composition](../chapters/function-composition.llms.md)

&nbsp;

5.  Lists and sequences (section 2.2): [lists](../chapters/lists.llms.md), [mapping](../chapters/mapping.llms.md), [lists of lists](../chapters/hierarchical-data.llms.md), [filtering](../chapters/filtering.llms.md), [reducing](../chapters/reducing.llms.md), [all three together](../chapters/filter-map-reduce.llms.md)
6.  Symbolic data (section 2.3): [quotation and symbols](../chapters/quotation.llms.md), [sets as lists and trees](../chapters/representing-sets.llms.md)
7.  Local state and the environment model (sections 3.1 and 3.2): [local state](../chapters/local-state.llms.md), [environment chains](../chapters/environment-chains.llms.md), [lexical and dynamic scope](../chapters/lexical-dynamic-scope.llms.md)
8.  Streams and delayed evaluation (section 3.5): [lazy evaluation](../chapters/lazy-evaluation.llms.md), [thunks and trampolines](../chapters/thunks-trampolines.llms.md)

&nbsp;

9.  More from functional programming in R: [named and default parameters](../chapters/named-default-parameters.llms.md), [any number of arguments](../chapters/rest-parameters.llms.md), [vectorized functions](../chapters/vectorized-functions.llms.md), [infix operators](../chapters/infix-operators.llms.md), [replacement functions](../chapters/replacement-functions.llms.md), [recursion as loops](../chapters/recursion-as-loops.llms.md), [scope, lazy evaluation and defaults](../chapters/scope-lazy-defaults.llms.md), [reaching outside the innermost scope](../chapters/outer-scope.llms.md), [continuation-passing style](../chapters/continuation-passing-style.llms.md), [the apply family](../chapters/apply-family.llms.md), [purrr](../chapters/purrr.llms.md), [pipelines](../chapters/pipelines.llms.md)
10. [Conclusions](../chapters/conclusions.llms.md)

# 5 Racket

> **NOTE:**
>
> *Remark 16* (Running Racket). This course writes its programs in [Racket](https://racket-lang.org/), a programming language that grew out of Scheme, a dialect of Lisp. Racket comes with DrRacket, the program you use to write and run Racket code, and Lab 1 walks through using it. Each Racket file in this course starts with the line `#lang racket`. The [Racket Guide](https://docs.racket-lang.org/guide/) is the reference for anything these notes do not cover.

> **NOTE:**
>
> Matthew Flatt introduces Racket’s notation and DrRacket in [Racket notation and DrRacket](https://www.youtube.com/watch?v=nDnmfUr4vNQ) (8 min) [\[24\]](#ref-flatt2014htdplight).

# 6 Scheme and Racket

> **NOTE:**
>
> *Remark 17* (Scheme and Racket). Racket grew out of Scheme. Stanford’s [CS 107, *Programming Paradigms*](https://see.stanford.edu/Course/CS107) taught Scheme in its Spring 2008 offering [\[25\]](#ref-cain2008cs107videos), and most of the Scheme code in its lectures runs in Racket with few changes:
>
> - Scheme’s [`car`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._car%29%29 "car in the Racket documentation") and [`cdr`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cdr%29%29 "cdr in the Racket documentation") return the first element of a list and the list of the other elements. Racket accepts them too, but this course uses their clearer names [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation").
> - A Scheme file needs no first line. A Racket file starts with `#lang racket`.

> **NOTE:**
>
> *Remark 18* (Scheme brackets and tools). Besides the differences in the [Scheme and Racket](#rem-scheme-racket) remark, these matter when following the CS 107 lectures in Racket:
>
> - Racket writes the cases of a [`cond`](../chapters/writing-functions.llms.md#def-cond) in square brackets, `[test a]`, where Scheme uses parentheses. Racket accepts both.
> - CS 107 typed its code into an interpreter called Kawa. This course uses DrRacket.

> **NOTE:**
>
> Stanford’s [CS 107 lectures](https://see.stanford.edu/Course/CS107) from Spring 2008 are free to watch. Jerry Cain introduces Scheme, its lists and its first recursive functions in [CS 107 Lecture 19](https://www.youtube.com/watch?v=_cV8NWQCxnE) [\[25\]](#ref-cain2008cs107videos).

What builds on this page in CSCI 201: arrows lead from this page's topics, in bold, to later topics. A dashed arrow is an inferred link: the later topic uses the earlier one, but no syllabus or catalog description links them. Each box's color names the notes site that teaches it: blue for Math for Computer Science, green for Introduction to Functional Programming, and orange for Discrete Structures for Computing. See the [full topic map](https://morrison-lab.github.io/csci201/chapters/topic-map.html).

``` mermaid
%% generated by tools/course_connections.py from data/course-connections.yml; do not edit
flowchart TB
  t_recursion["recursion"]
  t_fp["functional programming in Racket"]
  t_trees["trees"]
  t_fp -.-> t_recursion
  t_fp -.-> t_trees
  style t_recursion fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_fp fill:#E2F2DA,stroke:#2E7D32,stroke-width:4px,font-weight:bold
  style t_trees fill:#FCE6CF,stroke:#E65100,stroke-width:2px
  click t_recursion "https://morrison-lab.github.io/mcs/chapters/recursion.html" "Open the notes" _blank
  click t_trees "https://morrison-lab.github.io/dsc/chapters/trees.html" "Open the notes" _blank
```

> **NOTE:**
>
> - **Before this:** [CSCI 145](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=145)
> - **After this:** [CSCI 410](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=410)
>
> Each link opens the course's catalog entry. The topic-by-topic links are on [Where CSCI 201 Fits](https://morrison-lab.github.io/csci201/chapters/course-connections.html).

# Definitions on this page

- [Definition 1 (Program)](#def-program)
- [Definition 2 (Programming paradigm)](#def-programming-paradigm)
- [Definition 3 (Statement)](#def-program-statement)
- [Definition 4 (Variable)](#def-variable)
- [Definition 5 (Assignment statement)](#def-assignment-statement)
- [Definition 6 (Imperative programming)](#def-imperative-programming)
- [Definition 7 (Object-oriented programming)](#def-object-oriented-programming)
- [Definition 8 (Logic programming)](#def-logic-programming)
- [Definition 9 (Control statement)](#def-control-statement)
- [Definition 10 (Von Neumann style)](#def-von-neumann-style)
- [Definition 11 (Combining form)](#def-combining-form)

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

A. Church, “An unsolvable problem of elementary number theory,” *American Journal of Mathematics*, vol. 58, no. 2, pp. 345–363, 1936, doi: [10.2307/2371045](https://doi.org/10.2307/2371045).

\[4\]

J. McCarthy, “Recursive functions of symbolic expressions and their computation by machine, part I,” *Communications of the ACM*, vol. 3, no. 4, pp. 184–195, 1960, doi: [10.1145/367177.367199](https://doi.org/10.1145/367177.367199).

\[5\]

J. Backus, “Can programming be liberated from the von Neumann style? A functional style and its algebra of programs,” *Communications of the ACM*, vol. 21, no. 8, pp. 613–641, 1978, doi: [10.1145/359576.359579](https://doi.org/10.1145/359576.359579).

\[6\]

Wiktionary contributors, “Program — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/program>

\[7\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

\[8\]

Wikipedia contributors, “Programming paradigm — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Programming_paradigm>

\[9\]

M. Felleisen, M. Flatt, R. Findler, and J. McCarthy, *How to program Racket: A style guide*. 2026. Available: <https://docs.racket-lang.org/style/Textual_Matters.html>

\[10\]

Wiktionary contributors, “Statement — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/statement>

\[11\]

Wiktionary contributors, “Variable — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/variable>

\[12\]

Wikipedia contributors, “Assignment (computer science) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Assignment_(computer_science)>

\[13\]

Wiktionary contributors, “Imperative programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/imperative_programming>

\[14\]

M. Flatt, R. B. Findler, and PLT, *The Racket guide*. 2026. Available: <https://docs.racket-lang.org/guide/set_.html>

\[15\]

Wikipedia contributors, “Procedural programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Procedural_programming>

\[16\]

Wiktionary contributors, “Object-oriented programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/object-oriented_programming>

\[17\]

Wikipedia contributors, “Object-oriented programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Object-oriented_programming>

\[18\]

M. Flatt, R. B. Findler, and PLT, *The Racket guide*. 2026. Available: <https://docs.racket-lang.org/guide/classes.html>

\[19\]

Wiktionary contributors, “Logic programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/logic_programming>

\[20\]

Wikipedia contributors, “Logic programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logic_programming>

\[21\]

D. Sitaram, *Racklog: Prolog-style logic programming*. 2026. Available: <https://docs.racket-lang.org/racklog/>

\[22\]

S. Krishnamurthi, “Teaching programming languages in a post-Linnaean age,” *ACM SIGPLAN Notices*, vol. 43, no. 11, pp. 81–83, 2008, doi: [10.1145/1480828.1480846](https://doi.org/10.1145/1480828.1480846).

\[23\]

Wikipedia contributors, “Control flow — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Control_flow>

\[24\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[25\]

J. Cain, “Programming paradigms (Stanford CS107), lectures 19–23.” Stanford Engineering Everywhere, 2008. Available: <https://see.stanford.edu/Course/CS107>

Back to top
