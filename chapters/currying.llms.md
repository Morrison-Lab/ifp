# Currying

Code

Published

Last modified: 2026-12-23 13:51:42 (PST)

> **NOTE:**
>
> This page will follow section 1.3.4, “Procedures as Returned Values”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Currying” of chapter 5, “Higher-Order Functions”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

Currying turns a function of two arguments into a function of the first argument that returns a function of the second; `adder` ([Example: A function that returns a function](../chapters/closures.llms.md#exm-adder)) is a curried addition.

> **NOTE:**
>
> Graham Hutton explains curried functions, which take their arguments one at a time, in [Curried Functions](https://www.youtube.com/watch?v=psmu_VAuiag) (10 min) [\[3\]](#ref-hutton2020curried).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

G. Hutton, “Curried functions.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=psmu_VAuiag>

Back to top
