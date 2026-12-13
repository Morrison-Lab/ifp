# Thunks and trampolines

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 3.5.1, “Streams Are Delayed Lists”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Thunks and Trampolines” of chapter 5, “Higher-Order Functions”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

A thunk is a function of no arguments that delays a computation. A trampoline calls thunks in a loop, so a deep recursion in a language without tail calls, such as R, does not exhaust the stack.

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
