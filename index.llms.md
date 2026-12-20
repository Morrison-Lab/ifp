# Introduction to Functional Programming

Code

Published

Last modified: 2026-12-19 12:57:58 (PST)

# Welcome

This website collects the functional programming lecture notes for [CSCI 201](https://catalog.wwu.edu/search_advanced.php?cur_cat_oid=23&search_database=Search&search_db=Search&cpage=1&ecpage=1&ppage=1&spage=1&tpage=1&location=3&filter%5Bkeyword%5D=CSCI%20201), “Discrete Math and Functional Programming for Computer Scientists”, as taught in Winter Quarter 2027 at [Western Washington University](https://www.wwu.edu/) by [Douglas Ezra Morrison](https://d-morrison.github.io/).

These notes, *Introduction to Functional Programming* (IFP), teach functional programming: expressions and their evaluation, pure functions and side effects, [`lambda`](https://docs.racket-lang.org/reference/lambda.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._lambda%29%29 "lambda in the Racket documentation"), [`let`](https://docs.racket-lang.org/reference/let.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._let%29%29 "let in the Racket documentation"), and higher-order functions. The examples are in [Racket](https://racket-lang.org/), the language of the course labs. The notes are organized in modules that follow chapters 1 to 3 of *Structure and Interpretation of Computer Programs* ([Abelson et al. 1996](#ref-abelson1996structure)), which teaches functional programming in Scheme, the language Racket grew from; a last module adds topics from Mailund ([2023](#ref-mailund2023functional)), which teaches functional programming in R. The [Introduction](chapters/functional-programming.llms.md) lists the modules and their pages.

The course’s other notes, on logic, proofs, sets, induction and recursion, are on the [Math for Computer Science](https://morrison-lab.github.io/mcs/) site, which also holds the general definitions, such as those of a set and a function, that these pages cite and link to. The syllabus and calendar are on the [CSCI 201](https://morrison-lab.github.io/csci201/) site.

The notes adapt [Kameron Decker Harris](https://cs.wwu.edu/harri267)’s Fall 2026 lecture notes for the course. Each chapter’s collapsed **Source** note records what it draws on.

The notes are available in multiple formats:

- **HTML Website**: Navigate using the navbar for easy access to all pages
- **RevealJS Slides**: Each chapter can generate a presentation format with `-slides.html` suffix
- **PDF Handouts**: Each chapter can generate a PDF handout with `-handout.pdf` suffix
- **DOCX Documents**: Each chapter can generate a Microsoft Word document with `.docx` extension

# License

The notes are released under the [Creative Commons Attribution-ShareAlike 4.0 International](https://creativecommons.org/licenses/by-sa/4.0/) license (CC BY-SA 4.0), and their code under the MIT License. The `LICENSE.md` file in the [repository](https://github.com/Morrison-Lab/ifp) says which covers what.

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
