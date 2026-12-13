# Tail recursion

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.2.1, “Linear Recursion and Iteration”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Tail-Recursion” of chapter 3, “Pure Functional Programming”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

A call is in tail position when its value is the value of the whole function. Racket runs such calls in constant stack space, and R does not.

> **NOTE:**
>
> Gerald Jay Sussman compares two ways to add numbers, one that defers work and one that does not, in [Lecture 1B, from 17:22](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1042s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).
>
> Graham Hutton rewrites factorial and Fibonacci with an accumulator so that they are tail recursive, in [Tail Recursion Explained](https://www.youtube.com/watch?v=_JtPhF8MshA) (16 min) ([Hutton 2020](#ref-hutton2020tail)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Hutton, Graham. 2020. *Tail Recursion Explained*. Computerphile, YouTube. <https://www.youtube.com/watch?v=_JtPhF8MshA>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
