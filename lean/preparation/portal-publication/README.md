# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eidesen’s Question 11.3 on non-normal stabilizers in nice error bases

## Original statement

    Does there exist a nonzero finite-dimensional complex Hilbert space $V$, a subspace $W\subseteq V$, and a projective error model $(G,\pi)\in\mathrm{PEM}_V$ with $|G|=(\dim V)^2$ for which
    
    $$|G|=|L_{(G,\pi)}(W)|\,|S_{(G,\pi)}(W)|$$
    
    and $S_{(G,\pi)}(W)$ is not normal in $G$?

## Source or original work

    Jonas Eidesen, Projective error models: Stabilizer codes, Clifford codes, and weak stabilizer codes, arXiv:2506.01843v3, Question 11.3.

## Definitions and assumptions

    A projective error model on $V$ is a projectively faithful irreducible projective unitary representation $\pi$ of a finite group $G$. Thus $\pi(x)\pi(y)$ is a unit scalar multiple of $\pi(xy)$ for every $x,y\in G$, the map from $G$ to the projective unitary group is injective, and the only subspaces invariant under every $\pi(x)$ are $0$ and $V$. Write $P_W$ for the orthogonal projection onto $W$ and $\mathbb{T}$ for the group of complex scalars of modulus one. The logical and stabilizer subgroups are given by
    
    $$
    \begin{aligned}
    L_{(G,\pi)}(W)&=\{x\in G : P_W\pi(x)=\pi(x)P_W\},\\
    S_{(G,\pi)}(W)&=\{x\in G : P_W\pi(x)P_W\in\mathbb{T}P_W\}.
    \end{aligned}
    $$
    
    Non-normality means that some $g\in G$ and $s\in S_{(G,\pi)}(W)$ satisfy $gsg^{-1}\notin S_{(G,\pi)}(W)$. The Lean target states universal normality under the displayed order conditions. A disproof of that target answers Question 11.3 affirmatively.
