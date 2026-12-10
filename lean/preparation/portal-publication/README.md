# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dumitru–Franco–Merino’s linearization question for alternative means of complex matrices

## Original statement

    Let $f:(0,\infty)\to(0,\infty)$ be continuous with $f(1)=1$. For Hermitian positive definite complex matrices $A,B$ of the same size, put
    $$Y=A^{-1}\sharp B=A^{-1/2}(A^{1/2}BA^{1/2})^{1/2}A^{-1/2},$$
    where $\sharp$ is the matrix geometric mean. The alternative mean associated with $f$ is $f(Y)Af(Y)$, with $f(Y)$ defined by spectral functional calculus. Call it linearizable if $f(Y)Af(Y)=aA+bB$ for some $a,b\in\mathbb{R}$.
    
    For which functions $f$ does the following equivalence hold for every finite size and every such pair $A,B$?
    $$f(Y)Af(Y)\text{ is linearizable}\quad\Longleftrightarrow\quad AB=BA\ \text{and}\ |\operatorname{Spec}(Y)|\le 2.$$
    
    The Lean target states that this property holds exactly when $f$ and $x\mapsto f(x)/x$ are both injective on $(0,\infty)$ and the function $s\mapsto f(\sqrt{s})^2$ is strictly convex or strictly concave on the whole interval $(0,\infty)$.

## Source or original work

    Raluca Dumitru, Jose Franco, and Allan Merino, On the Linearization of Alternative Means, arXiv:2606.25150v1 (23 June 2026). §1, p. 3, unnumbered Question, and Remark 4.4, p. 11.

## Definitions and assumptions

    The quantifier covers all finite sizes over $\mathbb{C}$. The coefficients $a,b$ are arbitrary real numbers and may depend on the pair $A,B$. The spectrum counts distinct eigenvalues.
