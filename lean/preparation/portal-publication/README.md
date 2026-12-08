# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    C*-algebraic Kushel–Tyaglov Conjecture (Krishna, Conjecture 2.4, n = d)

## Original statement

    Under the $n=d$ reading of Krishna's Conjecture 2.4, do both inequalities hold for every algebra and every tuple satisfying the factorization hypothesis? Use the following notation.
    
    $$
    S=\sum_{j=1}^{d}a_j,\qquad
    T=\sum_{j=1}^{d}a_j^2-\frac{1}{d^2}S^2,\qquad
    X_j=a_j+\frac{1}{d}S.
    $$
    
    The two inequalities are in the C*-order of $A$.
    
    $$
    \begin{aligned}
    \sum_{k=1}^{d-1}(b_k b_k^*)^2
    &\le \frac{d-6}{d}\sum_{j=1}^d(a_j a_j^*)^2
    +\frac{1}{d^2}\left(\sum_{j=1}^d a_j a_j^*\right)^2
    +\frac{1}{d^2}TT^*\\
    &\quad+\frac{2}{d}\sum_{j=1}^d a_j X_j X_j^* a_j^*
    -\frac{4}{d^3}\sum_{j=1}^d a_j S S^* a_j^*,
    \\[6pt]
    \sum_{k=1}^{d-1}(b_k^* b_k)^2
    &\le \frac{d-6}{d}\sum_{j=1}^d(a_j^* a_j)^2
    +\frac{1}{d^2}\left(\sum_{j=1}^d a_j^* a_j\right)^2
    +\frac{1}{d^2}T^*T\\
    &\quad+\frac{2}{d}\sum_{j=1}^d a_j^* X_j^* X_j a_j
    -\frac{4}{d^3}\sum_{j=1}^d a_j^* S^* S a_j.
    \end{aligned}
    $$

## Source or original work

    K. Mahesh Krishna, C*-algebraic Schoenberg Conjecture, arXiv:2206.06653v1 (2022), §2, Conjecture 2.4. The opening line states $n\in\mathbb N\setminus\{1\}$ and uses $d$ for the degree. The bound $n$ appears in the first inequality's $(d-6)/d$ sum and in the second inequality's $2/d$ sum. This formulation sets $n=d$ and takes $d\ge 2$.

## Definitions and assumptions

    Let $A$ be a unital C*-algebra over $\mathbb C$ with its C*-order (formalized on a Lean type $\mathrm{Type}$ with a partial order and a compatible star order, \(\texttt{StarOrderedRing}\)). Let $d\ge 2$ be an integer and take $a_1,\ldots,a_d,b_1,\ldots,b_{d-1}\in A$. Write $P(z)=(z-a_1)\cdots(z-a_d)$. The ordered derivative is the sum of the products obtained by omitting one factor. Assume the following factorization on all of $A$.
    
    $$
    P'(z)=\sum_{j=1}^{d}\prod_{\substack{1\le i\le d\\i\ne j}}(z-a_i)
    =d\,(z-b_1)\cdots(z-b_{d-1})
    \qquad\text{for every }z\in A.
    $$
    
    Each product is taken in the displayed order, with increasing $i$ in the product under the sum.
