# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Leclere–Morier-Genoud–Ovsienko–Veselov conjecture on the convergence radius of q-deformed positive real numbers

## Original statement

    Let $x>0$ be real and let $[x]_q=\sum_{k\ge0}c_k(x)q^k$ be its Morier-Genoud–Ovsienko $q$-deformation. Let $R(x)$ be the complex radius of convergence of this series about $q=0$. Prove that $R(x)\ge (3-\sqrt{5})/2$ for every $x>0$.

## Source or original work

    Leclere, Morier-Genoud, Ovsienko and Veselov, On radius of convergence of q-deformed real numbers (2024), as cited and stated for positive reals by Han and Pedon, arXiv:2502.05993v2, §2.1, item 4, p. 12.

## Definitions and assumptions

    Write the regular continued fraction as $x=[a_0;a_1,a_2,\ldots]$, with $a_0\ge0$ and $a_i\ge1$ for $i\ge1$. For a nonnegative integer $m$, put $[m]_q=\sum_{j=0}^{m-1}q^j$, with $[0]_q=0$. The deformation is given by the alternating continued fraction
    
    $$[x]_q=[a_0]_q+\cfrac{q^{a_0}}{[a_1]_{q^{-1}}+\cfrac{q^{-a_1}}{[a_2]_q+\cfrac{q^{a_2}}{[a_3]_{q^{-1}}+\cdots}}}.$$
    
    For a rational $x$, evaluate the finite fraction. For an irrational $x$, take the limit of the finite truncations in the formal Laurent series sense, so each coefficient eventually stabilizes. The result for $x>0$ is an integral power series. The proposed bound is equivalent to absolute convergence at every $q\in\mathbb{C}$ with $|q|<(3-\sqrt{5})/2$.
