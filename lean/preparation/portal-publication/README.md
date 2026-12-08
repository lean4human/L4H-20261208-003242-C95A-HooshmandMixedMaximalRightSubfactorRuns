# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hooshmand’s Problem 2.14(b) on finite and infinite maximal right subfactor runs

## Original statement

    Find an infinite group $G$ and a nonempty subset $A\subseteq G$ for which some runs of the right subfactor algorithm are finite and some are infinite. In the stronger version, require that some infinite run for the same $G$ and $A$ be maximal.
    
    Choose $g_0\in G$ arbitrarily. At each later step choose $g_j\notin\bigcup_{i<j}(A^{-1}A)g_i$. A finite run stops at the first index $N\ge 0$ such that $\bigcup_{i=0}^{N}(A^{-1}A)g_i=G$. An infinite run continues at every finite step and is maximal if $\bigcup_{i\ge 0}(A^{-1}A)g_i=G$. The Lean target states the stronger version, which also gives an infinite run for the first version.

## Source or original work

    Mohammad Hadi Hooshmand, Subindices and subfactors of infinite groups and numbers, arXiv:2604.08724v1, 9 April 2026. DOI 10.48550/arXiv.2604.08724. §2.2, Problem 2.14(b), p. 13.

## Definitions and assumptions

    The group is infinite, the subset is nonempty, and both existentially quantified runs use that same group and subset. Finite indices start at zero.
