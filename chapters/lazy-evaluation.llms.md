# Lazy evaluation

Code

Published

Last modified: 2026-12-27 16:45:16 (PST)

> **NOTE:**
>
> This page will follow section 3.5.1, “Streams Are Delayed Lists”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Lazy Evaluation” of chapter 2, “Functions in R”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

R evaluates an [argument](https://morrison-lab.github.io/mcs/chapters/functions.html#def-argument) only when the function first uses it, while Racket [evaluates every argument before the call](../chapters/writing-functions.llms.md#rem-evaluation). This page will compare the two orders and the cases where they give different results.

> **NOTE:**
>
> Harold Abelson builds streams from [`delay`](https://docs.racket-lang.org/reference/Delayed_Evaluation.html#%28form._%28%28lib._racket%2Fpromise..rkt%29._delay%29%29 "delay in the Racket documentation") and [`force`](https://docs.racket-lang.org/reference/Delayed_Evaluation.html#%28def._%28%28lib._racket%2Fpromise..rkt%29._force%29%29 "force in the Racket documentation"), so that the rest of a list is computed only when it is asked for, in [Lecture 6A, from 49:30](https://www.youtube.com/watch?v=JkGKLILLy0I&t=2970s) [\[3\]](#ref-abelson1986sicpvideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
