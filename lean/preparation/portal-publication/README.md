# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ray’s sharp CHSH bound conjecture for the symmetric local perception witness

## Original statement

    Let $\rho$ be a two-qubit density matrix, and let $A_0,A_1$ and $B_0,B_1$ be Alice’s and Bob’s respective observables for measurements with outcomes $\pm1$. For $x,y\in\{0,1\}$ write
    $$
    a_x=\operatorname{tr}\bigl(\rho(A_x\otimes I)\bigr),\qquad
    b_y=\operatorname{tr}\bigl(\rho(I\otimes B_y)\bigr),\qquad
    C_{xy}=\operatorname{tr}\bigl(\rho(A_x\otimes B_y)\bigr).
    $$
    The symmetric local perception CHSH value uses the correlators $a_x b_y C_{xy}$. Is
    $$
    a_0 b_0 C_{00}+a_0 b_1 C_{01}+a_1 b_0 C_{10}-a_1 b_1 C_{11}\le 2
    $$
    for every admissible state and choice of observables, with equality for at least one joint choice of state and observables?

## Source or original work

    Rohit Kishan Ray, Local perception operators and classicality: new tools for old tests, arXiv:2511.00314v1 (2025), DOI 10.48550/arXiv.2511.00314. §III, p. 4, paragraph immediately after Eq. (31). The conjecture drops the orthogonality restriction of Theorem 4.

## Definitions and assumptions

    The state $\rho$ is positive semidefinite with trace one on $\mathbb C^2\otimes\mathbb C^2$. Each local observable $M$ is a Hermitian $2\times2$ matrix for which $I+M$ and $I-M$ are positive semidefinite. Equivalently, $(I+M)/2$ and $(I-M)/2$ are the two effects of a binary POVM. This includes projective measurements, and the two settings on each side may be chosen independently and may coincide. The traces defining $a_x$, $b_y$, and $C_{xy}$ are real.
