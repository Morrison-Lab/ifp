# Binding parameters

Code

Published

Last modified: 2026-12-23 10:12:23 (PST)

> **NOTE:**
>
> This page will follow section 1.3.4, “Procedures as Returned Values”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “A Parameter Binding Function” of chapter 5, “Higher-Order Functions”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

A function that fixes some arguments of another function and returns a function of the rest is a partial application; Racket’s [`curry`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Ffunction..rkt%29._curry%29%29 "curry in the Racket documentation") does this.

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
