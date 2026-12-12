# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonnegative coefficients of even-shifted Motzkin Hankel determinants

## Original statement

    For positive integers $k$ and $n$, form the Hankel determinant
    $$
    D_{k,n}(q)=\det\bigl[M_{i+j+2k}(q)\bigr]_{i,j=0}^{n-1}.
    $$
    Here $M_m(q)$ is Cigler’s Motzkin polynomial defined by the recurrence below. The conjecture asserts that $D_{k,n}(q)\in\mathbb Z_{\ge 0}[q]$ for every such pair $(k,n)$. In other words, every coefficient of the determinant polynomial is nonnegative.

## Source or original work

    Se-Jin Oh and Travis Scrimshaw, Identities from representation theory, first arXiv version, 30 April 2018. Conjecture A dot Four in Appendix A, on page sixty-two.

## Definitions and assumptions

    Let $q$ be an indeterminate. Define Cigler’s Motzkin polynomials in $\mathbb Z[q]$ by
    $$
    M_0(q)=1,\qquad
    M_{m+1}(q)=M_m(q)+\sum_{r=0}^{m-1}q^{r+1}M_r(q)M_{m-r-1}(q)
    \quad(m\in\mathbb Z_{\ge 0}).
    $$
    The sum is empty when $m=0$.
