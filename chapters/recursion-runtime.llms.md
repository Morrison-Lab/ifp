# Runtime of recursion

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Counting the steps and the memory of a recursive function

Published

Last modified: 2027-01-01 21:53:50 (PST)

> **NOTE:**
>
> Abelson et al. [\[1\]](#ref-abelson1996structure) covers orders of growth in section 1.2.3 and powers in section 1.2.4. The functions on this page are adapted from section 1.2.4, as the source notes beside them say. Mailund [\[2\]](#ref-mailund2023functional) covers running times in the section “Runtime Considerations” of chapter 3. The figures, the proof, and the other examples and exercises were written for this course.

# 1 Counting steps

Two functions can return the same value and take very different amounts of time. To compare them, count how many times each one does its main operation.

> **NOTE:**
>
> **Example 1 (Powers by repeated multiplication)**  
>
> For a number $b$ and a [non-negative integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-nonnegative-integers) $n$, the power $b^n$ is 1 when $n = 0$, and $b \cdot b^{n-1}$ when $n \ge 1$. Each of those two facts becomes one [branch](../chapters/writing-functions.llms.md#def-branch) of `power`, as in the [recursive factorial](../chapters/recursive-functions.llms.md#exm-fact).
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (power b n)
>   (if (= n 0)
>       1
>       (* b (power b (- n 1)))))
> (power 2 10)
> ; 1024
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> power <- function(b, n) {
>   if (n == 0) {
>     1
>   } else {
>     b * power(b, n - 1)
>   }
> }
> power(2, 10)
> #> [1] 1024
> ```

> **NOTE:**
>
> **Example 2 (Powers of 2)** [Figure 1](#fig-power-values) shows some values of the `power` of [Example 1](#exm-recursive-power).
>
> [![Bar chart of power(2, n) against n for n from 0 to 5, with bar heights 1, 2, 4, 8, 16, and 32.](recursion-runtime_files/figure-html/power-values-plot-1.png)](recursion-runtime_files/figure-html/power-values-plot-1.png "Figure 1: Powers of 2, computed by the R version of power.")
>
> Figure 1: Powers of 2, computed by the R version of `power`.

> **NOTE:**
>
> **Exercise 1 (Counting multiplications in `power`)** [Example 1](#exm-recursive-power) defines `power`. To see the multiplications that a call does, replace each call of `power` with its [body](../chapters/writing-functions.llms.md#def-function-body).
>
> How many multiplications does `(power 2 1000)` do?

> **NOTE:**
>
> *Solution 1*. `(power 2 1000)` does 1000 multiplications. The steps of `(power 2 3)` show why:
>
> ## Racket
>
> ``` text
> (power 2 3)
> = (* 2 (power 2 2))
> = (* 2 (* 2 (power 2 1)))
> = (* 2 (* 2 (* 2 (power 2 0))))
> = (* 2 (* 2 (* 2 1)))
> = (* 2 (* 2 2))
> = (* 2 4)
> = 8
> ```
>
> ## R
>
> ``` text
> power(2, 3)
> = 2 * power(2, 2)
> = 2 * (2 * power(2, 1))
> = 2 * (2 * (2 * power(2, 0)))
> = 2 * (2 * (2 * 1))
> = 2 * (2 * 2)
> = 2 * 4
> = 8
> ```
>
> Each call with $n \ge 1$ does one multiplication and lowers $n$ by 1. The call with $n = 0$ does none. So `(power b n)` does $n$ multiplications.

# 2 Time and memory

A recursive function also uses memory, for the operations that wait until a call returns.

> **NOTE:**
>
> **Exercise 2 (Powers with an accumulator)** `(power 2 1000)` from [Example 1](#exm-recursive-power) reaches its base case with 1000 multiplications waiting, since it is a [linear recursive process](../chapters/recursive-functions.llms.md#def-linear-recursive-process).
>
> Define a function `(power-iter b n acc)` that returns $b^n$ times `acc`, and whose [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call) is a [tail call](../chapters/tail-recursion.llms.md#def-tail-call).

> **NOTE:**
>
> *Solution 2*. Multiply `acc` by `b` before the [recursive call](../chapters/recursive-functions.llms.md#def-recursive-call), so that nothing is left to do after it:
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (power-iter b n acc)
>   (if (= n 0)
>       acc
>       (power-iter b (- n 1) (* acc b))))
> (power-iter 2 10 1)
> ; 1024
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> power_iter <- function(b, n, acc) {
>   force(acc)
>   if (n == 0) {
>     acc
>   } else {
>     Tailcall(power_iter, b, n - 1, acc * b)
>   }
> }
> power_iter(2, 10, 1)
> #> [1] 1024
> ```
>
> With 1 for `acc`, the call returns $b^n$ itself.

> **NOTE:**
>
> `power` and `power-iter` are adapted from [`expt`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._expt%29%29 "expt in the Racket documentation") and `expt-iter` in section 1.2.4, “Exponentiation”, of Abelson et al. [\[1\]](#ref-abelson1996structure), by Harold Abelson and Gerald Jay Sussman with Julie Sussman, used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. The functions have new names, and the wording, the exercises, the figure, and the R versions are new.

> **NOTE:**
>
> *Remark 1* (The same time, less memory). `power-iter` in [Solution 2](#sol-power-iter) does $n$ multiplications, as `power` in [Example 1](#exm-recursive-power) does. It has none waiting at any step, so the [call stack](../chapters/tail-recursion.llms.md#def-call-stack) in Racket stays the same size for every $n$. A [tail call](../chapters/tail-recursion.llms.md#def-tail-call) saves memory here, not multiplications. Doing fewer multiplications takes a different way to find the power.

> **NOTE:**
>
> **Example 3 (A recursion too deep for R)**  
>
> In R, `power(1, 100000)` needs 100000 calls open at once. R stops with an error before it reaches the base case, since it limits how deep calls can nest:
>
> Show code
>
> ``` downlit
> power(1, 100000)
> ```
>
>     #> Error: evaluation nested too deeply: infinite recursion /
>     #> options(expressions=)?

> **NOTE:**
>
> **Example 4 (The same power without nested calls)**  
>
> `power_iter` from [Solution 2](#sol-power-iter) does as many multiplications as the `power` in [Example 3](#exm-power-r-stack), and [`Tailcall()`](https://rdrr.io/r/base/Tailcall.html) replaces each call instead of nesting a new one:
>
> Show code
>
> ``` downlit
> power_iter(1, 100000, 1)
> #> [1] 1
> ```

# 3 Halving the problem

A function that halves its input reaches the base case in far fewer steps than one that subtracts 1.

> **NOTE:**
>
> *Remark 2* (Squaring a power doubles its exponent). When $n$ is even, $b^n = (b^{n/2})^2$. So one multiplication, a squaring, takes $b^{n/2}$ to $b^n$. When $n$ is odd, $b^n = b \cdot b^{n-1}$, and $n - 1$ is even. So at least every second step halves the exponent.

> **NOTE:**
>
> **Example 5 (Powers by squaring)**  
>
> Each of the two facts about $b^n$ for $n \ge 1$ in [Remark 2](#rem-squaring-powers) becomes a [branch](../chapters/writing-functions.llms.md#def-branch) of `fast-power`. Racket’s [`(even? n)`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._even~3f%29%29 "even? in the Racket documentation") returns true when $n$ is even.
>
> ## Racket
>
> Show code
>
> ``` racket
> (define (square x) (* x x))
> (define (fast-power b n)
>   (cond [(= n 0) 1]
>         [(even? n)
>          (square (fast-power b (/ n 2)))]
>         [else (* b (fast-power b (- n 1)))]))
> (fast-power 2 10)
> ; 1024
> ```
>
> ## R
>
> Show code
>
> ``` downlit
> square <- function(x) x * x
> fast_power <- function(b, n) {
>   if (n == 0) {
>     1
>   } else if (n %% 2 == 0) {
>     square(fast_power(b, n / 2))
>   } else {
>     b * fast_power(b, n - 1)
>   }
> }
> fast_power(2, 10)
> #> [1] 1024
> ```
>
> In R, `n %% 2` is the remainder of `n` divided by 2, which is 0 when `n` is even.

> **NOTE:**
>
> **Example 6 (The calls of `power` and of `fast-power`)**  
>
> [Figure 2](#fig-power-arguments) shows that the `fast-power` of [Example 5](#exm-fast-power) reaches the [base case](https://morrison-lab.github.io/mcs/chapters/recursion.html#def-recursive-algorithm) in fewer calls than the `power` of [Example 1](#exm-recursive-power).
>
> [![The argument n against the call number, starting from n = 10. For power, n falls by 1 each time and reaches 0 at call 11. For fast-power, n goes 10, 5, 4, 2, 1, 0 and reaches 0 at call 6.](recursion-runtime_files/figure-html/power-arguments-plot-1.png)](recursion-runtime_files/figure-html/power-arguments-plot-1.png "Figure 2: The exponent in each call, starting from n = 10.")
>
> Figure 2: The exponent in each call, starting from $n = 10$.

> **NOTE:**
>
> **Example 7 (The steps of `(fast-power 2 10)`)**  
>
> Replacing each call of `fast-power` from [Example 5](#exm-fast-power) with its [body](../chapters/writing-functions.llms.md#def-function-body) gives these steps.
>
> ## Racket
>
> ``` text
> (fast-power 2 10)
> = (square (fast-power 2 5))
> = (square (* 2 (fast-power 2 4)))
> = (square (* 2 (square (fast-power 2 2))))
> = (square (* 2 (square (square (fast-power 2 1)))))
> = (square (* 2 (square (square (* 2 (fast-power 2 0))))))
> = (square (* 2 (square (square (* 2 1)))))
> = (square (* 2 (square (square 2))))
> = (square (* 2 (square 4)))
> = (square (* 2 16))
> = (square 32)
> = 1024
> ```
>
> ## R
>
> ``` text
> fast_power(2, 10)
> = square(fast_power(2, 5))
> = square(2 * fast_power(2, 4))
> = square(2 * square(fast_power(2, 2)))
> = square(2 * square(square(fast_power(2, 1))))
> = square(2 * square(square(2 * fast_power(2, 0))))
> = square(2 * square(square(2 * 1)))
> = square(2 * square(square(2)))
> = square(2 * square(4))
> = square(2 * 16)
> = square(32)
> = 1024
> ```

> **NOTE:**
>
> *Remark 3* (Five multiplications or ten). The steps in [Example 7](#exm-fast-power-steps) use `square` three times and [`*`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2A%29%29 "* in the Racket documentation") twice, so `(fast-power 2 10)` does 5 multiplications. `(power 2 10)` from [Example 1](#exm-recursive-power) does 10.

> **NOTE:**
>
> **Example 8 (The multiplications that wait)** [Figure 3](#fig-fast-power-waiting) counts the multiplications waiting at each step of [Example 7](#exm-fast-power-steps).
>
> [![Bar chart of waiting multiplications against step number for (fast-power 2 10). The bars rise from 0 at step 1 to 5 at steps 6 and 7, then fall to 0 at step 12.](recursion-runtime_files/figure-html/fast-power-waiting-plot-1.png)](recursion-runtime_files/figure-html/fast-power-waiting-plot-1.png "Figure 3: Multiplications waiting at each step of (fast-power 2 10).")
>
> Figure 3: Multiplications waiting at each step of `(fast-power 2 10)`.

> **NOTE:**
>
> **Exercise 3 (Counting multiplications in `fast-power`)** [Remark 3](#rem-fast-power-ten) counts the multiplications that `(fast-power 2 10)` does.
>
> How many multiplications does `(fast-power 2 13)` do?

> **NOTE:**
>
> *Solution 3*. `(fast-power 2 13)` does 6 multiplications. Follow the second argument from call to call:
>
> $$13 \to 12 \to 6 \to 3 \to 2 \to 1 \to 0.
> \tag{1}$$
>
> Each arrow in [Equation 1](#eq-fast-power-thirteen) is one multiplication. An odd number loses 1, and the call multiplies by 2. An even number is halved, and the call squares.

> **NOTE:**
>
> **Exercise 4 (Doubling the exponent)** `(fast-power 2 1000)` from [Example 5](#exm-fast-power) does 15 multiplications.
>
> How many multiplications does `(fast-power 2 2000)` do?

> **NOTE:**
>
> *Solution 4*. `(fast-power 2 2000)` does 16 multiplications. Since 2000 is even, the first call squares the value of `(fast-power 2 1000)`. That adds one multiplication to the 15.

> **NOTE:**
>
> `fast-power` and the exercise on doubling the exponent are adapted from `fast-expt` and its discussion in section 1.2.4, “Exponentiation”, of Abelson et al. [\[1\]](#ref-abelson1996structure), by Harold Abelson and Gerald Jay Sussman with Julie Sussman, used under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license and shared under the same license. The function has a new name, and the wording, the traces, the figures, the proof, and the R version are new.

> **NOTE:**
>
> *Remark 4* (Doubling the exponent adds one step or $n$ steps). As in [Solution 4](#sol-double-exponent), doubling a positive $n$ adds one multiplication to the work of `fast-power`. It adds $n$ multiplications to the work of `power` from [Example 1](#exm-recursive-power): `(power 2 2000)` does 1000 more than `(power 2 1000)`.

# 4 Comparing orders of growth

A plot, a bound, and a table compare the ways to find a power.

> **NOTE:**
>
> **Example 9 (Comparing the two counts)** [Figure 4](#fig-power-counts) plots the number of multiplications that [`power`](#exm-recursive-power) and [`fast-power`](#exm-fast-power) do, for $n$ from 0 to 64.
>
> [![Multiplications against n for n from 0 to 64. The points for power lie on a straight line from 0 to 64. The points for fast-power stay low and uneven, between 0 and 11.](recursion-runtime_files/figure-html/power-counts-plot-1.png)](recursion-runtime_files/figure-html/power-counts-plot-1.png "Figure 4: Multiplications that power and fast-power do to find b^n.")
>
> Figure 4: Multiplications that `power` and `fast-power` do to find $b^n$.
>
> At $n = 64$ they do 64 and 7.

> **NOTE:**
>
> **Exercise 5 (Bounding the multiplications of `fast-power`)** In [Example 5](#exm-fast-power), a call with an odd $n$ multiplies by $b$ and passes on an even number. A call with an even $n \ge 2$ squares and passes on half of $n$. Halving an integer $n \ge 1$ again and again, and rounding down each time, reaches 1 after $\mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{}$ steps, where $\mathopen{}\left\lfloor x\right\rfloor\mathclose{}$ is the [floor](https://morrison-lab.github.io/mcs/chapters/functions.html#def-floor) of $x$ and $\log_2$ is the [logarithm](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-logarithm) with base 2.
>
> For $n \ge 1$, what is the largest number of multiplications that `(fast-power b n)` can do, in terms of $\mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{}$?

> **NOTE:**
>
> *Solution 5*. `(fast-power b n)` does at most $2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1$ multiplications.
>
> - It squares $\mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{}$ times. Subtracting 1 from an odd number and then halving is the same as halving and rounding down.
> - It multiplies by $b$ at most once before each squaring, since the number after an odd one is even.
> - It multiplies by $b$ once more at the end, to go from 1 to 0.

> **NOTE:**
>
> **Theorem 1 (`fast-power` does at most** $2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1$ multiplications) Let $M(n)$ be the number of multiplications that `(fast-power b n)` of [Example 5](#exm-fast-power) does. For every integer $n \ge 1$, `fast-power` does at most $2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1$ multiplications, where $\mathopen{}\left\lfloor x\right\rfloor\mathclose{}$ is the [floor](https://morrison-lab.github.io/mcs/chapters/functions.html#def-floor) of $x$ and $\log_2$ is the [logarithm](https://morrison-lab.github.io/mcs/chapters/growth-rates.html#def-logarithm) with base 2:
>
> $$M(n) \le 2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1.
> \tag{2}$$

> **NOTE:**
>
> *Proof* (The recurrence relation). [Example 5](#exm-fast-power) gives an initial value and a [recurrence relation](https://morrison-lab.github.io/mcs/chapters/recurrences-growth.html#def-recurrence-relation) for the multiplication count $M$:
>
> - $M(0) = 0$;
> - $M(n) = M(n/2) + 1$ when $n \ge 2$ is even;
> - $M(n) = M(n - 1) + 1$ when $n$ is odd.
>
> The rest of the proof uses [strong induction](https://morrison-lab.github.io/mcs/chapters/induction.html#def-strong-induction) on $n$: it shows that [Equation 2](#eq-fast-power-bound) holds for an [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) $n \ge 1$ when it holds for every integer $m \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$.

> **NOTE:**
>
> *Proof* (The case where $n$ is 1). The two sides of [Equation 2](#eq-fast-power-bound) are equal when $n = 1$: $M(1) = M(0) + 1 = 1$, and $2 \mathopen{}\left\lfloor\log_2 1\right\rfloor\mathclose{} + 1 = 2 \cdot 0 + 1 = 1$.

> **NOTE:**
>
> *Proof* (The case where $n$ is even). Let $n \ge 2$ be even, and suppose [Equation 2](#eq-fast-power-bound) holds for every [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) $m \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$. Then $n/2 \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$, so
>
> $$\begin{aligned}
> M(n)
> &= M(n/2) + 1
> && \text{(recurrence relation, $n$ even)}
> \\&\le \mathopen{}\left(2 \mathopen{}\left\lfloor\log_2 (n/2)\right\rfloor\mathclose{} + 1\right)\mathclose{} + 1
> && \text{(strong induction hypothesis)}
> \\&= 2 \mathopen{}\left\lfloor\log_2 (n/2)\right\rfloor\mathclose{} + 2
> \\&= 2 \mathopen{}\left\lfloor\log_2 n - 1\right\rfloor\mathclose{} + 2
> && \text{(since $\log_2 (n/2) = \log_2 n - \log_2 2$)}
> \\&= 2 \mathopen{}\left(\mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} - 1\right)\mathclose{} + 2
> && \text{(subtracting 1 lowers the floor by 1)}
> \\&= 2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{}
> \\&< 2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1.
> \end{aligned}
> \tag{3}$$

> **NOTE:**
>
> *Proof* (The case where $n$ is odd and at least 3). Let $n \ge 3$ be odd, and suppose [Equation 2](#eq-fast-power-bound) holds for every [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) $m \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$. Let $k = (n - 1)/2$. Then $k \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$ and $n - 1 = 2k$ is even, so
>
> $$\begin{aligned}
> M(n)
> &= M(n - 1) + 1
> && \text{(recurrence relation, $n$ odd)}
> \\&= \mathopen{}\left(M(k) + 1\right)\mathclose{} + 1
> && \text{(recurrence relation, $n - 1$ even)}
> \\&= M(k) + 2
> && \text{(arithmetic)}
> \\&\le \mathopen{}\left(2 \mathopen{}\left\lfloor\log_2 k\right\rfloor\mathclose{} + 1\right)\mathclose{} + 2
> && \text{(strong induction hypothesis)}
> \\&= 2 \mathopen{}\left(\mathopen{}\left\lfloor\log_2 k\right\rfloor\mathclose{} + 1\right)\mathclose{} + 1
> && \text{(arithmetic)}.
> \end{aligned}
> \tag{4}$$

> **NOTE:**
>
> *Proof* (The case where $n$ is odd, from $k$ back to $n$). Let $n \ge 3$ be an odd [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) and $k = (n - 1)/2$. When [Equation 2](#eq-fast-power-bound) holds for every integer $m \in {\mathopen{}\left\{1, \ldots, n - 1\right\}\mathclose{}}$, [Equation 4](#eq-fast-power-odd-first) gives
>
> $$\begin{aligned}
> M(n)
> &\le 2 \mathopen{}\left(\mathopen{}\left\lfloor\log_2 k\right\rfloor\mathclose{} + 1\right)\mathclose{} + 1
> && \text{(the first part of this case)}
> \\&= 2 \mathopen{}\left\lfloor\log_2 k + 1\right\rfloor\mathclose{} + 1
> && \text{(adding 1 raises the floor by 1)}
> \\&= 2 \mathopen{}\left\lfloor\log_2 (2k)\right\rfloor\mathclose{} + 1
> && \text{(since $\log_2 (2k) = \log_2 2 + \log_2 k$)}
> \\&= 2 \mathopen{}\left\lfloor\log_2 (n - 1)\right\rfloor\mathclose{} + 1
> && \text{(since $2k = n - 1$)}
> \\&\le 2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1
> && \text{(since $n - 1 < n$)}.
> \end{aligned}
> \tag{5}$$

> **NOTE:**
>
> *Proof* (Conclusion). The three cases, $n = 1$, $n$ even, and $n$ odd with $n \ge 3$, cover every [integer](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) $n \ge 1$. In each case [Equation 2](#eq-fast-power-bound) holds for $n$, so by [strong induction](https://morrison-lab.github.io/mcs/chapters/induction.html#def-strong-induction) it holds for every integer $n \ge 1$.

> **NOTE:**
>
> **Example 10 (Comparing the bound with the counts)** [Figure 5](#fig-fast-power-bound) plots the number of multiplications that `fast-power` does with the bound of [Theorem 1](#thm-fast-power-bound).
>
> [![Multiplications against n for n from 1 to 64. The bound is a staircase that rises by 2 at each power of 2, from 1 to 13. The counts for fast-power are never above it, and touch it at 1, 3, 7, 15, 31, and 63.](recursion-runtime_files/figure-html/fast-power-bound-plot-1.png)](recursion-runtime_files/figure-html/fast-power-bound-plot-1.png "Figure 5: The multiplications that fast-power does, and the bound on them.")
>
> Figure 5: The multiplications that `fast-power` does, and the bound on them.

> **NOTE:**
>
> *Remark 5* (The exponents where the count equals the bound). In [Figure 5](#fig-fast-power-bound), the multiplication count of `fast-power` equals the bound at $n$ equal to 1, 3, 7, 15, 31, and 63. Halving any of these [integers](https://morrison-lab.github.io/mcs/chapters/sets.html#def-integers) and rounding down gives an odd number until it reaches 1, so `fast-power` multiplies by the base $b$ before every squaring.

> **NOTE:**
>
> *Remark 6* (Orders of growth). An order of growth says how fast a running time grows as $n$ grows. Count each multiplication as one step. Then the [running time](https://morrison-lab.github.io/mcs/chapters/recurrences-growth.html#def-running-time) of `power` is $\Theta(n)$, by [Solution 1](#sol-power-count). The running time of `fast-power` is $O(\log n)$, by [Theorem 1](#thm-fast-power-bound).

> **NOTE:**
>
> *Remark 7* (Waiting multiplications in `power` and `fast-power`). Every multiplication of [`power`](#exm-recursive-power) and of [`fast-power`](#exm-fast-power) waits for the base case, as [Figure 3](#fig-fast-power-waiting) shows for `fast-power`. So for each of those two [functions](../chapters/writing-functions.llms.md#def-program-function), the most multiplications waiting at one step is the number of multiplications that it does.

> **NOTE:**
>
> **Example 11 (Time and memory of the three functions)** [Table 1](#tbl-power-costs) compares [`power`](#exm-recursive-power), [`power-iter`](#sol-power-iter), and [`fast-power`](#exm-fast-power).
>
> | Function | Multiplications | Most waiting at one step |
> |:---|:---|:---|
> | `power` | $n$ | $n$ |
> | `power-iter` | $n$ | 0 |
> | `fast-power` | at most $2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1$ | at most $2 \mathopen{}\left\lfloor\log_2 n\right\rfloor\mathclose{} + 1$ |
>
> Table 1: The work and the waiting work of three ways to find $b^n$, for $n \ge 1$.

> **NOTE:**
>
> *Remark 8* (Multiplying long integers takes more than one step). Racket’s integers can have any number of digits, and multiplying long integers takes longer than multiplying short ones. So the count of multiplications describes the time well only while the numbers stay short.

> **NOTE:**
>
> Gerald Jay Sussman measures the time and space a process takes by the size of its substitution steps, in [Lecture 1B, from 26:01](https://www.youtube.com/watch?v=V_7mmwpgJHU&t=1561s) [\[3\]](#ref-abelson1986sicpvideos).
>
> Brian Harvey gives CS 61A’s [lecture on orders of growth](https://archive.org/details/ucberkeley_webcast_32L5j10rrK0) (53 min) [\[4\]](#ref-harvey2011cs61avideos).

# References

\[1\]

H. Abelson, G. J. Sussman, and J. Sussman, *Structure and interpretation of computer programs*, 2nd ed. Cambridge, MA: MIT Press, 1996. Available: <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html>

\[2\]

T. Mailund, *Functional programming in R 4: Advanced statistical programming for data science, analysis, and finance*, 2nd ed. Berkeley, CA: Apress, 2023. doi: [10.1007/978-1-4842-9487-1](https://doi.org/10.1007/978-1-4842-9487-1).

\[3\]

H. Abelson and G. J. Sussman, “Structure and interpretation of computer programs (MIT 6.001), video lectures.” MIT OpenCourseWare, 1986. Available: <https://ocw.mit.edu/courses/6-001-structure-and-interpretation-of-computer-programs-spring-2005/video_galleries/video-lectures/>

\[4\]

B. Harvey, “Computer science 61A, spring 2011: The structure and interpretation of computer programs.” University of California, Berkeley, via the Internet Archive, 2011. Available: <https://archive.org/details/ucberkeley-webcast-PL3E89002AA9B9879E>

Back to top
