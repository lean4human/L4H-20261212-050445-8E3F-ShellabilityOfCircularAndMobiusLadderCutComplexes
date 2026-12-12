# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shellability of cut complexes of circular and Möbius ladders

## Original statement

    For every integer $n\ge 5$, both seam choices $t\in\{0,1\}$, and every integer $k$ with $3\le k\le 2n-5$, is the cut complex $\Delta_k(G_n^t)$ shellable?

## Source or original work

    Anshu Agarwal, Biplab Basak, Utkarsh Dubey, and Debolina Ghosh. The k-cut complexes of circular and Möbius ladders. Preprint, 2026, version one. Question Nine dot Three in the subsection on shellability.

## Definitions and assumptions

    The vertex set of $G_n^t$ is $V=(\mathbb{Z}/n\mathbb{Z})\times\{0,1\}$. Its edges are the rungs $\{(i,0),(i,1)\}$ in every column, the rails $\{(i,\varepsilon),(i+1,\varepsilon)\}$ for $0\le i\le n-2$, and the seam edges $\{(n-1,\varepsilon),(0,(\varepsilon+t)\bmod 2)\}$, with $\varepsilon\in\{0,1\}$. The choice $t=0$ gives the circular ladder $CL_n$, and $t=1$ gives the Möbius ladder $M_{2n}$.
    
    The facets of $\Delta_k(G_n^t)$ are the sets $V\setminus S$ for all $k$-element vertex sets $S$ whose induced subgraph $G_n^t[S]$ is disconnected. All facets have $2n-k$ vertices. For a pure complex, shellability means that its facets can be ordered as $F_1,\ldots,F_m$ so that for each $1\le i<j\le m$ there is an index $1\le \ell<j$ with $F_i\cap F_j\subseteq F_\ell\cap F_j$ and $|F_j\setminus F_\ell|=1$.
