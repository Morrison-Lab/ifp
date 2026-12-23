# Tree recursion

Code

Published

Last modified: 2026-12-22 17:46:06 (PST)

> **NOTE:**
>
> This page will follow section 1.2.2, “Tree Recursion”, of Abelson et al. [\[1\]](#ref-abelson1996structure), with examples in Racket and R. It has no notes yet.

A function that calls itself more than once on each input, as the usual definition of the Fibonacci numbers does, builds a tree of calls rather than a chain, and the size of that tree sets how long the function takes.

> **NOTE:**
>
> Gerald Jay Sussman traces the tree of calls that the recursive Fibonacci function makes, in [Lecture 1B, from 37:32](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=2252s) [\[2\]](#ref-abelson1986sicpvideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
