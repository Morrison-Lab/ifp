# Local state

Code

Published

Last modified: 2026-12-23 13:02:08 (PST)

> **NOTE:**
>
> This page will follow section 3.1.1, “Local State Variables”, of Abelson et al. [\[1\]](#ref-abelson1996structure), with examples in Racket and R. It has no notes yet.

A [closure](../chapters/closures.llms.md) that changes a variable it captured, with Racket’s [`set!`](https://docs.racket-lang.org/reference/set_.html#%28form._%28%28quote._~23~25kernel%29._set%21%29%29 "set! in the Racket documentation") or R’s `<<-`, remembers values between calls, as an object does; the function is then no longer [pure](../chapters/pure-functions.llms.md).

> **NOTE:**
>
> Gerald Jay Sussman writes `make-counter`, a function that returns a function that changes a variable it captured, and draws its environments, in [Lecture 5A, from 47:43](https://www.youtube.com/watch?v=dO1aqPBJCPg&t=2863s) [\[2\]](#ref-abelson1986sicpvideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

Back to top
