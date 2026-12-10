# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A233128 recurrence for seven-column square strips

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $n\times 7$ arrays with entries in $\{0,1,2,3,4,5\}$ whose top-left entry is $0$ and in which any two horizontally or vertically adjacent entries are distinct and have sum different from $5$. In row-major order, every occurrence of $2$, $3$ or $4$ must have a $1$ earlier in the array, and every occurrence of $3$ must also have a $2$ earlier in the array.
    
    Is Hardin’s empirical recurrence valid for every integer $n\ge 15$?
    
    $$
    \begin{aligned}
    a(n)={}& 7168\,a(n-1) \\
     &- 19070976\,a(n-2) \\
     &+ 26086473728\,a(n-3) \\
     &- 21081846972416\,a(n-4) \\
     &+ 10809917287956480\,a(n-5) \\
     &- 3649692508960587776\,a(n-6) \\
     &+ 824336623994081902592\,a(n-7) \\
     &- 124561639357723747287040\,a(n-8) \\
     &+ 12414326720213201465638912\,a(n-9) \\
     &- 792885332473813431379558400\,a(n-10) \\
     &+ 31062140009178282014900486144\,a(n-11) \\
     &- 704387882353381376417601683456\,a(n-12) \\
     &+ 8398185226512019784915658735616\,a(n-13) \\
     &- 40564819207303340847894502572032\,a(n-14)
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233128 (entry dated 4 December 2013). A233128, FORMULA, the sole line beginning “Empirical” (%F). The array definition and index origin are in NAME (%N) and OFFSET (%O, 1,1).

## Definitions and assumptions

    Adjacency is horizontal or vertical in the ordinary rectangle. Row-major order reads each row from left to right and the rows from top to bottom. The precedence rules are conditional on the later colour occurring.
