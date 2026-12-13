# Reaching outside the innermost scope

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section “Reaching Outside Your Innermost Scope” of chapter 4, “Scope and Closures”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

A function can change a name bound in an enclosing scope: R uses `<<-` and Racket uses [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation"). Either one makes the function impure ([Definition: Pure function](../chapters/pure-functions.llms.md#def-pure-function)).

# References

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
