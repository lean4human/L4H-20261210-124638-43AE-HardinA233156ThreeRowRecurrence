# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A233156 recurrence for three-row arrays

## Original statement

    For each positive integer $m$, let $a(m)$ be the number of labelled $3\times m$ arrays $x$ with entries in $\{0,1,2\}$ such that no horizontally adjacent pair and no antidiagonally adjacent pair has sum $2$. Explicitly, using indices starting at zero, require
    $$
    x_{i,j}+x_{i,j+1}\ne 2,\qquad x_{i,j+1}+x_{i+1,j}\ne 2
    $$
    for all indices for which the respective pair lies in the array.
    
    Prove the empirical recurrence in OEIS A233156 for every integer $m>4$:
    $$
    a(m)=5a(m-1)-2a(m-2).
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233156 (entry dated 5 December 2013). OEIS A233156, NAME and OFFSET, FORMULA first line (empirical recurrence for n>4), AUTHOR (5 December 2013), CROSSREFS (row 3 of A233155).

## Definitions and assumptions

    The height is exactly $3$, the width varies, and all labelled assignments are counted. There are two types of constrained bonds: horizontal and antidiagonal, with no additional vertical or main-diagonal constraints. The OEIS offset is $1$. The displayed recurrence first applies at $m=5$ and is interpreted as an integer equality.
