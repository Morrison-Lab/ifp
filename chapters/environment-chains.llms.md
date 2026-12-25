# Environment chains and function calls

Code

Published

Last modified: 2026-12-24 22:59:31 (PST)

> **NOTE:**
>
> This page will follow section 3.2.1, “The Rules for Evaluation”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Environment Chains, Scope, and Function Calls” of chapter 4, “Scope and Closures”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

Each call of a function gets a new environment, linked to the environment where the function was defined; a name is looked up along that chain.

> **NOTE:**
>
> Gerald Jay Sussman introduces the environment model of evaluation, with frames that point to enclosing frames, in [Lecture 5A, from 23:04](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=1384s) [\[3\]](#ref-abelson1986sicpvideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
