# The structure of a recursive function

Code

Published

Last modified: 2026-12-22 14:52:20 (PST)

> **NOTE:**
>
> This page will follow section 1.2.1, “Linear Recursion and Iteration”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “The Structure of a Recursive Function” of chapter 3, “Pure Functional Programming”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

A recursive function has base cases, which it answers directly, and recursive cases, which it answers from the answers to smaller cases.

The [recursion chapter](https://morrison-lab.github.io/mcs/chapters/recursion.html) of the Math for Computer Science notes covers the mathematics.

> **NOTE:**
>
> Matthew Flatt writes functions that process lists in [Processing lists](https://www.youtube.com/watch?v=9eH4mX_GfOM) (5 min) [\[3\]](#ref-flatt2014htdplight).
>
> David Brailsford explains recursion with factorial and shows the stack that keeps track of the calls, in [What on Earth is Recursion?](https://www.youtube.com/watch?v=Mv9NEXX1VHc) (10 min) [\[4\]](#ref-brailsford2014recursion).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[4\]

D. Brailsford, “What on earth is recursion?” Computerphile, YouTube, 2014. Available: <https://www.youtube.com/watch?v=Mv9NEXX1VHc>

Back to top
