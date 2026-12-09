# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone Conjecture 5.6 on 231- and 312-avoiders fixed by the third iterate

## Original statement

    For each pattern $\sigma\in\{231,312\}$ and $n\ge 0$, let $f_n^3(\sigma)$ count permutations $\pi$ of $[n]$ that avoid $\sigma$ and satisfy $\theta^3(\pi)=\pi$. Set $F_\sigma^3(x)=\sum_{n\ge 0} f_n^3(\sigma)x^n$. Prove the identity for both patterns.
    
    $$F_\sigma^3(x)=\frac{1}{1-x-x^2-2x^3}.$$

## Source or original work

    Kassie Archer and Robert P. Laudone, Pattern avoidance and the fundamental bijection, arXiv:2407.06338v1 (8 July 2024), DOI 10.48550/arXiv.2407.06338. Section 5, p. 19, Conjecture 5.6, the displayed formula for the third iterate for both 231 and 312.

## Definitions and assumptions

    To compute $\theta$, write each disjoint cycle starting with its largest entry, order the cycles by increasing largest entry, and erase the parentheses. A pattern occurrence is a subsequence in one-line notation with the same relative order as the pattern. Avoidance is required of $\pi$ itself. The third iterate is the composition of three copies of $\theta$. Include the empty permutation at $n=0$. Interpret the identity in $\mathbb Z[[x]]$, where the denominator is a unit with constant term $1$.
