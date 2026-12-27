# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    De Vlieger’s prime factor rule for Quet’s cumulative sum sequence

## Original statement

    For every $n\ge2$, put $s=\sum_{i=1}^{n-1}a(i)$. In Quet’s sequence defined by the reduced residue test, $a(n)$ is the least positive integer $k$ absent from all earlier terms for which every prime divisor $p$ of $k$ satisfies $p\mid s$ or $p>s$.

## Source or original work

    Michael De Vlieger gave this alternative description in April 2024 for the sequence introduced by Leroy Quet in December 2006.

## Definitions and assumptions

    Start with $a(1)=1$. At every integer $n\ge2$ form the sum of all preceding terms and its reduced residues
    $$s=\sum_{i=1}^{n-1}a(i),\qquad R(s)=\{r\in\mathbb Z:1\le r\le s,\ \gcd(r,s)=1\}.$$
    Let $a(n)$ be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that $\gcd(r,k)=1$ for every $r\in R(s)$. Only $r$ is bounded by $s$. The candidate $k$ may share factors with $s$. A prime larger than $s$ is always available.
