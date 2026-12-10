# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Louvet–Serrano-Ensástiga–Bastin–Martin Conjecture 1 on symmetric absolutely PPT spectra

## Original statement

    Let $N\ge 2$ and $d\ge 2$, and set
    
    $$
    D=\binom{N+d-1}{d-1},
    \qquad
    p_{\min}=\frac{1}{1+2\left[D\binom{N}{\lfloor N/2\rfloor}\right]^{-1}}.
    $$
    
    For every $p\in[p_{\min},1]$, every symmetric $N$-qudit state $\rho$ with $D$ nonzero eigenvalues given by the following list, counted with multiplicity, is symmetric absolutely PPT (SAPPT).
    
    $$
    \left(1-\frac{(D-1)p}{D},\ \underbrace{\frac{p}{D},\ldots,\frac{p}{D}}_{D-1}\right).
    $$

## Source or original work

    Jonathan Louvet, Eduardo Serrano-Ensástiga, Thierry Bastin and John Martin, “Nonequivalence between absolute separability and positive partial transposition in the symmetric subspace”, Physical Review A 111, 042418 (2025), arXiv:2411.16461v2 (15 April 2025), doi:10.1103/PhysRevA.111.042418. Section II, Conjecture 1, page 3 (printed and PDF), in the right column after Theorem 1.

## Definitions and assumptions

    A symmetric $N$-qudit state is a positive semidefinite operator of trace one supported on $\operatorname{Sym}^N(\mathbb{C}^d)$, the subspace of $(\mathbb{C}^d)^{\otimes N}$ fixed by all permutations of the tensor factors. The other $d^N-D$ eigenvalues of its full-space matrix are zero.
    
    The state is SAPPT if $(U\rho U^\dagger)^{T_A}\succeq 0$ for every unitary $U$ preserving the symmetric subspace and every bipartition $A\mid A^c$ of the sites. Here $T_A$ transposes the tensor factors in $A$ in the product basis, and $\succeq 0$ denotes positive semidefiniteness on the full tensor product.
