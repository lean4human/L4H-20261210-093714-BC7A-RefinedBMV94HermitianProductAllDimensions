# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Refined Bessis–Moussa–Villani product trace lower bound at (9,4) with a Hermitian second factor

## Original statement

    For every positive integer $d$, let $A,B\in M_d(\mathbb C)$ with $A$ positive semidefinite and $B$ Hermitian. Let $\mathcal W_{9,4}$ be the set of $\binom{13}{4}=715$ ordered words with nine occurrences of the first letter and four of the second. Write $w(A,B)$ for the matrix product obtained by replacing the letters by $A$ and $B$ and multiplying in order. Does the inequality
    $$
    \frac{1}{715}\sum_{w\in\mathcal W_{9,4}}\operatorname{Tr}\bigl(w(A,B)\bigr)
    \;\ge\;
    \operatorname{Tr}\bigl((A^{9/4}B)^4\bigr)
    $$
    hold for every such pair?
    
    The spectral power $A^{9/4}$ is defined by applying $t\mapsto t^{9/4}$ to the eigenvalues, with $0^{9/4}=0$. The trace is the ordinary matrix trace. Reversing each word conjugates its trace, so the sum is real. On the right, conjugation reverses the two factors and cyclicity of trace restores the original trace. The Lean target takes real parts and multiplies both sides by $715$.

## Source or original work

    Daniel Hägele, On the lower bound of the refined Bessis–Moussa–Villani conjecture: proof of the cases S₆,₃ and S₇,₃ for 3 × 3 matrices, arXiv:2611.00129v1 (29 October 2026), DOI 10.48550/arXiv.2611.00129. PDF p. 2, §1, the displayed product comparison (Eₙ,ₘ) at (n,m) = (9,4) with both factors positive semidefinite, and Theorem 2. PDF p. 4, §3, equation (4) gives the path expansion with Hermitian B. The TrureTuring problem archive states the version with a Hermitian second factor.

## Definitions and assumptions

    The two matrices have the same finite complex size. The first is positive semidefinite and may be singular. The second is Hermitian. The Lean target also includes $d=0$, where both traces vanish.
