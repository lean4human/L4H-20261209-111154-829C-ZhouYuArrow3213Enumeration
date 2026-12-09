# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Enumeration of permutations avoiding the arrow pattern (32; 1 → 3)

## Original statement

    Enumerate the permutations that avoid the arrow pattern $(32;1\to3)$. For every integer $n\ge 0$, let $a_n$ be the number of such permutations of $[n]$, and set $F(x)=\sum_{n\ge0}a_nx^n$. Prove that $F$ is the unique formal power series over $\mathbb Z$ with $F(0)=1$ and $[x]F=1$ satisfying
    $$
    1+(3x-2)F+(1-x)(1-2x)F^2+x^3F^3=0.
    $$

## Source or original work

    Robin D.P. Zhou and Xinyang Yu, “Arrow-Wilf equivalences and enumerative results for short arrow patterns,” arXiv:2609.29392v1, 24 September 2026. Abstract, p. 1, final sentence, and §7, p. 17, first paragraph. Section 1, pp. 1–3, defines the inverse Foata transformation and arrow-pattern containment.

## Definitions and assumptions

    Let $[n]=\{1,\ldots,n\}$. In the one-line word of a permutation $\pi$ of $[n]$, cut immediately before each left-to-right maximum and read each block as a cycle, mapping the last entry back to the first. Let $\widehat{\pi}=\theta^{-1}(\pi)$ be the resulting permutation.
    
    The word $\pi$ contains $(32;1\to3)$ if there are values $x_1<x_2<x_3$ in $[n]$ such that $x_3$ precedes $x_2$ in the word and $\widehat{\pi}(x_1)=x_3$. The permutation avoids the pattern if no such triple exists. The empty permutation is allowed for $n=0$. The constant and linear coefficients of $F$ are both $1$ because there is exactly one permutation at each of sizes $0$ and $1$, and neither can contain a triple.
