# Lists as sequences

Code

Published

Last modified: 2026-12-11 22:27:00 (PST)

> **NOTE:**
>
> This page will follow section 2.2.1, “Representing Sequences”, of Abelson et al. ([1996](#ref-abelson1996structure)), and section “The General Sequence Object in R Is a List” of chapter 6, “Filter, Map, and Reduce”, of Mailund ([2023](#ref-mailund2023functional)), with examples in Racket and R. It has no notes yet.

Racket’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") and R’s [`list`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._list%29%29 "list in the Racket documentation") hold values of any type in order; [`filter`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Flist..rkt%29._filter%29%29 "filter in the Racket documentation"), [`map`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._map%29%29 "map in the Racket documentation") and `reduce` take them as input.

> **NOTE:**
>
> Matthew Flatt shows how Racket represents lists in [Representing lists](https://www.youtube.com/watch?v=Y0TCjQ9XyKA) (5 min) ([Flatt 2014](#ref-flatt2014htdplight)).
>
> The Functional Craft of Programming takes lists apart with [`car`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._car%29%29 "car in the Racket documentation") and [`cdr`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cdr%29%29 "cdr in the Racket documentation") and builds them with [`cons`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28quote._~23~25kernel%29._cons%29%29 "cons in the Racket documentation"), in [Racket Programming Part 1, from 1:28](https://www.youtube.com/watch?v=CLPphLbBP7w&t=88s) ([The Functional Craft of Programming 2025](#ref-functionalcraft2025racket)).

# References

Abelson, Harold, Gerald Jay Sussman, and Julie Sussman. 1996. *Structure and Interpretation of Computer Programs*. 2nd ed. MIT Press. <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>.

Flatt, Matthew. 2014. *How to Design Programs “Light” Videos*. University of Utah. <https://users.cs.utah.edu/~mflatt/htdp-lite/>.

Mailund, Thomas. 2023. *Functional Programming in R 4: Advanced Statistical Programming for Data Science, Analysis, and Finance*. 2nd ed. Apress. <https://doi.org/10.1007/978-1-4842-9487-1>.

The Functional Craft of Programming. 2025. *Racket and Functional Programming Videos*. YouTube. <https://www.youtube.com/@stumblingtosomething>.

Back to top
