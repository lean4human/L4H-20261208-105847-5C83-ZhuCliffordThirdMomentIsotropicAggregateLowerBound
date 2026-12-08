# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Isotropic aggregate lower bound for qudit Clifford third moments (Zhu–Mao–Yi, Conjecture 2)

## Original statement

    Let $d$ be an odd prime, $n\ge 1$, and $|\Psi\rangle$ a unit vector in $\mathcal H_d^{\otimes n}$, where $\mathcal H_d=\mathbb C^d$ has computational basis indexed by $\mathbb F_d$. Write $O_3(d)$ for the $3\times3$ matrices over $\mathbb F_d$ that preserve $x\cdot x$ for every $x\in\mathbb F_d^3$ and fix the all-ones vector. Define their graphs and the collection of isotropic graphs by
    
    $$\mathcal T_O=\{(Oy;y):y\in\mathbb F_d^3\},\qquad \mathscr T_{\mathrm{iso}}=\{\mathcal T_O:O\in O_3(d)\}.$$
    
    For each graph $\mathcal T$, define the operators on the computational basis by
    
    $$r(\mathcal T)=\sum_{(x;y)\in\mathcal T}|x\rangle\langle y|,\qquad R(\mathcal T)=r(\mathcal T)^{\otimes n}.$$
    
    After regrouping tensor factors, $R(\mathcal T)$ acts on $(\mathcal H_d^{\otimes n})^{\otimes3}$. The aggregate of the trace expectations is
    
    $$\kappa(\Psi,\mathscr T_{\mathrm{iso}})=\sum_{\mathcal T\in\mathscr T_{\mathrm{iso}}}\operatorname{tr}\!\left[R(\mathcal T)(|\Psi\rangle\langle\Psi|)^{\otimes 3}\right].$$
    
    The final clause of Conjecture 2 asserts that every such state satisfies
    
    $$\kappa(\Psi,\mathscr T_{\mathrm{iso}})\ge 6.$$

## Source or original work

    Huangjun Zhu, Chengsi Mao, and Changhao Yi, Third moments of qudit Clifford orbits and 3-designs based on magic orbits, arXiv:2410.13575v1 (2024), DOI 10.48550/arXiv.2410.13575. Section VII A, Conjecture 2, equation (147), final clause (p. 30).

## Definitions and assumptions

    The local dimension $d$ is an odd prime, and $n$ is a positive integer counting the qudits. The state is pure and normalized, with $\sum_{x\in\mathbb F_d^n}|\Psi(x)|^2=1$. Each trace expectation is real by Lemma 20.
