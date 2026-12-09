# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rossi’s minimum binary Hamming dimension for permutation prefixes

## Original statement

    Determine the least dimension of a binary Hamming cube in which all permutations in $S_n$ can be embedded isometrically at Rossi’s scale $2\delta$. Prove that the minimum is $12$ when $n=4$ and $2^n-2$ for every other $n\ge3$.
    
    More precisely, for every $n\ge3$ and every integer $d\ge0$, prove that there exists a map $f:S_n\to\{0,1\}^d$ satisfying
    $$
    d_H\bigl(f(p),f(q)\bigr)=2\delta(p,q)\qquad\text{for all }p,q\in S_n
    $$
    if and only if $d\ge12$ when $n=4$, and $d\ge2^n-2$ otherwise.

## Source or original work

    Giovanni Rossi, Beyond geometric lattices: pseudo-atoms and redundant join representations in the face lattice of the permutohedron, arXiv:2611.25741v1 (2026). §10.3, item 8, “Embeddings in the hypercube” (p. 26). The standing range is in §2 (p. 2), and the metric and scale are in §5.5, Definition 5.9 and Theorem 5.10(1) (pp. 11–12).

## Definitions and assumptions

    Let $n\ge3$ be an integer and write a permutation $p$ of $[n]=\{1,\ldots,n\}$ as $(p_1,\ldots,p_n)$. For each $1\le k<n$, let $P_k(p)=\{p_1,\ldots,p_k\}$ be its unordered prefix set. The atoms of the permutohedron face lattice are exactly these permutations. Their distance in Definition 5.9 is
    $$
    \delta(p,q)=\bigl|\{k:1\le k<n,\ P_k(p)\ne P_k(q)\}\bigr|.
    $$
    The target distance $d_H$ is the ordinary Hamming distance, with one unit for each differing coordinate. The proper prefix sets recover the permutation, so distance preservation implies injectivity.
