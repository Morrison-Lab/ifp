# Tail recursion

Code

Published

Last modified: 2026-12-20 20:35:14 (PST)

> **NOTE:**
>
> This page will follow section 1.2.1, “Linear Recursion and Iteration”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “Tail-Recursion” of chapter 3, “Pure Functional Programming”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

A call is in tail position when its value is the value of the whole function. Racket runs such calls in constant stack space, and R does not.

> **NOTE:**
>
> Gerald Jay Sussman compares two ways to add numbers, one that defers work and one that does not, in [Lecture 1B, from 17:22](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1042s) [\[3\]](#ref-abelson1986sicpvideos).
>
> Graham Hutton rewrites factorial and Fibonacci with an accumulator so that they are tail recursive, in [Tail Recursion Explained](https://www.youtube.com/watch?v=_JtPhF8MshA) (16 min) [\[4\]](#ref-hutton2020tail).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[4\]

G. Hutton, “Tail recursion explained.” Computerphile, YouTube, 2020. Available: <https://www.youtube.com/watch?v=_JtPhF8MshA>

Back to top
