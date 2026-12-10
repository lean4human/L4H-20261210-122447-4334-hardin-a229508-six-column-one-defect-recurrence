# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence for six-column one-defect colourings (OEIS A229508)

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of $n\times 6$ arrays over $\{0,1,2\}$ with exactly one defect and with colours introduced in the row-major order described below. Prove that for every integer $n\ge 14$ the following recurrence holds over $\mathbb{Z}$.
    
    $$
    \begin{aligned}
    a(n)={}&50a(n-1)-715a(n-2)+324a(n-3)+50175a(n-4)\\
    &-180630a(n-5)-940491a(n-6)+4556250a(n-7)+2329155a(n-8)\\
    &-27398736a(n-9)+13286025a(n-10)+47829690a(n-11)-43046721a(n-12).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229508 (entry dated 25 September 2013), first FORMULA line.

## Definitions and assumptions

    Read the cells from left to right in each row, starting with the top row. Whenever colour $c$ appears, each colour in $\{0,1,2\}$ smaller than $c$ must have appeared earlier. For each $2\times2$ block, count each of its two diagonals once, as an unordered pair of cells. A defect is a pair whose two cells have the same colour.
