# Lists as sequences

Code

Published

Last modified: 2026-12-22 17:14:35 (PST)

> **NOTE:**
>
> This page will follow section 2.2.1, “Representing Sequences”, of Abelson et al. [\[1\]](#ref-abelson1996structure), and section “The General Sequence Object in R Is a List” of chapter 6, “Filter, Map, and Reduce”, of Mailund [\[2\]](#ref-mailund2023functional), with examples in Racket and R. It has no notes yet.

Racket’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") and R’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") hold values of any type in order; [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") and `reduce` take them as input.

> **NOTE:**
>
> Matthew Flatt shows how Racket represents lists in [Representing lists](https://www.youtube.com/watch?v=Y0TCjQ9XyKA) (5 min) [\[3\]](#ref-flatt2014htdplight).
>
> The Functional Craft of Programming takes lists apart with [`car`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._car%29%29 "car in the Racket documentation") and [`cdr`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cdr%29%29 "cdr in the Racket documentation") and builds them with [`cons`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation"), in [Racket Programming Part 1, from 1:28](https://www.youtube.com/watch?v=CLPphLbBP7w&t=88s) [\[4\]](#ref-functionalcraft2025racket).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

M. Flatt, “How to design programs ‘light’ videos.” University of Utah, 2014. Available: <https://users.cs.utah.edu/~mflatt/htdp-lite/>

\[4\]

The Functional Craft of Programming, “Racket and functional programming videos.” YouTube, 2025. Available: <https://www.youtube.com/@stumblingtosomething>

Back to top
