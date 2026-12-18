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

## Source attribution

Authors: Wayne Goddard, Honghai Xu

Location: Section 3.3, Conjecture 2, printed page 8 of arXiv version 2. Sections 1 and 2, printed pages 1 and 3, define overlap, vertex defect, and minimum defect.

Trureturing's fixed ordinary-coloring theorem supplies a three-color assignment with defect at most three on four parts of size four. Giving every vertex weight one on its assigned color gives the fractional counterexample recorded in the accompanying dossier. Goto and Sano explain the connection between the fashion game with all players rebels and ordinary defect.

Previous manuscript commit: `b3ce4a0631dac7ca3f2de9ad5c00ab12dead8e23`

## 中文题名

Goddard–Xu 关于各部大小相同的完全多部图最小分数缺陷的猜想

## 中文题面

设 $m,a,k$ 为正整数，令 $G=K_a^{(m)}$ 为有 $m$ 个部且每部有 $a$ 个顶点的完全多部图。一个分数 $k$ 着色为每个顶点 $v$ 分配权重 $f_1(v),\ldots,f_k(v)\ge 0$，且 $\sum_{j=1}^k f_j(v)=1$。记 $N_G(v)$ 为 $v$ 的邻点集。顶点的缺陷和该着色的缺陷分别为
$$
d_f(v)=\sum_{w\in N_G(v)}\sum_{j=1}^k\min\{f_j(v),f_j(w)\},
\qquad \max_{v\in V(G)}d_f(v).
$$
记 $D(G,k)$ 为所有这类着色中的最小缺陷。猜想 2 断言，对任意 $m,a,k$ 都有
$$
D(K_a^{(m)},k)=\bigl(\lceil m/k\rceil-1\bigr)a.
$$
也就是说，存在一个分数着色使每个顶点的缺陷至多为猜想值，而且对每个分数着色，都有一个顶点的缺陷至少为猜想值。

## 中文假设

同一部内的顶点互不相邻，不同部的任意两个顶点相邻。可用颜色有 $k$ 种，任一颜色在任一顶点上的权重都可以为零。

## 中文来源说明

Wayne Goddard、Honghai Xu，《分数缺陷着色》。2017 年首次发布的 arXiv 预印本。2019 年 11 月 7 日第 2 版，第 3.3 节，猜想 2，印刷页码第 8 页。
