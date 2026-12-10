# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hertz–Lupu-Gladstein–Heshami–Goldberg Conjecture 7 on log-convexity of purity under optical loss

## Original statement

    Is the output purity $P_\rho(T)=\operatorname{Tr}(\rho_T^2)$ log-convex in the transmission probability $T$ on $[0,1]$ for every single-mode input state $\rho$? In other words, is $T\mapsto\log P_\rho(T)$ convex on $[0,1]$?

## Source or original work

    Anaelle Hertz, Noah Lupu-Gladstein, Khabat Heshami, and Aaron Z. Goldberg, Equalities and inequalities from entanglement, loss, and beam splitters, arXiv:2501.02047v1 (3 January 2025). §III, PDF p. 5, Conjecture 7 and Eq. (26).

## Definitions and assumptions

    The input is a positive trace-class operator of trace one on the single-mode Fock space $\ell^2(\mathbb N;\mathbb C)$. It can be written as a countable ensemble $\rho=\sum_i p_i|\phi_i\rangle\langle\phi_i|$, where $p_i\ge 0$, $\sum_i p_i=1$, and $\|\phi_i\|=1$.
    
    The loss channel mixes the input with vacuum in the second mode and traces out that mode. The transmission and reflection amplitudes are $\sqrt T$ and $\sqrt{1-T}$.
    
    $$\rho_T=\operatorname{Tr}_2\!\bigl[B(T)(\rho\otimes|0\rangle\langle0|)B(T)^\dagger\bigr].$$
    
    The action of the linear isometry on the vacuum-input subspace is determined by its values on the Fock vectors.
    
    $$B(T)|n,0\rangle=\sum_{j=0}^{n}\sqrt{\binom{n}{j}}(\sqrt T)^j(\sqrt{1-T})^{n-j}|j,n-j\rangle.$$
    
    The purity is the positive real sum of the Fock-basis trace of $\rho_T^2$.
    
    $$P_\rho(T)=\sum_{n=0}^{\infty}\langle n|\rho_T^2|n\rangle>0.$$

## Source attribution

Authors: Anaelle Hertz, Noah Lupu-Gladstein, Khabat Heshami, Aaron Z. Goldberg

Location: arXiv:2501.02047v1, §III, PDF p. 5, Conjecture 7 and Eq. (26). The loss channel is Eq. (2), §I.A, PDF p. 2.

Hertz, Lupu-Gladstein, Heshami, and Goldberg pose Conjecture 7 and give a log-convexity inequality in a modified parameter in Eq. (27). The cited TrureTuring declaration refutes log-convexity in the original transmission probability with a finite mixture of three Fock states. This mixture is an input state covered by Conjecture 7.

Hertz、Lupu-Gladstein、Heshami 与 Goldberg 提出猜想 7，并在式 (27) 给出改用另一参数后的对数凸性不等式。所引 TrureTuring 声明用三个 Fock 态的有限混合否证关于原透射概率的对数凸性。该混合态属于猜想 7 的输入范围。

Previous manuscript commit: `95486b43e54a765c120a7fa0cd6824fc13655c9f`

## 中文题面

对于任意单模输入态 $\rho$，输出态的纯度 $P_\rho(T)=\operatorname{Tr}(\rho_T^2)$ 是否关于透射概率 $T$ 在 $[0,1]$ 上对数凸？也就是说，$T\mapsto\log P_\rho(T)$ 是否在 $[0,1]$ 上为凸函数？
