# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The directed cycle length bound for q-kernels in bipartite digraphs

## Original statement

    For every integer $q\ge 2$ and every finite nonempty source-free bipartite digraph $D$, does there exist a $q$-kernel $Q$ of $D$ satisfying
    
    $$
    |Q| \le |V(D)|\,\max_{\ell\in L(D)} \frac{\left\lceil \ell/(q+1)\right\rceil}{\ell}.
    $$

## Source or original work

    Irena Penev, Maya Stein, and Ana Trujillo-Negrete, Small q-kernels in digraphs, 2026. Section One, page two, the bipartite restriction of Question One dot One posed after Question One dot Five.

## Definitions and assumptions

    The digraph $D$ has no loops and has at most one arc for each ordered pair of distinct vertices. Both opposite arcs may occur. Source-free means that every vertex has an incoming arc. Bipartite means that the underlying undirected graph admits a bipartition. The set $L(D)$ consists of the lengths of all directed cycles in $D$. Cycles have distinct vertices before the return to the start and may have length two. A $q$-kernel is an independent set $Q$ of vertices such that each vertex of $D$ can be reached from a vertex of $Q$ along a directed path of at most $q$ arcs. Paths of length zero are allowed. Independence excludes an arc in either direction between any two members of $Q$.
