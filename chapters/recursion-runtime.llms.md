# Runtime of recursion

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.2.3, “Orders of Growth”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “Runtime Considerations” of chapter 3, “Pure Functional Programming”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

This page will compare the time and memory a recursive function and a loop use for the same task.

> **NOTE:**
>
> Gerald Jay Sussman measures the time and space a process takes by the size of its substitution steps, in [Lecture 1B, from 26:01](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1561s) ([Abelson and Sussman 1986](#ref-abelson1986sicpvideos)).
>
> Brian Harvey gives CS 61A’s [lecture on orders of growth](https://archive.org/details/ucberkeley_webcast_32L5j10rrK0) (53 min) ([Harvey 2011](#ref-harvey2011cs61avideos)).

# References

Abelson, Harold, and Gerald Jay Sussman. 1986. *Structure and Interpretation of Computer Programs (MIT 6.001), Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>.

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Harvey, Brian. 2011. *Computer Science 61A, Spring 2011: The Structure and Interpretation of Computer Programs*. University of California, Berkeley, via the Internet Archive. <https://archive.org/details/ucberkeley-webcast-PL3E89002AA9B9879E>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
