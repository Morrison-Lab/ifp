# Conclusions

Code

Published

Last modified: 2027-01-02 02:19:42 (PST)

> **NOTE:**
>
> This page follows chapter 8, “Conclusions”, of Mailund [\[1\]](#ref-mailund2023functional). Its examples and exercises were written for this course, not taken from the book. The section on the strengths and weaknesses of functional programming draws on these papers:
>
> - Hughes [\[2\]](#ref-hughes1989why);
> - Hudak [\[3\]](#ref-hudak1989conception);
> - Pippenger [\[4\]](#ref-pippenger1997pure) and Bird et al. [\[5\]](#ref-bird1997haste).

# 1 Why functional programming?

The [Introduction](../chapters/functional-programming.llms.md) page stated [four ideas behind functional programming](../chapters/functional-programming.llms.md#rem-fp-ideas), including that [values do not change](../chapters/functional-programming.llms.md#rem-fp-ideas-values) and that [programs are mathematics](../chapters/functional-programming.llms.md#rem-fp-ideas-mathematics). This section compares what the ideas do well with what they do less well.

> **NOTE:**
>
> **Example 1 (Changing one element makes a new list)** To change the second element of a list, a functional program makes a new list and leaves the old one as it was.
>
> ## Racket
>
> Racket’s [`list-set`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._list-set%29%29) returns a new list with one element replaced:
>
> ``` racket
> (define xs (list 5 7 9))
> (define ys (list-set xs 1 70))
> xs
> ; '(5 7 9)
> ys
> ; '(5 70 9)
> ```
>
> ## R
>
> R’s [`replace()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/replace.html) returns a new vector with the elements at the given positions replaced:
>
> ``` downlit
> xs <- c(5, 7, 9)
> ys <- replace(xs, 2, 70)
> xs
> #> [1] 5 7 9
> ys
> #> [1]  5 70  9
> ```

> **NOTE:**
>
> **Example 2 (The new list shares the end of the old one)**  
>
> In [Example 1](#exm-list-update), [`list-set`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._list-set%29%29 "list-set in the Racket documentation") makes the new [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) `ys` from the old list `xs`. It makes new pairs only up to the change, and `ys` shares the part after the change with `xs`. [`eq?`](https://docs.racket-lang.org/reference/Equality.html#%28def._%28%28quote._~23~25kernel%29._eq~3f%29%29) tests whether two values are the same object in memory, and [`(rest (rest xs))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._rest%29%29 "rest in the Racket documentation") is the list holding only `9`:
>
> ``` racket
> (eq? (rest (rest xs)) (rest (rest ys)))
> ; #t
> ```

> **NOTE:**
>
> *Remark 1* (R copies the whole vector). An R vector is one block of memory, so in [Example 1](#exm-list-update) R copies all of `xs` to make `ys`, and the two share nothing. Even the assignment `ys[2] <- 70` leaves any other name for the old vector unchanged, because R copies a vector before it changes one that is shared, a rule Wickham [\[6\]](#ref-wickham2019advanced) calls [copy-on-modify](https://adv-r.hadley.nz/names-values.html#copy-on-modify).

> **NOTE:**
>
> *Remark 2* (The strengths of functional programming). [Programs](../chapters/functional-programming.llms.md#def-program) built from [pure functions](../chapters/pure-functions.llms.md#def-pure-function) make these tasks simpler:
>
> - reasoning by substitution;
> - proofs about programs;
> - testing;
> - reuse by [composition](https://morrison-lab.github.io/mcs/chapters/functions.html#def-composition);
> - safe parallel work;
> - caching;
> - sharing data.

> **NOTE:**
>
> *Remark 3* (Reasoning about one piece at a time). An expression built from pure functions [can be replaced by its value anywhere](../chapters/pure-functions.llms.md#rem-replace-by-value), a property called [referential transparency](https://en.wikipedia.org/wiki/Referential_transparency). So a reader can work out what code does one piece at a time, as in [evaluation by substitution](../chapters/writing-functions.llms.md#exm-racket-substitution).

> **NOTE:**
>
> *Remark 4* (Proving that a program is correct). A recursive function on lists follows the recursive definition of a list, so a proof by [structural induction](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-structural-induction) can show that it is correct, and the proof follows the code case by case. A loop that changes [variables](../chapters/functional-programming.llms.md#def-variable) needs a [loop invariant](https://morrison-lab.github.io/mcs/chapters/loop-invariants.html#def-loop-invariant), a statement about the loop’s variables that must be found first and then proved by induction on the number of passes.

> **NOTE:**
>
> *Remark 5* (Testing a function with one call). A [pure function](../chapters/pure-functions.llms.md#def-pure-function)’s result depends only on its [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so a test calls it and checks the result, with no setup to build first and no state to reset after. A test that passes once passes every time. `next_id` in [Exercise: Same call, different answer](../chapters/pure-functions.llms.md#exr-next-id) is not [pure](../chapters/pure-functions.llms.md#def-pure-function), so it returns a different answer on each call.

> **NOTE:**
>
> *Remark 6* (Reusing small functions). Small functions combine into larger ones, by [composition](https://morrison-lab.github.io/mcs/chapters/functions.html#def-composition) and by higher-order functions such as [`map`](../chapters/mapping.llms.md#exm-map-filter) and [`filter`](../chapters/mapping.llms.md#exm-filter). Hughes [\[2\]](#ref-hughes1989why) argued that this kind of reuse is the main strength of [functional programming](../chapters/pure-functions.llms.md#def-functional-programming): higher-order functions and [lazy evaluation](../chapters/lazy-evaluation.llms.md) let a program be split into small, reusable parts, and “modularity is the key to successful programming”.

> **NOTE:**
>
> *Remark 7* (Running calls at the same time). Calls to pure functions do not change any shared value, so they can run at the same time, on different [cores](https://en.wikipedia.org/wiki/Multi-core_processor) of a processor, and give the same answer in any order. R’s [`parallel::parLapply()`](https://stat.ethz.ch/R-manual/R-devel/library/parallel/html/clusterApply.html), for example, is a version of [`lapply()`](https://rdrr.io/r/base/lapply.html) that splits its calls across cores. Two [threads](https://en.wikipedia.org/wiki/Thread_(computing)) that change the same variable can interfere, so that the answer depends on which thread runs first, a bug called a [race condition](https://en.wikipedia.org/wiki/Race_condition).

> **NOTE:**
>
> *Remark 8* (Storing results for later). A [pure function](../chapters/pure-functions.llms.md#def-pure-function) returns the same value whenever it is called with the same [arguments](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument), so a [program](../chapters/functional-programming.llms.md#def-program) can store each result and look it up instead of computing it again. This technique is called [memoization](https://en.wikipedia.org/wiki/Memoization). The R package [memoise](https://memoise.r-lib.org/) does it for any R function. A function with [side effects](../chapters/pure-functions.llms.md#def-side-effect) cannot be cached that way, because skipping a call would skip its side effects.

> **NOTE:**
>
> *Remark 9* (Sharing parts of data safely). When a [program](../chapters/functional-programming.llms.md#def-program) never changes a value, two data structures can share their common parts safely. In [Example 2](#exm-list-sharing), the new [list](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-list) shares its last pair, the one holding 9, with the old list. Okasaki [\[7\]](#ref-okasaki1998purely) designs efficient data structures on this idea.

> **NOTE:**
>
> *Remark 10* (The costs of functional programming). [Programs](../chapters/functional-programming.llms.md#def-program) that never change a value can have these costs:
>
> - extra time;
> - extra memory;
> - more code to track state that changes;
> - errors in deep [recursion](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm);
> - time to learn the style;
> - awkward code for [algorithms](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-algorithm) that are sequences of changes.

> **NOTE:**
>
> *Remark 11* (The time to change one element). Changing one element of an [array](https://en.wikipedia.org/wiki/Array_(data_structure)) in memory takes a fixed number of steps, however long the array. Without changing values, a program builds a new structure instead, and copies the part before the change, as [`list-set`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._list-set%29%29 "list-set in the Racket documentation") does in [Example 1](#exm-list-update).

> **NOTE:**
>
> *Remark 12* (The least extra time a pure program needs). Pippenger [\[4\]](#ref-pippenger1997pure) proved that a [program](../chapters/functional-programming.llms.md#def-program) that [evaluates](../chapters/writing-functions.llms.md#def-evaluate) eagerly and never changes a value cannot always avoid extra time. The proof gives a task that a Lisp program with changeable pairs does in $n$ steps, and shows that a [pure](../chapters/pure-functions.llms.md#def-pure-function) Lisp program that evaluates eagerly needs $\Theta(n \log n)$ steps for it, when the program must answer each input before reading the next. Bird et al. [\[5\]](#ref-bird1997haste) then solved the same task in $n$ steps with a pure program that uses [lazy evaluation](../chapters/lazy-evaluation.llms.md), and Okasaki [\[7\]](#ref-okasaki1998purely) designs pure data structures that come close to their changeable counterparts.

> **NOTE:**
>
> *Remark 13* (The memory for new values). Each new value takes new memory, so a pure program creates more short-lived values than one that changes values in place. A [garbage collector](https://en.wikipedia.org/wiki/Garbage_collection_(computer_science)) must find and free the old values that nothing uses any more. Garbage collection takes time and can pause a program at moments it does not choose.

> **NOTE:**
>
> *Remark 14* (Input and output are side effects).
>
> A program is useful only if it does at least one of these:
>
> - reads input;
> - prints;
> - saves files;
> - talks to other programs.
>
> Each of these is a [side effect](../chapters/pure-functions.llms.md#def-side-effect).

> **NOTE:**
>
> *Remark 15* (State that changes). A [program](../chapters/functional-programming.llms.md#def-program) that never changes a value can still track something that changes, such as a bank balance or the board in a game. It must pass the current state into each function and return the new state, which takes more code than changing a [variable](../chapters/functional-programming.llms.md#def-variable). Hudak [\[3\]](#ref-hudak1989conception) names input, output, and state-oriented computation among the open research areas of functional languages.

> **NOTE:**
>
> *Remark 16* (Deep recursion). A loop written as recursion makes one nested call per step. A language that does not reuse memory for [tail calls](../chapters/tail-recursion.llms.md) keeps every step’s call open until the steps after it finish, so a long input can use up the memory set aside for the [call stack](../chapters/tail-recursion.llms.md#def-call-stack).

> **NOTE:**
>
> *Remark 17* (Deep recursion in R and in Racket). R does not reuse the memory of a [tail call](../chapters/tail-recursion.llms.md). It stops with an error once evaluation nests deeper than its [`expressions` option](https://stat.ethz.ch/R-manual/R-devel/library/base/html/options.html) allows, which is 5000 expressions by default, tail calls included, unless the function uses the experimental [`Tailcall()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Tailcall.html) of R 4.4 and later. After such an error, R’s [`traceback()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/traceback.html) shows the many nested calls that were open. Racket [reuses that memory for tail calls](https://docs.racket-lang.org/guide/Lists__Iteration__and_Recursion.html#%28part._tail-recursion%29).

> **NOTE:**
>
> *Remark 18* (Learning a new style). A programmer used to changing variables in loops can find these unfamiliar at first:
>
> - recursion;
> - higher-order functions;
> - functions as values.

> **NOTE:**
>
> *Remark 19* (Algorithms that are sequences of changes). Some [algorithms](https://morrison-lab.github.io/mcs/chapters/expressions-algorithms.html#def-algorithm) are written most naturally as a sequence of changes, such as shuffling an array in place or updating a table of counts.

> **NOTE:**
>
> *Remark 20* (Most programs mix the two styles).
>
> Few languages force one style. Racket allows changing a [variable](../chapters/functional-programming.llms.md#def-variable) with [`set!`](https://docs.racket-lang.org/reference/set_.html), as in [imperative programming](../chapters/functional-programming.llms.md#def-imperative-programming) and [impure functions](../chapters/writing-functions.llms.md#exm-program-function). [Haskell](https://www.haskell.org/) does force one style: it keeps every [function pure](../chapters/pure-functions.llms.md#def-pure-function), and marks in each function’s type whether it does input or output.
>
> A common way to mix the styles is to write the logic of a program as pure functions, which can be tested and reasoned about, and to keep the input, output and changing state in a thin outer layer that calls them. The strengths in [Remark 2](#rem-fp-strengths) then apply to most of the code, and only the outer layer has to deal with input, output and state.

> **NOTE:**
>
> *Remark 21* (Functional tools in other languages). Most mainstream languages have borrowed the main tools of [functional programming](../chapters/pure-functions.llms.md#def-functional-programming):
>
> - Python has [`lambda`, `map()`, `filter()` and `functools.reduce()`](https://docs.python.org/3/howto/functional.html), and its standard library has a chapter of [functional programming modules](https://docs.python.org/3/library/functional.html): `itertools`, `functools` and `operator`.
> - JavaScript arrays have [`map()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/map), [`filter()`](https://rdrr.io/r/stats/filter.html) and `reduce()`.
> - Java added [lambda expressions](https://docs.oracle.com/javase/tutorial/java/javaOO/lambdaexpressions.html) in Java 8.

> **NOTE:**
>
> *Remark 22* (Functional tools in Julia). In [Julia](https://julialang.org/), [functions](../chapters/writing-functions.llms.md#def-program-function) are values: the manual covers [anonymous functions](https://docs.julialang.org/en/v1/manual/functions/#man-anonymous-functions), [composition and piping](https://docs.julialang.org/en/v1/manual/functions/#Function-composition-and-piping) with `∘` and `|>`, and [applying a function to each element](https://docs.julialang.org/en/v1/manual/functions/#man-vectorized) with a dot, as in `f.(xs)`. Julia also [marks a function that changes its arguments](https://docs.julialang.org/en/v1/manual/functions/#man-argument-passing) with a name ending in `!`, such as `sort!`, so a reader can tell at the call which functions are not pure.

> **NOTE:**
>
> *Remark 23* (Functional tools in R). In R, [functions](../chapters/writing-functions.llms.md#def-program-function) are values. Base R has [`Map()`, `Filter()` and `Reduce()`](https://stat.ethz.ch/R-manual/R-devel/library/base/html/funprog.html) and [`lapply()`](https://rdrr.io/r/base/lapply.html), and the package [purrr](https://purrr.tidyverse.org/) provides `map()` and its relatives.

> **NOTE:**
>
> The Functional Craft of Programming discusses languages that mix functional and [object-oriented programming](../chapters/functional-programming.llms.md#def-object-oriented-programming), such as TypeScript, in [More on Functional Programming, from 10:40](https://www.youtube.com/watch?v=k8X2nGGiut4&t=640s) [\[8\]](#ref-functionalcraft2025racket).

> **NOTE:**
>
> **Exercise 1 (Can `overdue` be pure?)** A library program has a function `overdue`. It takes the list of books a member has borrowed, each with its due date, and today’s date. It returns the list of those books that are past their due date.
>
> Can `overdue` be written as a [pure function](../chapters/pure-functions.llms.md#def-pure-function)?

> **NOTE:**
>
> *Solution 1*. Yes. Its result depends only on the list of books and the date it is given, and it needs to change nothing, print nothing and read nothing else.

> **NOTE:**
>
> **Exercise 2 (Testing `overdue`)** Suppose `overdue` from [Exercise 1](#exr-overdue-pure) is written as a pure function. Give one reason a test of it is easier to write than a test of a version that reads today’s date from the computer’s clock.

> **NOTE:**
>
> *Solution 2*. The test chooses the date. It passes in a list of books and a fixed date, and checks the list that comes back. That answer is the same on every run. A version that reads the clock returns different answers on different days, so its test would have to change the clock or change its expected answer every day.

> **NOTE:**
>
> **Exercise 3 (Is `check-out` pure?)** The library program from [Exercise 1](#exr-overdue-pure) also has a function `check-out`. It takes a member and a book, and changes the library’s stored record of what that member has borrowed. It returns nothing.
>
> Is `check-out` a [pure function](../chapters/pure-functions.llms.md#def-pure-function)?

> **NOTE:**
>
> *Solution 3*. No. Changing the stored record is a [side effect](../chapters/pure-functions.llms.md#def-side-effect), and a pure function has none. A function that returns nothing is also useful only for its side effects.

> **NOTE:**
>
> **Exercise 4 (A pure `check-out`)** Describe a pure function that does the work of `check-out` from [Exercise 3](#exr-check-out-pure) without changing any [variable](../chapters/functional-programming.llms.md#def-variable). What does it take, and what does it return?

> **NOTE:**
>
> *Solution 4*. It takes the member’s current list of borrowed books and the new book, and returns a new list with the book added, leaving the old list unchanged, as [`list-set`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Flist..rkt%29._list-set%29%29 "list-set in the Racket documentation") does in [Example 1](#exm-list-update). The [outer layer of the program](#rem-fp-mixed) keeps the newest list and saves it to the library’s records.

# 2 Further reading

> **NOTE:**
>
> - Jerry Cain’s CS 107 handouts on Scheme, on the [course page](https://see.stanford.edu/Course/CS107), work many more examples, among them flattening nested lists and listing permutations; his lectures 19 to 23 [\[9\]](#ref-cain2008cs107videos) cover the same ground.
> - Harold Abelson and Gerald Jay Sussman’s [*Structure and Interpretation of Computer Programs*](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html) [\[10\]](#ref-abelson1996structure), free online, teaches recursion, [higher-order](../chapters/higher-order-functions.llms.md#def-higher-order) [procedures](../chapters/writing-functions.llms.md#def-program-function), [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"), and lists in Scheme, in its first two chapters. The chapters of these notes follow its chapters 1 to 3.

> **NOTE:**
>
> - Racket’s tutorial [*Quick: An Introduction to Racket with Pictures*](https://docs.racket-lang.org/quick/) is a short first tour of the language, built on drawing pictures.
> - Dorai Sitaram’s [*Teach Yourself Scheme in Fixnum Days*](https://ds26gte.github.io/tyscheme/), free online, is a short, practical introduction to [Scheme](https://www.scheme.org/), the language Racket grew from. Its Chapters 2 to 6 cover data types, procedures, conditionals, local [variables](../chapters/functional-programming.llms.md#def-variable) and recursion, including mapping a procedure across a list; its later chapters go on to macros, continuations and other features this course does not use.

> **NOTE:**
>
> - The textbook [*How to Design Programs*](https://htdp.org/) teaches a step-by-step method for writing functional programs.
> - The Racket website’s [list of books](https://racket-lang.org/books.html) names textbooks that teach Racket, among them *How to Design Programs* and *Programming Languages: Application and Interpretation*.

> **NOTE:**
>
> - [*A Data-Centric Introduction to Computing*](https://dcic-world.org/), by Fisler, Krishnamurthi, Lerner and Politz, applies recursion and higher-order functions to tables of data, first in the language Pyret and then in Python.
> - [Bootstrap](https://bootstrapworld.org/curricula/), a free curriculum for grades 4 to 12 whose team includes the four authors of DCIC, teaches functions with contracts, examples and the design recipe of *How to Design Programs*. Its data science lessons, such as [defining functions on table rows](https://bootstrapworld.org/materials/fall2026/en-us/lessons/table-functions-dr/index.shtml?pathway=data-science), are a gentle warm-up in Pyret.

> **NOTE:**
>
> - Charles Geyer’s [notes on functional programming in R](https://www.stat.umn.edu/geyer/8054/notes/functional.html#:~:text=A%20blog%20post,4.3.3%20Argument%20evaluation), for a statistics course at the University of Minnesota, cover functions as objects and argument evaluation.
> - The R Core Team’s manual *R Language Definition* describes [argument evaluation](https://rstudio.github.io/r-manuals/r-lang/Functions.html), the lazy evaluation of the arguments of an R function, in its section on functions.
> - Thomas Mailund’s [*Functional Programming in R 4*](https://link.springer.com/book/10.1007/978-1-4842-9487-1) (Apress) applies functional programming to statistical programming in R.

> **NOTE:**
>
> - Will Crichton’s CS 242 notes on [functional basics](https://stanford-cs242.github.io/f19/lectures/03-1-functional-basics) and [algebraic data types](https://stanford-cs242.github.io/f19/lectures/03-2-algebraic-data-types) build functional programs on types, in the language OCaml [\[11\]](#ref-crichton2019cs242).
> - Stanford’s [CS 99](https://web.stanford.edu/class/cs99/) teaches Lean 4, a functional programming language in which a computer checks proofs about the programs [\[12\]](#ref-aniva2025cs99).
> - David Thrane Christiansen’s [*Functional Programming in Lean*](https://lean-lang.org/functional_programming_in_lean/), free online, teaches functional programming in Lean 4 to readers who already program. It adds type classes, monads, and dependent types, and its interludes connect the programs to the proofs Lean checks.

> **NOTE:**
>
> - [*Software Foundations*](https://softwarefoundations.cis.upenn.edu/), by Benjamin Pierce et al., is free online under the MIT License. It teaches [functional programming](../chapters/pure-functions.llms.md#def-functional-programming) and proofs about programs in the proof assistant Rocq (formerly Coq), with exercises that the computer checks.
> - [*Programming Language Foundations in Agda*](https://plfa.github.io/), by Philip Wadler, Wen Kokke, and Jeremy Siek, is free online under a [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license. Its programs, and the proofs about them, are written in the functional language Agda, starting from the natural numbers. It goes on to the semantics and type systems of programming languages.

> **NOTE:**
>
> - [*Theorem Proving in Lean 4*](https://lean-lang.org/theorem_proving_in_lean4/), by Jeremy Avigad, Leonardo de Moura, Soonho Kong, and Sebastian Ullrich, is free online under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0). It teaches how to state and prove theorems in Lean 4, the language CS 99 uses.

> **NOTE:**
>
> - John Hughes’s paper [*Why Functional Programming Matters*](https://doi.org/10.1093/comjnl/32.2.98) [\[2\]](#ref-hughes1989why) builds numerical methods and a game-playing program from small functions, to show how higher-order functions and lazy evaluation make programs modular.
> - Paul Hudak’s survey [*Conception, Evolution, and Application of Functional Programming Languages*](https://doi.org/10.1145/72551.72554) [\[3\]](#ref-hudak1989conception) traces functional languages from the lambda calculus through Lisp and ML to Haskell, and weighs the arguments for the style.

> **NOTE:**
>
> - Thomas VanDrunen’s [*Discrete Mathematics and Functional Programming*](https://cs.wheaton.edu/~tvandrun/dmfp/) (Franklin, Beedle and Associates, 2012) teaches sets, logic, proof, relations and functions together with programming in the language Standard ML. His paper [*The Case for Teaching Functional Programming in Discrete Math*](https://cs.wheaton.edu/~tvandrun/dmfp/case4dmfp.pdf) (2011) argues for pairing the two subjects, as CSCI 201 does.
> - Kees Doets and Jan van Eijck’s [*The Haskell Road to Logic, Maths and Programming*](https://www.collegepublications.co.uk/computing/?00004) (2nd edition, College Publications, 2012) teaches logic, proof, sets, relations, functions and induction with programs in Haskell.

> **NOTE:**
>
> - John O’Donnell, Cordelia Hall and Rex Page’s *Discrete Mathematics Using a Computer* (Springer, 2nd edition, 2006) implements each topic as a program in the language [Haskell](https://www.haskell.org/), and assumes no experience with functional programming. Its [companion page](https://www.dcs.gla.ac.uk/~jtod/discrete-mathematics/) has the software and an instructor’s guide.
> - Prabhakar Ragde’s [*Logic and Computation Intertwined*](https://cs.uwaterloo.ca/~plragde/flaneries/LACI/), free online, has the reader build a small proof assistant in Racket and use it to check proofs in propositional and predicate logic.

# References

\[1\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[2\]

J. Hughes, “Why functional programming matters,” *The Computer Journal*, vol. 32, no. 2, pp. 98–107, 1989, doi: [10.1093/comjnl/32.2.98](https://doi.org/10.1093/comjnl/32.2.98).

\[3\]

P. Hudak, “Conception, evolution, and application of functional programming languages,” *ACM Computing Surveys*, vol. 21, no. 3, pp. 359–411, 1989, doi: [10.1145/72551.72554](https://doi.org/10.1145/72551.72554).

\[4\]

N. Pippenger, “Pure versus impure Lisp,” *ACM Transactions on Programming Languages and Systems*, vol. 19, no. 2, pp. 223–238, 1997, doi: [10.1145/244795.244798](https://doi.org/10.1145/244795.244798).

\[5\]

R. Bird, G. Jones, and O. de Moor, “More haste, less speed: Lazy versus eager evaluation,” *Journal of Functional Programming*, vol. 7, no. 5, pp. 541–547, 1997, doi: [10.1017/S0956796897002827](https://doi.org/10.1017/S0956796897002827).

\[6\]

H. Wickham, *Advanced R*, 2nd ed. Chapman; Hall/CRC, 2019. doi: [10.1201/9781351201315](https://doi.org/10.1201/9781351201315).

\[7\]

C. Okasaki, *Purely functional data structures*. Cambridge: Cambridge University Press, 1998. doi: [10.1017/CBO9780511530104](https://doi.org/10.1017/CBO9780511530104).

\[8\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

\[9\]

J. Cain, “Programming paradigms (Stanford CS107), lectures 19–23.” Stanford Engineering Everywhere, 2008. Available: <https://see.stanford.edu/Course/CS107>

\[10\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[11\]

W. Crichton, “CS 242: Programming languages, fall 2019.” Stanford University, 2019. Available: <https://stanford-cs242.github.io/f19/>

\[12\]

L. Aniva and A. Mohamed, “CS 99: Functional programming and theorem proving in Lean 4.” Stanford University, 2025. Available: <https://web.stanford.edu/class/cs99/>

Back to top
