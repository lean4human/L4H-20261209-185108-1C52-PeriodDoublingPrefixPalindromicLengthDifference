# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Non-automaticity of the period-doubling prefix palindromic length difference (Conjecture 17)

## Original statement

    Let $u=\varphi^\omega(a)$ be the period-doubling word, the infinite fixed point beginning with $a$ of the substitution $\varphi(a)=ab$ and $\varphi(b)=aa$. For each $n\ge 0$, let $P(n)$ be the minimum number of nonempty palindromes whose concatenation is the length-$n$ prefix of $u$, with $P(0)=0$. Define the integer sequence $d(n)=P(n+1)-P(n)$. Its values lie in $\{-1,0,1\}$ by Lemma 4.
    
    Conjecture 17 asserts that $d$ is not $2$-automatic. Equivalently, its $2$-kernel
    $$\bigl\{\,(d(2^e n+r))_{n\ge 0} : e\in\mathbb{N},\ 0\le r<2^e\,\bigr\}$$
    is infinite. By Lemma 10 of the paper, it follows that $P$ is not $2$-regular.

## Source or original work

    Anna E. Frid, Enzo Laborde, and Jarkko Peltomäki. On prefix palindromic length of automatic words. arXiv:2009.02934v2 (2021). Theoretical Computer Science 891 (2021), 13–23. DOI 10.1016/j.tcs.2021.08.016. arXiv:2009.02934v2, §5.1, Conjecture 17, p. 13. The substitution is on p. 12.

## Definitions and assumptions

    The word is fixed by the stated substitution and starting letter. Indices start at zero, and every binary-kernel subsequence is indexed over all nonnegative integers.
