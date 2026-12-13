# The structure of a recursive function

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 1.2.1, “Linear Recursion and Iteration”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “The Structure of a Recursive Function” of chapter 3, “Pure Functional Programming”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

A recursive function has base cases, which it answers directly, and recursive cases, which it answers from the answers to smaller cases.

The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes covers the mathematics.

> **NOTE:**
>
> Matthew Flatt writes functions that process lists in [Processing lists](https://www.youtube.com/watch?v=9eH4mX_GfOM) (5 min) ([Flatt 2014](#ref-flatt2014htdplight)).
>
> David Brailsford explains recursion with factorial and shows the stack that keeps track of the calls, in [What on Earth is Recursion?](https://www.youtube.com/watch?v=Mv9NEXX1VHc) (10 min) ([Brailsford 2014](#ref-brailsford2014recursion)).

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Brailsford, David. 2014. *What on Earth Is Recursion?* Computerphile, YouTube. <https://www.youtube.com/watch?v=Mv9NEXX1VHc>.

Flatt, Matthew. 2014. *How to Design Programs “Light” Videos*. University of Utah. <https://users.cs.utah.edu/~mflatt/htdp-lite/>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

Back to top
