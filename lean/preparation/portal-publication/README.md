# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Büyükçolak and Kuenzel’s conjecture on well-ve-covered graphs of girth seven

## Original statement

    There is no finite, simple, undirected, connected well-ve-covered graph $G$ with minimum degree $\delta(G)\ge 3$ and girth $g(G)=7$.

## Source or original work

    Yasemin Büyükçolak and Kirsti Kuenzel. Girth Bounds for Well-ve-Covered Graphs. First version, December 2026. Section Five, Concluding Remarks, Conjecture Five dot Six, printed page twenty.

## Definitions and assumptions

    For a vertex $v$, let $N_G[v]$ consist of $v$ and all its neighbors. A set $D\subseteq V(G)$ is vertex-edge dominating if $D\cap(N_G[a]\cup N_G[b])\ne\varnothing$ for every edge $ab\in E(G)$. A vertex-edge dominating set is inclusion-minimal if none of its proper subsets is vertex-edge dominating. A set is independent if no two of its vertices are adjacent. A graph is well-ve-covered if every two inclusion-minimal independent vertex-edge dominating sets have the same cardinality.
    
    The condition $\delta(G)\ge 3$ means every vertex has at least three neighbors. The condition $g(G)=7$ means there is a cycle of length seven and every cycle has length at least seven.
