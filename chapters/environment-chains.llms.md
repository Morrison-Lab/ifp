# Environment chains and function calls

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 3.2.1, “The Rules for Evaluation”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Environment Chains, Scope, and Function Calls” of chapter 4, “Scope and Closures”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

Each call of a function gets a new environment, linked to the environment where the function was defined; a name is looked up along that chain.

> **NOTE:**
>
> Gerald Jay Sussman introduces the environment model of evaluation, with frames that point to enclosing frames, in [Lecture 5A, from 23:04](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=1384s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
