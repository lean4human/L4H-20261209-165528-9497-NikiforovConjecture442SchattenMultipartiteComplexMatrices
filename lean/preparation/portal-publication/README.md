# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nikiforov’s Conjecture 4.42 on Schatten norms of multipartite complex matrices

## Original statement

    Let $p>2$ be real and let $n\ge r\ge 2$ be integers. Let $A=(a_{ij})$ be an $n\times n$ complex matrix with $\|A\|_{\max}=\max_{i,j}|a_{ij}|\le 1$. Suppose the common row and column index set admits a partition into $r$ nonempty parts such that $a_{ij}=0$ whenever $i$ and $j$ lie in the same part.
    
    The conjecture asserts that
    $$
    \|A\|_p\le \|T_r(n)\|_p,
    $$
    with equality if and only if the entrywise modulus matrix $(|a_{ij}|)$ is an adjacency matrix of $T_r(n)$.

## Source or original work

    Vladimir Nikiforov, Beyond graph energy: norms of graphs and matrices, arXiv:1510.02850v2 (11 May 2016). Conjecture 4.42, §4.5.1, printed and PDF p. 48.

## Definitions and assumptions

    The Schatten norm is $\|A\|_p=(\sum_{i=1}^n \sigma_i(A)^p)^{1/p}$, where the singular values $\sigma_i(A)$ are the nonnegative square roots of the eigenvalues of $A^*A$, counted with multiplicity. The graph $T_r(n)$ is complete $r$-partite with $n$ vertices and part sizes differing by at most one. Its norm is the norm of its adjacency matrix. The equality condition allows the same relabeling of rows and columns.
