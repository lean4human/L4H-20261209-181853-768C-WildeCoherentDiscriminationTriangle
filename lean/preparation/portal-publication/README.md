# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wilde’s coherent channel discrimination bias: the qubit triangle inequality

## Original statement

    For qubit channels $\mathcal N,\mathcal M$, let $p_s^{\mathrm{coh}}(\mathcal N,\mathcal M)$ be the optimal success probability in Wilde’s coherent channel discrimination protocol, and set $d(\mathcal N,\mathcal M)=p_s^{\mathrm{coh}}(\mathcal N,\mathcal M)-\tfrac12$.
    
    Does every triple of qubit channels $\mathcal N_1,\mathcal N_2,\mathcal N_3$ satisfy
    $$d(\mathcal N_1,\mathcal N_3)\le d(\mathcal N_1,\mathcal N_2)+d(\mathcal N_2,\mathcal N_3)?$$
    This inequality is necessary for $d$ to be a metric on quantum channels, as asked in §VI.

## Source or original work

    Mark M. Wilde, Coherent Quantum Channel Discrimination (2020). arXiv:2001.02668v1, PDF p. 5, §VI (Conclusion), final paragraph, the sentence beginning “An intriguing open question”. The protocol and the supremum are in §II, PDF p. 3, Eqs. (17)–(18).

## Definitions and assumptions

    Each channel has a two-dimensional complex input and a two-dimensional complex output and is completely positive and trace preserving. Use four Kraus matrices $K_0,\ldots,K_3\in M_2(\mathbb C)$ with $\sum_{k=0}^3 K_k^\dagger K_k=I_2$, allowing zero matrices. The corresponding isometry $U$ maps $|a\rangle$ to $\sum_{b,k}(K_k)_{ba}|b\rangle|k\rangle$.
    
    For a pair with isometries $U_0,U_1$, use a unit vector $|\psi\rangle_{RA}$, an auxiliary system $E'$ initialized in a distinguished basis state $|0\rangle_{E'}$, a flag qubit $F$ initialized in $|0\rangle_F$, and a unitary $V$ on $RBE'F$. With identities on the other factors understood, define
    $$\alpha_i=\langle i|_F U_i^\dagger V U_i\bigl(|\psi\rangle_{RA}\otimes |0\rangle_{E'}\otimes |0\rangle_F\bigr),\qquad i\in\{0,1\}.$$
    The verifier’s environment is untouched by $V$. Equation (17) gives $\tfrac14\|\alpha_0+\alpha_1\|_2^2$, and Eq. (18) takes its supremum over all finite reference and auxiliary systems and all such strategies. The value is independent of the chosen Kraus representations by the isometric-extension argument following Eq. (17).
