# Lazy evaluation

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 3.5.1, “Streams Are Delayed Lists”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Lazy Evaluation” of chapter 2, “Functions in R”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

R evaluates an argument only when the function first uses it, while Racket evaluates every argument before the call ([Remark: How Racket evaluates an application](../chapters/writing-functions.llms.md#rem-evaluation)). This page will compare the two orders and the cases where they give different results.

> **NOTE:**
>
> Harold Abelson builds streams from [`delay`](https://docs.racket-lang.org/reference/Delayed_Evaluation.html#%28form._%28%28lib._racket%2Fpromise..rkt%29._delay%29%29 "delay in the Racket documentation") and [`force`](https://docs.racket-lang.org/reference/Delayed_Evaluation.html#%28def._%28%28lib._racket%2Fpromise..rkt%29._force%29%29 "force in the Racket documentation"), so that the rest of a list is computed only when it is asked for, in [Lecture 6A, from 49:30](https://www.youtube.com/watch?v=JkGKLILLy0I&t=2970s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
