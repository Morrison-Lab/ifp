# Currying

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.3.4, “Procedures as Returned Values”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Currying” of chapter 5, “Higher-Order Functions”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

Currying turns a function of two arguments into a function of the first argument that returns a function of the second; `adder` ([Example: A function that returns a function](../chapters/closures.llms.md#exm-adder)) is a curried addition.

> **NOTE:**
>
> Graham Hutton explains curried functions, which take their arguments one at a time, in [Curried Functions](https://www.youtube.com/watch?v=psmu_VAuiag) (10 min) ([Hutton 2020](#ref-hutton2020curried)).

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Hutton, Graham. 2020. *Curried Functions*. Computerphile, YouTube. <https://www.youtube.com/watch?v=psmu_VAuiag>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
