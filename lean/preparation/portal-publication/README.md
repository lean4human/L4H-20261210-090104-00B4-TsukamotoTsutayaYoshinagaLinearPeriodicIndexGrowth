# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear Growth of the Index of Prime-Periodic Points (Tsukamoto–Tsutaya–Yoshinaga, Problem 7.1)

## Original statement

    Does there exist a compact metrizable space $X$ and a fixed-point-free homeomorphism $T\colon X\to X$ for which the following inequality holds for some real $C>0$ and every sufficiently large prime $p$?
    
    $$
    \operatorname{ind}_p P_p(X,T)\ge Cp
    $$
    
    Here $P_p(X,T)=\{x\in X:T^p(x)=x\}$ has the subspace topology, and the generator of $\mathbb Z/p\mathbb Z$ acts on it by $T$.

## Source or original work

    Masaki Tsukamoto, Mitsunobu Tsutaya, and Masahiko Yoshinaga, G-index, topological dynamics and marker property, arXiv:2012.15372v1 [math.DS], 30 December 2020. §7, Problem 7.1, index question in the first sentence, printed and PDF p. 20. Definitions in §§1.1–1.2, pp. 1–3.

## Definitions and assumptions

    For prime $p$, the action on $P_p(X,T)$ is free because $T$ has no fixed point. For $n\ge 0$, take $E_n(\mathbb Z/p\mathbb Z)$ to be the join of $n+1$ copies of the discrete group $\mathbb Z/p\mathbb Z$, with diagonal translation. The index of a nonempty free space is the least $n$ admitting an equivariant continuous map from that space to $E_n(\mathbb Z/p\mathbb Z)$, with value $\infty$ if there is no such $n$. The empty space has index $-1$.
    
    For a positive bound $Cp$, the inequality says that there is no equivariant continuous map to any $E_n(\mathbb Z/p\mathbb Z)$ with $n<Cp$. The same $X$, $T$, $C$ and prime threshold apply across the whole tail.
