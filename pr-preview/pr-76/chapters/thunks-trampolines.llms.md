# Thunks and trampolines

Code

Published

Last modified: 2026-12-22 20:03:11 (PST)

> **NOTE:**
>
> This page will follow section 3.5.1, “Streams Are Delayed Lists”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Thunks and Trampolines” of chapter 5, “Higher-Order Functions”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

A thunk is a function of no arguments that delays a computation. A trampoline calls thunks in a loop, so a deep recursion in a language without tail calls, such as R, does not exhaust the stack.

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
