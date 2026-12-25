# Reaching outside the innermost scope

Code

Published

Last modified: 2026-12-24 23:11:32 (PST)

> **NOTE:**
>
> This page will follow section “Reaching Outside Your Innermost Scope” of chapter 4, “Scope and Closures”, of Mailund [\[1\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

A function can change a name bound in an enclosing scope: R uses `<<-` and Racket uses [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation"). Either one makes the function impure ([Definition: Pure function](../chapters/pure-functions.llms.md#def-pure-function)).

# References

\[1\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

Back to top
