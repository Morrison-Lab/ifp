# Binding parameters

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.3.4, “Procedures as Returned Values”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “A Parameter Binding Function” of chapter 5, “Higher-Order Functions”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

A function that fixes some arguments of another function and returns a function of the rest is a partial application; Racket’s [`curry`](https://docs.racket-lang.org/reference/procedures.html#%28def._%28%28lib._racket%2Ffunction..rkt%29._curry%29%29 "curry in the Racket documentation") does this.

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
