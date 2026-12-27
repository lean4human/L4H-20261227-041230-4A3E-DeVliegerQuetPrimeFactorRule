# De Vlieger’s prime factor rule for Quet’s cumulative sum sequence

## Original statement

For every $n\ge2$, put $s=\sum_{i=1}^{n-1}a(i)$. In Quet’s sequence defined by the reduced residue test, $a(n)$ is the least positive integer $k$ absent from all earlier terms for which every prime divisor $p$ of $k$ satisfies $p\mid s$ or $p>s$.

## Source or original work

Michael De Vlieger gave this alternative description in April 2024 for the sequence introduced by Leroy Quet in December 2006.

## Definitions and assumptions

Start with $a(1)=1$. At every integer $n\ge2$ form the sum of all preceding terms and its reduced residues
$$s=\sum_{i=1}^{n-1}a(i),\qquad R(s)=\{r\in\mathbb Z:1\le r\le s,\ \gcd(r,s)=1\}.$$
Let $a(n)$ be the least positive integer $k$ absent from $a(1),\ldots,a(n-1)$ such that $\gcd(r,k)=1$ for every $r\in R(s)$. Only $r$ is bounded by $s$. The candidate $k$ may share factors with $s$. A prime larger than $s$ is always available.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Leroy Quet on a greedy permutation test using the sum of all previous terms

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A124/A124652.seq

Paper 6b30792be12f3bcc63640539 / 3 / root

SHA-256: 57cff0121d8771eeb1726d16a525d39588c86abb47d2c889feee1ffb385e0a52

Leroy Quet, OEIS A124652, revision sixteen, lines five through seven, Michael De Vlieger’s alternative minimum rule applied to Quet’s sequence.

%N A124652 a(1)=1. a(n) = smallest positive integer not occurring earlier in the sequence such that every positive integer <= and coprime to (sum{k=1 to n-1} a(k)) is also coprime to a(n).
%C A124652 Is this sequence a permutation of the positive integers?
%C A124652 Alternatively, let a(1) = 1 and S = Sum_{i=1..n-1} a(i); a(n) = smallest positive k != a(i), i < n, such that all primes p | k also either divide or exceed S. - _Michael De Vlieger_, Apr 22 2024
