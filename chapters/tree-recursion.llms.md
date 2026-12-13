# Tree recursion

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.2.2, “Tree Recursion”, of Abelson et al. ([1996](#ref-abelson1996structure)), with examples in Racket and R. It has no notes yet.

A function that calls itself more than once on each input, as the usual definition of the Fibonacci numbers does, builds a tree of calls rather than a chain, and the size of that tree sets how long the function takes.

> **NOTE:**
>
> Gerald Jay Sussman traces the tree of calls that the recursive Fibonacci function makes, in [Lecture 1B, from 37:32](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=2252s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Back to top
