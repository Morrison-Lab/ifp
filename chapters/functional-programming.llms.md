# Introduction

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Functional programming in Racket and R

Published

Last modified: 2026-12-31 01:38:02 (PST)

> **NOTE:**
>
> Kameron Decker Harris’s Fall 2026 syllabus opens the course with an introduction to [functional programming](../chapters/pure-functions.llms.md#def-functional-programming). These notes, their examples, and their exercises are new. Chapters 2 to 8 of these notes follow sections of the book chapters 1 to 3 of Abelson et al. [\[1\]](#ref-abelson1996structure), which teaches functional programming in Scheme, the language Racket grew from. Chapter 9 of these notes follows the sections of Mailund [\[2\]](#ref-mailund2023functional), which teaches functional programming in R, that have no counterpart in Abelson et al. [\[1\]](#ref-abelson1996structure). The notes teach each idea in Racket first, and add R beside it. The history in “Where the ideas came from” draws on Church [\[3\]](#ref-church1936unsolvable) and McCarthy [\[4\]](#ref-mccarthy1960recursive). The two remarks on Backus draw on Backus [\[5\]](#ref-backus1978liberated).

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

[Functional programming](../chapters/pure-functions.llms.md#def-functional-programming) is a [programming paradigm](#def-programming-paradigm), one of several styles in which to write a [program](#def-program).

> **NOTE:**
>
> *Remark 1* (The ideas behind functional programming). [Functional programming](../chapters/pure-functions.llms.md#def-functional-programming) rests on four ideas. The first two are about [programs](#def-program) and functions:
>
> - A [program](#def-program) is an [expression](../chapters/writing-functions.llms.md#def-racket-expression) to evaluate. Running a program computes the value of an [expression](../chapters/writing-functions.llms.md#def-racket-expression), the way a calculation computes the value of a formula, rather than carrying out a list of commands one after another.
> - Functions are values. A function can be passed to another function, returned from one, or stored in a list, like a number can; a function that takes or returns a function is [higher-order](../chapters/higher-order-functions.llms.md#def-higher-order).

> **NOTE:**
>
> *Remark 2* (Values and reasoning in functional programming). The other two ideas behind [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) are about values and reasoning:
>
> - Values do not change. A program makes new values instead of changing old ones, as [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") and [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation") in [Example: `map`](../chapters/mapping.llms.md#exm-map-filter) and [Example: `filter`](../chapters/mapping.llms.md#exm-filter) return new [lists](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) and leave their input alone. A function that also does no input or output returns the same value for the same arguments and has no side effects, so it is [pure](../chapters/pure-functions.llms.md#def-pure-function).
> - Programs are mathematics. A pure function is a [mathematical function](https://morrison-lab.github.io/mcs/chapters/functions.html#def-function) of its arguments, so [the reasoning of algebra and proof applies to programs](../chapters/pure-functions.llms.md#rem-replace-by-value).

> **NOTE:**
>
> *Remark 3* (Where the ideas came from). The ideas of [Remark 1](#rem-fp-ideas) and [Remark 2](#rem-fp-ideas-values) are older than electronic computers. [Alonzo Church](https://en.wikipedia.org/wiki/Alonzo_Church)’s [lambda calculus](../chapters/anonymous-functions.llms.md#def-lambda-calculus) (defined on a later page) is a model of computation built from functions alone. In 1936 he proposed that a function can be calculated exactly when the lambda calculus can define it, a claim now called the [Church-Turing thesis](https://en.wikipedia.org/wiki/Church%E2%80%93Turing_thesis), and used it to show that some problems cannot be solved by calculation [\[3\]](#ref-church1936unsolvable). [John McCarthy](https://en.wikipedia.org/wiki/John_McCarthy_(computer_scientist))’s language [Lisp](https://en.wikipedia.org/wiki/Lisp_(programming_language)) [\[4\]](#ref-mccarthy1960recursive), the ancestor of [Scheme and Racket](#rem-scheme-racket), defined programs as recursive functions of symbolic expressions, the nested lists in which Racket code is still written.

> **NOTE:**
>
> *Remark 4* (Backus’s case against the von Neumann style). [John Backus](https://en.wikipedia.org/wiki/John_Backus), who led the team that designed [Fortran](https://en.wikipedia.org/wiki/Fortran), argued for [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) in his 1977 [Turing Award](https://en.wikipedia.org/wiki/Turing_Award) lecture, whose title asks whether programming can be liberated from the von Neumann style [\[5\]](#ref-backus1978liberated). Most languages, he said, follow the design of the computer they run on, the [von Neumann architecture](https://en.wikipedia.org/wiki/Von_Neumann_architecture): a program changes the memory one word at a time, and splits into a world of expressions and a world of statements. That design, he argued, makes programs hard to combine and gives them few mathematical properties to reason with.

> **NOTE:**
>
> *Remark 5* (Backus’s combining forms). Backus’s alternative to [the von Neumann style](#rem-backus-critique) was a style built on what he called combining forms, [higher-order functions](../chapters/higher-order-functions.llms.md#def-higher-order) that build new programs from existing ones, with an algebra for transforming programs “in much the same way one transforms equations in high school algebra” [\[5\]](#ref-backus1978liberated).

> **NOTE:**
>
> The Functional Craft of Programming defines functional programming and contrasts it with step-by-step, machine-inspired programming, with examples in Racket, in [Functional Programming: Essentials, from 0:49](https://www.youtube.com/watch?v=D1MiMtoC7y0&t=49s) [\[7\]](#ref-functionalcraft2025racket).

# 2 Comparing functional programming with other paradigms

Each of the next four [programs](#def-program) adds the numbers 3, 1, and 4. Compare what the programs are made of. The details of their code can wait, since later pages teach the Racket in the first one.

> **NOTE:**
>
> **Definition 2 (Programming paradigm)**  
>
> A **programming paradigm** is a style of writing [programs](#def-program), described by what its programs are built from and what running one of them does [\[8\]](#ref-wikipedia_programming_paradigm).

> **NOTE:**
>
> **Example 2 (Adding a list by evaluating an expression)** In this [functional](../chapters/pure-functions.llms.md#def-functional-programming) [program](#def-program), `add-all` adds the first number of a list to the total of the rest. No variable changes. [Figure 1](#fig-functional-total) shows the sum that the call works out.
>
> Show code
>
> ``` racket
> (define (add-all numbers)
>   (if (empty? numbers)
>       0
>       (+ (first numbers)
>          (add-all (rest numbers)))))
> (add-all (list 3 1 4))
> ; 8
> ```
>
> [![Parse tree of the expression (+ 3 (+ 1 (+ 4 0))). The root is a plus sign with value 8, and its children are 3 and a plus sign with value 5. The children of that plus sign are 1 and a plus sign with value 4, whose children are 4 and 0.](functional-programming_files/figure-html/functional-total-plot-1.png)](functional-programming_files/figure-html/functional-total-plot-1.png "Figure 1: The expression (+ 3 (+ 1 (+ 4 0))), with the value of each sum. ")
>
> Figure 1: The [expression](../chapters/writing-functions.llms.md#def-racket-expression) [`(+ 3 (+ 1 (+ 4 0)))`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2B%29%29 "+ in the Racket documentation"), with the value of each sum.

[Backus argued against](#rem-backus-critique) the von Neumann style, in which programs change the memory one word at a time. Such programs are [imperative](#def-imperative-programming).

> **NOTE:**
>
> **Definition 3 (Imperative programming)**  
>
> **Imperative programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is a sequence of statements, which are commands such as “add 3 to the total” [\[9\]](#ref-wiktionary_imperative_programming). Running the program carries out the statements in order, and each statement can change the values of variables.

> **NOTE:**
>
> **Example 3 (Adding a list by changing a variable)** This [imperative](#def-imperative-programming) [program](#def-program) adds the numbers in [`(list 3 1 4)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation"). It starts `total` at 0, and [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") changes `total` once for each number. [Figure 2](#fig-imperative-total) shows the values that `total` takes.
>
> Show code
>
> ``` racket
> (define total 0)
> (for ([number (list 3 1 4)])
>   (set! total (+ total number)))
> total
> ; 8
> ```
>
> [![Bar chart of total after each step of the imperative program: total is 0 at the start, 3 after adding 3, 4 after adding 1, and 8 after adding 4.](functional-programming_files/figure-html/imperative-total-plot-1.png)](functional-programming_files/figure-html/imperative-total-plot-1.png "Figure 2: The value of total at the start and after each number is added.")
>
> Figure 2: The value of `total` at the start and after each number is added.

> **NOTE:**
>
> **Definition 4 (Object-oriented programming)**  
>
> **Object-oriented programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is built from objects [\[10\]](#ref-wiktionary_object_oriented_programming). Each object holds some data and has methods, which are functions that use the data [\[11\]](#ref-wikipedia_object_oriented_programming). Running the program creates objects and calls their methods.

> **NOTE:**
>
> **Example 4 (Adding a list with an object)**  
>
> In this [object-oriented](#def-object-oriented-programming) [program](#def-program), the object `tally` belongs to the class `tally%`. Its methods `add` and `get-total` change and return the total that it holds.
>
> Show code
>
> ``` racket
> (define tally%
>   (class object%
>     (super-new)
>     (define total 0)
>     (define/public (add number)
>       (set! total (+ total number)))
>     (define/public (get-total) total)))
> (define tally (new tally%))
> (for ([number (list 3 1 4)])
>   (send tally add number))
> (send tally get-total)
> ; 8
> ```

> **NOTE:**
>
> *Remark 6* (Paradigms can overlap). The [program](#def-program) in [Example 4](#exm-object-total) is [object-oriented](#def-object-oriented-programming), and also [imperative](#def-imperative-programming), because [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") changes the variable `total`. Only the methods of `tally` can reach that variable, while any later line of the program in [Example 3](#exm-imperative-total) can change its `total`.

> **NOTE:**
>
> **Definition 5 (Logic programming)**  
>
> **Logic programming** is a [programming paradigm](#def-programming-paradigm) in which a [program](#def-program) is a set of facts and rules, written as sentences of logic [\[12\]](#ref-wiktionary_logic_programming). Running the program answers a question by deducing the answer from the facts and rules [\[13\]](#ref-wikipedia_logic_programming).

> **NOTE:**
>
> **Example 5 (Adding a list by asking a question)**  
>
> This [logic](#def-logic-programming) [program](#def-program) uses Racket’s library [Racklog](https://docs.racket-lang.org/racklog/) to state a fact and a rule:
>
> - The total of the empty list is 0.
> - If the total of the list `xs` is `r`, then the total of `x` followed by `xs` is `x + r`.
>
> Show code
>
> ``` racket
> (require racklog)
> (define %total
>   (%rel (x xs r t)
>     [((list) 0)]
>     [((cons x xs) t)
>      (%total xs r)
>      (%is t (+ x r))]))
> (%which (t)
>   (%total (list 3 1 4) t))
> ; '((t . 8))
> ```
>
> The last line asks which `t` is the total of [`(list 3 1 4)`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation"), and the answer says that `t` is 8.

| [Paradigm](#def-programming-paradigm) | A [program](#def-program) consists of | To find the total, the program |
|:---|:---|:---|
| [Functional](../chapters/pure-functions.llms.md#def-functional-programming) | functions, and an [expression](../chapters/writing-functions.llms.md#def-racket-expression) | evaluates the expression |
| [Imperative](#def-imperative-programming) | statements | changes a variable |
| [Object-oriented](#def-object-oriented-programming) | classes, and commands | changes an object’s data |
| [Logic](#def-logic-programming) | facts, rules, and a question | deduces the answer |

Table 1: How four paradigms add the numbers in a list.

> **NOTE:**
>
> *Remark 7* (A language is not a paradigm). Most programming languages support more than one [paradigm](#def-programming-paradigm) [\[8\]](#ref-wikipedia_programming_paradigm). The four [programs](#def-program) that [Table 1](#tbl-paradigms) describes are all written in Racket. R also supports several:
>
> - a `for` loop that changes a variable is [imperative](#def-imperative-programming);
> - [calling a method through a generic function](../chapters/writing-functions.llms.md#rem-method) is [object-oriented](#def-object-oriented-programming);
> - passing a function to [`lapply()`](https://rdrr.io/r/base/lapply.html) is [functional](../chapters/pure-functions.llms.md#def-functional-programming).

> **NOTE:**
>
> *Remark 8* (Teaching languages by paradigm). Krishnamurthi [\[14\]](#ref-krishnamurthi2008teaching) argues that courses should stop teaching languages by [paradigm](#def-programming-paradigm), because the designers of modern languages do not respect the categories. The comparison in [Table 1](#tbl-paradigms) sorts [programs](#def-program), not languages.

What [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) does well and what it does less well are compared in the section [Why functional programming?](../chapters/conclusions.llms.md#sec-why-functional-programming), once the notes have taught the ideas that the comparison uses.

# 3 Navigating the chapters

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

# 4 Racket

> **NOTE:**
>
> *Remark 9* (Running Racket). This course writes its programs in [Racket](https://racket-lang.org/), a programming language that grew out of Scheme, a dialect of Lisp. Racket comes with DrRacket, the program you use to write and run Racket code, and Lab 1 walks through using it. Each Racket file in this course starts with the line `#lang racket`. The [Racket Guide](https://docs.racket-lang.org/guide/) is the reference for anything these notes do not cover.

> **NOTE:**
>
> Matthew Flatt introduces Racket’s notation and DrRacket in [Racket notation and DrRacket](https://www.youtube.com/watch?v=nDnmfUr4vNQ) (8 min) [\[15\]](#ref-flatt2014htdplight).

# 5 Scheme and Racket

> **NOTE:**
>
> *Remark 10* (Scheme and Racket). Racket grew out of Scheme. Stanford’s [CS 107, *Programming Paradigms*](https://see.stanford.edu/Course/CS107) taught Scheme in its Spring 2008 offering [\[16\]](#ref-cain2008cs107videos), and most of the Scheme code in its lectures runs in Racket with few changes:
>
> - Scheme’s [`car`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._car%29%29 "car in the Racket documentation") and [`cdr`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cdr%29%29 "cdr in the Racket documentation") return the first element of a list and the list of the other elements. Racket accepts them too, but this course uses their clearer names [`first`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._first%29%29 "first in the Racket documentation") and [`rest`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation").
> - A Scheme file needs no first line. A Racket file starts with `#lang racket`.

> **NOTE:**
>
> *Remark 11* (Scheme brackets and tools). Besides the differences in the [Scheme and Racket](#rem-scheme-racket) remark, these matter when following the CS 107 lectures in Racket:
>
> - Racket writes the cases of a [`cond`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._cond%29%29 "cond in the Racket documentation") in square brackets, `[test a]`, where Scheme uses parentheses. Racket accepts both.
> - CS 107 typed its code into an interpreter called Kawa. This course uses DrRacket.

> **NOTE:**
>
> Stanford’s [CS 107 lectures](https://see.stanford.edu/Course/CS107) from Spring 2008 are free to watch. Jerry Cain introduces Scheme, its lists and its first recursive functions in [CS 107 Lecture 19](https://www.youtube.com/watch?v=_cV8NWQCxnE) [\[16\]](#ref-cain2008cs107videos).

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
- [Definition 3 (Imperative programming)](#def-imperative-programming)
- [Definition 4 (Object-oriented programming)](#def-object-oriented-programming)
- [Definition 5 (Logic programming)](#def-logic-programming)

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

Wiktionary contributors, “Imperative programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/imperative_programming>

\[10\]

Wiktionary contributors, “Object-oriented programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/object-oriented_programming>

\[11\]

Wikipedia contributors, “Object-oriented programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Object-oriented_programming>

\[12\]

Wiktionary contributors, “Logic programming — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/logic_programming>

\[13\]

Wikipedia contributors, “Logic programming — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logic_programming>

\[14\]

S. Krishnamurthi, “Teaching programming languages in a post-Linnaean age,” *ACM SIGPLAN Notices*, vol. 43, no. 11, pp. 81–83, 2008, doi: [10.1145/1480828.1480846](https://doi.org/10.1145/1480828.1480846).

\[15\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[16\]

J. Cain, “Programming paradigms (Stanford CS107), lectures 19–23.” Stanford Engineering Everywhere, 2008. Available: <https://see.stanford.edu/Course/CS107>

Back to top
