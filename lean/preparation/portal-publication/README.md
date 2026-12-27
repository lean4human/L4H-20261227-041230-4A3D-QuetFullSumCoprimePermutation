# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Quet’s coprimality test using the full running sum give a permutation?

## Original statement

    Does Quet’s sequence using the reduced residues of $\sum_{i=1}^{n-1}a(i)$ give a permutation of the positive integers? That is, are all $a(n)$ positive for $n\ge1$, with exactly one $n\ge1$ satisfying $a(n)=k$ for each positive integer $k$?

## Source or original work

    Leroy Quet posed the permutation question in December 2006. Ray Chandler extended the table. Michael De Vlieger later supplied a prime factor rule and a longer table.

## Definitions and assumptions

    Start with $a(1)=1$. At every integer $n\ge2$ form the sum of all preceding terms and its reduced residues
    $$s=\sum_{i=1}^{n-1}a(i),\qquad R(s)=\{r\in\mathbb Z:1\le r\le s,\ \gcd(r,s)=1\}.$$
    Let $a(n)$ be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that $\gcd(r,k)=1$ for every $r\in R(s)$. Only $r$ is bounded by $s$. The candidate $k$ may share factors with $s$. A prime larger than $s$ is always available.
