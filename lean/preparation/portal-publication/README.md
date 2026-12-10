# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Simultaneous realization of spectral angles in directed graphs

## Original statement

    For each finite directed graph $G$, characterize which finite sets $S=\{\theta_1,\ldots,\theta_k\}\subset(0,\pi)$ occur together in the spectrum of one real matrix compatible with $G$. The requirement is
    $$
    \exists A\in\mathcal A(G)\;\; \forall j\in\{1,\ldots,k\}\;\;\exists r_j>0,\qquad r_j e^{i\theta_j}\in\sigma_{\mathbb C}(A).
    $$
    Give a uniform necessary and sufficient criterion using the graph and the target angles. In the Lean formulation, the answer supplies, for each $G$ and $k$, a finite formula in $x_j=\cot(\theta_j)=\cos(\theta_j)/\sin(\theta_j)$. The formula is a disjunction of conjunctions of tests $p(x_1,\ldots,x_k)=0$ or $p(x_1,\ldots,x_k)>0$ with integer-coefficient polynomials. Prove that the formula holds exactly for the simultaneously realizable sets.

## Source or original work

    Jonas Michel, Fearghal O’Donncha, and Biswajit Basu, “Spectral-Angle Realizability in Topology-Constrained Matrix Families,” arXiv:2612.12926v1, 8 December 2026. §6, paragraph 5, beginning “Another direction is to investigate simultaneous spectral-angle realization.” The authors ask which collections can be realized simultaneously.

## Definitions and assumptions

    Let $G=(V,E)$ have $V=\{1,\ldots,N\}$ with $N\ge 1$. The arc $u\to v$ permits the entry $A_{vu}$ to be any real number, including zero, and absence of the arc forces $A_{vu}=0$. A diagonal entry is permitted by its self-loop. This defines $\mathcal A(G)$ and allows the support of $A$ to be contained in $E$. The graph may be disconnected.
    
    The $k$ target angles are distinct angles in radians in the open upper-half-plane range $0<\theta_j<\pi$, with $k=0$ allowed. Each $r_j$ is an existentially chosen positive modulus for its own angle. The rest of the spectrum is free, subject to the real matrix and its zero pattern.
