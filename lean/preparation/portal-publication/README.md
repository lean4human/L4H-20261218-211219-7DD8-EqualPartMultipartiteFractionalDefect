# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Goddard–Xu conjecture on minimum fractional defect in complete multipartite graphs with equal parts

## Original statement

    Let $m,a,k$ be positive integers, and let $G=K_a^{(m)}$ be the complete multipartite graph with $m$ parts of size $a$. A fractional $k$-coloring assigns each vertex $v$ weights $f_1(v),\ldots,f_k(v)\ge 0$ with $\sum_{j=1}^k f_j(v)=1$. If $N_G(v)$ is the neighbor set of $v$, the vertex defect and the defect of the coloring are
    $$
    d_f(v)=\sum_{w\in N_G(v)}\sum_{j=1}^k\min\{f_j(v),f_j(w)\},
    \qquad \max_{v\in V(G)}d_f(v).
    $$
    Write $D(G,k)$ for the minimum defect over all such colorings. Conjecture 2 asserts that for every $m,a,k$,
    $$
    D(K_a^{(m)},k)=\bigl(\lceil m/k\rceil-1\bigr)a.
    $$
    This means that some fractional coloring has every vertex defect at most the proposed value and that every fractional coloring has a vertex whose defect is at least that value.

## Source or original work

    Wayne Goddard and Honghai Xu, Colorings with Fractional Defect, arXiv preprint first posted in 2017. Version 2, 7 November 2019, Section 3.3, Conjecture 2, printed page 8.

## Definitions and assumptions

    The parts are independent. Two vertices in different parts are adjacent. The palette has $k$ available colors, and a color may have weight zero at any vertex.
