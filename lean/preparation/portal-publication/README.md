# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Atashpendar–Mestel–Roscoe–Ryan question on finite deletion-channel entropy ordering by positional autocorrelation

## Original statement

    Let $1\le m<n$ be integers. A binary input word $y\in\{0,1\}^n$ is chosen uniformly at random and $n-m$ of its positions are deleted independently of its letters, with all deletion masks of this size equally likely. For a received word $x\in\{0,1\}^m$, write
    $$\omega_x(y)=\#\{(i_1,\ldots,i_m):1\le i_1<\cdots<i_m\le n,\ y_{i_j}=x_j\text{ for every }j\}.$$
    Each distinct index mask is counted separately. Put
    $$\mu_{n,m}=\binom{n}{m}2^{n-m},\qquad p_x(y)=\frac{\omega_x(y)}{\mu_{n,m}},\qquad H_n(x)=-\sum_{y\in\{0,1\}^n}p_x(y)\log_2 p_x(y),$$
    with $0\log_2 0=0$. Define the positional autocorrelation coefficient by
    $$\kappa^2(x)=\sum_{r=1}^m\sum_{s=1}^m\binom{r+s-2}{r-1}\binom{2m-r-s}{m-r}\mathbf{1}_{\{x_r=x_s\}}.$$
    Is it true that for every $1\le m<n$ and every pair $u,v\in\{0,1\}^m$,
    $$\kappa^2(u)>\kappa^2(v)\quad\Longrightarrow\quad H_n(u)\le H_n(v)?$$
    This is the weak inverse ordering indicated by the descending $\kappa^2$ column in Table I of the source. The target compares strictly different coefficients.

## Source or original work

    Arash Atashpendar, David Mestel, A. W. Roscoe and Peter Y. A. Ryan, A Proof of Entropy Minimization for Outputs in Deletion Channels via Hidden Word Statistics, arXiv:1807.11609v1 (30 July 2018). Sections III-A(f)–(g), pp. 3–4, equations (1)–(3), IV-D, p. 7, equation (11), IV-E.3 and Table I, and Section V, p. 10. Section V explicitly asks “Beyond establishing this maximization, proving the entropy ordering of x strings determined by κ²(x) for finite n and m represents another open problem.”

## Definitions and assumptions

    $m,n$ are finite natural numbers with $1\le m<n$. The input is uniformly distributed over binary words. Condition on the received length $m$ in the i.i.d. deletion model, so the index masks of size $m$ are equally likely. The two words have the same length $m$. Entropy is Shannon entropy in bits.
